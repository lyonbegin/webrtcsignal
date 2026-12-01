package com.hitel.scribdlocal;

/** One request, two independent facts; accessed only on the main thread. */
final class CompletionGate {
  private volatile long generation;
  private int documentId;
  private boolean active, cached, loaded;

  long begin(int id) {
    generation++; documentId=id; active=true; cached=false; loaded=false;
    return generation;
  }
  long generation() { return generation; }
  boolean matches(int id, long token) {
    return active && documentId==id && generation==token;
  }
  boolean cache(int id,long token) {
    if (!matches(id,token)) return false;
    cached=true; return true;
  }
  boolean reader(int id,long token) {
    if (!matches(id,token)) return false;
    loaded=true; return true;
  }
  boolean ready() { return active && cached && loaded; }
  String diagnosticState() { return "generation="+generation+" doc="+documentId+" active="+active+" cached="+cached+" loaded="+loaded+" ready="+ready(); }
  void finish() { active=false; }
  void cancel() { active=false; generation++; }
}
