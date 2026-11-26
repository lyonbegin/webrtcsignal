package com.hitel.readflow;
import org.json.*;
import java.io.*;
import java.nio.file.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
public final class PaperJobTest {
    public static void main(String[] args)throws Exception {
        File root=Files.createTempDirectory("readflow-test").toFile();
        FiveWorkers pool=new FiveWorkers(); AtomicInteger errors=new AtomicInteger(), requests=new AtomicInteger();
        PaperJob.Source source=new PaperJob.Source(){
            public JSONObject fetch(String id)throws Exception {
                requests.incrementAndGet();
                if(id.equals("17"))throw new IOException("API_HTTP_500");
                return new JSONObject().put("pdf_path","https://fixture/"+id).put("qst_list",new JSONArray().put(new JSONObject().put("qst_id",id)));
            }
            public void download(String url,File f)throws Exception {
                String id=url.substring(url.lastIndexOf('/')+1);
                Files.write(f.toPath(),("%PDF-1.4\nEXAM="+id+"\n%%EOF").getBytes("UTF-8"));
                if(id.equals("18"))throw new IOException("truncated");
            }
        };
        CountDownLatch done=new CountDownLatch(18);
        for(int i=1;i<=18;i++) {final String id=""+i;
            long limit=System.nanoTime()+TimeUnit.SECONDS.toNanos(10);
            while(!pool.submit(id,s->PaperJob.run(root,id,"title "+id,source,x->{}),(s,e)->{if(e!=null)errors.incrementAndGet();done.countDown();})) {
                if(System.nanoTime()>limit)throw new AssertionError("stalled");Thread.yield();
            }
        }
        if(!done.await(10,TimeUnit.SECONDS))throw new AssertionError("timeout");pool.close();
        if(errors.get()!=2)throw new AssertionError("wrong errors "+errors);
        for(int i=1;i<=16;i++) {
            String id=""+i;File d=new File(root,id);
            JSONObject q=new JSONObject(PaperJob.read(new File(d,id+".questions.json")));
            if(!id.equals(q.getJSONArray("qst_list").getJSONObject(0).getString("qst_id")))throw new AssertionError("mixed response");
            if(!PaperJob.read(new File(d,id+".pdf")).contains("EXAM="+id+"\n"))throw new AssertionError("mixed PDF");
            if(!"ALREADY_SAVED".equals(PaperJob.run(root,id,"title",source,x->{})))throw new AssertionError("resume");
        }
        if(requests.get()!=18)throw new AssertionError("repeated completed network requests");
        for(String id:new String[]{"17","18"}) {
            if(new File(root,id+"/complete.json").exists())throw new AssertionError("false success");
            if(new File(root,id+"/"+id+".pdf.part").exists())throw new AssertionError("partial leak");
        }
        // Corrupt output is repaired, not skipped based on a marker alone.
        Files.write(new File(root,"1/1.pdf").toPath(),"broken".getBytes("UTF-8"));
        PaperJob.run(root,"1","title",source,x->{});
        if(requests.get()!=19 || !PaperJob.validPdf(new File(root,"1/1.pdf")))throw new AssertionError("corrupt resume");
        System.out.println("PASS correlated PDF/JSON for 16 exams; HTTP/download failures stay failed; completed files resume without requests; corrupted output repaired");
    }
}
