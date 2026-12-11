package a;

/** Compile-time stub of the app's accessibility node snapshot. Not packaged. */
public final class A {
    public String a;  // package
    public String b;  // class
    public String c;  // full resource id
    public String d;  // text
    public String e;  // content description
    public boolean f; // clickable
    public boolean g; // enabled
    public boolean h; // visible
    public int i;     // left
    public int j;     // top
    public int k;     // right
    public int l;     // bottom
    public float m;
    public float n;

    private A() {
        a = b = c = d = e = null;
        f = g = h = false;
        i = j = k = l = 0;
        m = n = 0f;
    }

    /** Test-only factory: builds a node with the given id and sane defaults. */
    public static A of(String pkg, String cls, String resourceId, String text,
                       boolean clickable, boolean visible) {
        return of(pkg, cls, resourceId, text, clickable, visible, 0, 0, 100, 100);
    }

    /** Test-only factory with explicit bounds. */
    public static A of(String pkg, String cls, String resourceId, String text,
                       boolean clickable, boolean visible,
                       int left, int top, int right, int bottom) {
        A n = new A();
        n.a = pkg;
        n.b = cls;
        n.c = resourceId;
        n.d = text;
        n.e = "";
        n.f = clickable;
        n.g = true;
        n.h = visible;
        n.i = left;
        n.j = top;
        n.k = right;
        n.l = bottom;
        return n;
    }

    public int a() { return (i + k) / 2; }         // center x
    public int b() { return (j + l) / 2; }         // center y
    public final int c() { return 0; }            // height
    public final String d() { return null; }      // label
    public final String e() { return null; }      // resource id tail
    public final int f() { return 0; }            // width
    public final boolean g(String s) { return false; }
}
