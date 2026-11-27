package com.hitel.scribdlocal;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

/** Checks the original cache's metadata only; never transforms or writes content. */
final class CacheFiles {
  static long checkedLength(File content) throws IOException {
    if (content==null || !content.isFile() || content.length()<=0)
      throw new IOException("original cache content missing or empty");
    long actual=content.length();
    // The original reader also accepts legacy single-file cache entries.
    if ("content".equals(content.getName())) {
      File meta=new File(content.getParentFile(),"meta");
      if (!meta.isFile()) throw new IOException("original cache metadata missing");
      Properties values=new Properties();
      try(FileInputStream input=new FileInputStream(meta)){values.load(input);}
      String raw=values.getProperty("filesize");
      if(raw!=null && !raw.trim().isEmpty()) {
        final long expected;
        try { expected=Long.parseLong(raw.trim()); }
        catch(NumberFormatException e){throw new IOException("invalid cache size metadata");}
        if(expected>0 && actual!=expected) throw new IOException("original cache size mismatch");
      }
    }
    return actual;
  }
}
