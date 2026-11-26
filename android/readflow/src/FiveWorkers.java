package com.hitel.readflow;

import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Five persistent native consumers. The producer retains all waiting jobs. */
public final class FiveWorkers {
    public interface Work { void run(int slot) throws Exception; }
    public interface Finished { void done(int slot, Throwable error); }
    private final ExecutorService[] threads = new ExecutorService[5];
    private final boolean[] busy = new boolean[5];
    private final Set<String> active = new HashSet<>();
    private boolean closed;
    public FiveWorkers() {
        for (int i = 0; i < 5; i++) {
            final int n = i + 1;
            threads[i] = Executors.newSingleThreadExecutor(r -> new Thread(r, "readflow-worker-" + n));
        }
    }
    public synchronized int available() { return closed ? 0 : 5 - active.size(); }
    public synchronized String[] activeIds() { return active.toArray(new String[0]); }
    public synchronized boolean contains(String id) { return active.contains(id); }
    public synchronized boolean submit(String id, Work work, Finished finished) {
        if (closed || id == null || active.contains(id)) return false;
        int index = -1;
        for (int i = 0; i < 5; i++) if (!busy[i]) { index = i; break; }
        if (index < 0) return false;
        final int slot = index;
        busy[slot] = true;
        active.add(id);
        try {
            threads[slot].execute(() -> {
                Throwable error = null;
                try { work.run(slot); } catch (Throwable t) { error = t; }
                finally {
                    // Completion remains part of this job; no replacement can overlap it.
                    try { finished.done(slot, error); }
                    finally {
                        synchronized (FiveWorkers.this) { busy[slot] = false; active.remove(id); }
                    }
                }
            });
            return true;
        } catch (RuntimeException e) {
            busy[slot] = false; active.remove(id); throw e;
        }
    }
    public synchronized void close() {
        closed = true;
        for (ExecutorService e : threads) e.shutdown();
    }
}
