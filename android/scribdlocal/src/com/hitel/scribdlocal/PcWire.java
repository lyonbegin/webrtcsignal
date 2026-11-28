package com.hitel.scribdlocal;

import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.concurrent.*;

/** SC01: ID, length, PDF bytes, SHA-256; reply = 1 and verified SHA-256. */
final class PcWire {
  interface Source { InputStream open() throws IOException; }
  private static final ScheduledExecutorService DEADLINES=Executors.newSingleThreadScheduledExecutor(r->{
    Thread t=new Thread(r,"ScribdPcDeadline");t.setDaemon(true);return t;
  });
  static byte[] push(int id,long length,Source source,String host,int port,int deadlineMs) throws Exception {
    if(id<=0||length<5)throw new IOException("PC_INVALID_SOURCE");
    try(Socket socket=new Socket()) {
      ScheduledFuture<?> alarm=DEADLINES.schedule(()->{
        try{socket.close();}catch(IOException ignored){}
      },deadlineMs,TimeUnit.MILLISECONDS);
      try {
        socket.connect(new InetSocketAddress(host,port),Math.min(5000,deadlineMs));
        socket.setSoTimeout(deadlineMs);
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
        DataInputStream reply=new DataInputStream(socket.getInputStream());
        if(reply.read()!=1)throw new IOException("PC_ACK_NOT_RECEIVED");
        byte[] verified=new byte[32];reply.readFully(verified);
        if(!Arrays.equals(hash,verified))throw new IOException("PC_ACK_HASH_MISMATCH");
        return hash;
      } finally {alarm.cancel(false);}
    }
  }
  static String hex(byte[] bytes) {
    StringBuilder b=new StringBuilder();for(byte x:bytes)b.append(String.format(java.util.Locale.ROOT,"%02x",x&255));return b.toString();
  }
}
