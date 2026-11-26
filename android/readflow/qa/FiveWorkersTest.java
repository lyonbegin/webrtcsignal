package com.hitel.readflow;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
public final class FiveWorkersTest {
    public static void main(String[] args) throws Exception {
        FiveWorkers pool = new FiveWorkers();
        CountDownLatch started = new CountDownLatch(5), release = new CountDownLatch(1), done = new CountDownLatch(5);
        AtomicInteger active = new AtomicInteger(), max = new AtomicInteger(), failures = new AtomicInteger();
        Set<String> names = Collections.synchronizedSet(new HashSet<>());
        for(int i=0;i<5;i++) {
            final int n=i;
            if(!pool.submit("id-"+i, slot -> {
                names.add(Thread.currentThread().getName());
                int a=active.incrementAndGet(); max.accumulateAndGet(a,Math::max); started.countDown();
                try { if(!release.await(5,TimeUnit.SECONDS)) throw new AssertionError("release timed out"); if(n==2)throw new Exception("fixture failure"); }
                finally {active.decrementAndGet();}
            }, (slot,e)->{if(e!=null)failures.incrementAndGet();done.countDown();}))throw new AssertionError("rejected first five");
        }
        if(!started.await(5,TimeUnit.SECONDS))throw new AssertionError("did not start five concurrently");
        if(pool.available()!=0 || pool.submit("sixth", s->{},(s,e)->{}) || pool.submit("id-0",s->{},(s,e)->{}))
            throw new AssertionError("admitted more than five/duplicate");
        release.countDown(); if(!done.await(5,TimeUnit.SECONDS))throw new AssertionError("completion timeout");
        long end=System.nanoTime()+TimeUnit.SECONDS.toNanos(5);
        while(pool.available()!=5 && System.nanoTime()<end)Thread.yield();
        if(pool.available()!=5 || max.get()!=5 || failures.get()!=1 || names.size()!=5)throw new AssertionError("bad accounting");
        CountDownLatch rest=new CountDownLatch(120);
        for(int i=0;i<120;i++) {
            final int n=i;
            while(!pool.submit("next-"+n,s->{if(n%11==0)throw new Exception("expected");},(s,e)->rest.countDown())) {
                if(System.nanoTime()>end)throw new AssertionError("queue stalled"); Thread.yield();
            }
        }
        if(!rest.await(5,TimeUnit.SECONDS))throw new AssertionError("did not drain");
        pool.close(); if(pool.submit("closed",s->{},(s,e)->{}))throw new AssertionError("submitted after close");
        System.out.println("PASS five native threads; max concurrency=5; duplicate/full rejection; failures release slots; 125 jobs drained");
    }
}
