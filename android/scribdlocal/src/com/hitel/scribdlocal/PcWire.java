package com.hitel.scribdlocal;

import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

/** SC01: ID, length, PDF bytes, SHA-256; reply = 1 and verified SHA-256. */
final class PcWire {
  interface Source { InputStream open() throws IOException; }
  private static final ScheduledExecutorService DEADLINES=Executors.newSingleThreadScheduledExecutor(r->{
    Thread t=new Thread(r,"ScribdPcDeadline");t.setDaemon(true);return t;
  });
  static int deadlineFor(long size){return (int)Math.max(120000L,Math.min(1800000L,60000L+1000L*((Math.max(0L,size)+262143L)/262144L)));}
  static byte[] push(int id,long length,Source source,String host,int port,int deadlineMs) throws Exception {
    if(id<=0||length<5)throw new IOException("PC_INVALID_SOURCE");
    String stage="CONNECT";
    AtomicBoolean expired=new AtomicBoolean(false);
    try(Socket socket=new Socket()) {
      ScheduledFuture<?> alarm=DEADLINES.schedule(()->{
        expired.set(true);
        try{socket.close();}catch(IOException ignored){}
      },deadlineMs,TimeUnit.MILLISECONDS);
      try {
        socket.connect(new InetSocketAddress(host,port),Math.min(5000,deadlineMs));
        socket.setSoTimeout(deadlineMs);
        stage="SEND";
        DataOutputStream out=new DataOutputStream(new BufferedOutputStream(socket.getOutputStream(),65536));
        out.writeBytes("SC01");out.writeInt(id);out.writeLong(length);
        MessageDigest digest=MessageDigest.getInstance("SHA-256");
        try(InputStream in=source.open()) {
          if(in==null)throw new IOException("PC_SOURCE_MISSING");
          byte[] buffer=new byte[65536];long remaining=length;
          while(remaining>0) {
            int n=in.read(buffer,0,(int)Math.min(buffer.length,remaining));
            if(n<0)throw new EOFException("PC_SOURCE_TRUNCATED");
            if(n==0)continue;
            out.write(buffer,0,n);digest.update(buffer,0,n);remaining-=n;
          }
          if(in.read()!=-1)throw new IOException("PC_SOURCE_GREW");
        }
        byte[] hash=digest.digest();out.write(hash);out.flush();
        stage="ACK";
        DataInputStream reply=new DataInputStream(socket.getInputStream());
        int ack=reply.read();
        if(ack<0)throw new EOFException("PC_ACK_NOT_RECEIVED: peer closed");
        if(ack==0)throw new IOException("PC_NACK: check receiver log");
        if(ack!=1)throw new IOException("PC_ACK_INVALID_STATUS "+ack);
        byte[] verified=new byte[32];
        try{reply.readFully(verified);}catch(EOFException e){throw new EOFException("PC_ACK_TRUNCATED");}
        if(!Arrays.equals(hash,verified))throw new IOException("PC_ACK_HASH_MISMATCH");
        return hash;
      } catch(IOException e){
        if(expired.get())throw new IOException("PC_DEADLINE stage="+stage,e);
        if("CONNECT".equals(stage))throw new IOException("PC_CONNECT_FAILED",e);
        if(e instanceof SocketTimeoutException)throw new IOException("PC_TIMEOUT stage="+stage,e);
        throw e;
      } finally {alarm.cancel(false);}
    }
  }
  static String hex(byte[] bytes) {
    StringBuilder b=new StringBuilder();for(byte x:bytes)b.append(String.format(java.util.Locale.ROOT,"%02x",x&255));return b.toString();
  }
}
