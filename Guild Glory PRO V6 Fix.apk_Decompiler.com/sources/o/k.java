package o;

import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {
    public static final Charset a;
    public static final Charset b;

    static {
        Charset charsetForName = Charset.forName("UTF-8");
        a1.f("forName(...)", charsetForName);
        a = charsetForName;
        a1.f("forName(...)", Charset.forName("UTF-16"));
        a1.f("forName(...)", Charset.forName("UTF-16BE"));
        a1.f("forName(...)", Charset.forName("UTF-16LE"));
        Charset charsetForName2 = Charset.forName("US-ASCII");
        a1.f("forName(...)", charsetForName2);
        b = charsetForName2;
        a1.f("forName(...)", Charset.forName("ISO-8859-1"));
    }
}
