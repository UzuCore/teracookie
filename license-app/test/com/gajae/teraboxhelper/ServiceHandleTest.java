package com.gajae.teraboxhelper;

/** Weak-ref and service-rebind protection; no Android runtime required. */
public final class ServiceHandleTest {
    public static void main(String[] args) {
        ServiceHandle<Object> holder = new ServiceHandle<>();
        if (holder.get() != null) throw new AssertionError("initial handle not empty");
        Object old = new Object();
        Object newer = new Object();
        holder.register(old);
        if (holder.get() != old) throw new AssertionError("old service not available");
        holder.register(newer);
        holder.unregister(old);
        if (holder.get() != newer) throw new AssertionError("old service cleared new instance");
        holder.unregister(newer);
        if (holder.get() != null) throw new AssertionError("active service not cleared");
        holder.register(old);
        holder.register(null);
        if (holder.get() != old) throw new AssertionError("null replaced live instance");
        holder.unregister(old);
        System.out.println("SERVICE_HANDLE_OK");
    }
}
