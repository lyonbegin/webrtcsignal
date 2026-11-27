package com.hitel.scribdlocal;

import java.io.*;
import java.nio.file.*;

public final class CacheCompletionTest {
  private static int checks;
  private static void check(boolean value,String message) {
    checks++; if(!value)throw new AssertionError(message);
  }
  private static void rejected(File file,String message) throws Exception {
    try { CacheFiles.checkedLength(file); throw new AssertionError(message); }
    catch(IOException expected){checks++;}
  }
  public static void main(String[] args) throws Exception {
    CompletionGate gate=new CompletionGate();
    long first=gate.begin(101);
    check(!gate.ready(),"opening is not completion");
    check(gate.reader(101,first),"reader accepted");
    check(!gate.ready(),"reader alone cannot advance");
    check(!gate.cache(102,first),"wrong document rejected");
    check(gate.cache(101,first)&&gate.ready(),"cache after reader completes");
    gate.finish();
    check(!gate.cache(101,first)&&!gate.ready(),"duplicate completion rejected");
    long second=gate.begin(102);
    check(gate.cache(102,second)&&!gate.ready(),"worker before reader waits");
    check(!gate.reader(101,first),"late previous reader rejected");
    check(gate.reader(102,second)&&gate.ready(),"reader after worker completes");
    gate.cancel();
    check(!gate.cache(102,second)&&!gate.ready(),"stop invalidates callbacks");
    long third=gate.begin(102);
    check(!gate.reader(102,second),"old same-document callback rejected after restart");
    check(gate.reader(102,third)&&gate.cache(102,third)&&gate.ready(),"new request works");
    Path dir=Files.createTempDirectory("cache-completion-test-");
    File content=dir.resolve("content").toFile();
    rejected(null,"null cache"); rejected(content,"missing content");
    Files.write(content.toPath(),new byte[5]);
    rejected(content,"missing metadata");
    Files.write(dir.resolve("meta"),"filesize=10\n".getBytes("UTF-8"));
    rejected(content,"truncated content must not advance");
    Files.write(dir.resolve("meta"),"filesize=5\n".getBytes("UTF-8"));
    check(CacheFiles.checkedLength(content)==5,"complete current cache");
    Files.write(dir.resolve("meta"),"filesize=invalid\n".getBytes("UTF-8"));
    rejected(content,"invalid metadata");
    Files.write(dir.resolve("meta"),"format=pdf\n".getBytes("UTF-8"));
    check(CacheFiles.checkedLength(content)==5,"absent filesize supported with reader-ready gate");
    File legacy=dir.resolve("101").toFile();Files.write(legacy.toPath(),new byte[7]);
    check(CacheFiles.checkedLength(legacy)==7,"original legacy single-file cache supported");
    Files.write(legacy.toPath(),new byte[0]);rejected(legacy,"empty cache");
    for(File f:dir.toFile().listFiles())f.delete();dir.toFile().delete();
    System.out.println("PASS "+checks+" cache and callback checks");
  }
}
