package com.gajae.teraboxhelper;

import java.lang.ref.WeakReference;

/**
 * Keeps an optional service lookup without owning its Android lifecycle.
 * An old service is never allowed to unregister a newer service instance.
 * This class is pure Java so lifecycle edge cases can be unit-tested.
 */
final class ServiceHandle<T> {
    private WeakReference<T> current = new WeakReference<>(null);

    synchronized void register(T instance) {
        if (instance != null) current = new WeakReference<>(instance);
    }

    synchronized T get() {
        return current.get();
    }

    synchronized void unregister(T instance) {
        if (current.get() == instance) current.clear();
    }
}
