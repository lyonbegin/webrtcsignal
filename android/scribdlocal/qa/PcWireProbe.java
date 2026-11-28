package com.hitel.scribdlocal;
import java.io.*;
public final class PcWireProbe {
  public static void main(String[] args)throws Exception {
    File file=new File(args[1]);
    byte[] hash=PcWire.push(Integer.parseInt(args[0]),file.length(),()->new FileInputStream(file),
      "127.0.0.1",Integer.parseInt(args[2]),Integer.parseInt(args[3]));
    System.out.println(PcWire.hex(hash));
  }
}
