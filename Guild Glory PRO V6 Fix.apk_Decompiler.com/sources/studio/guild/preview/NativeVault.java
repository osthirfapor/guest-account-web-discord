package studio.guild.preview;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class NativeVault {
    public static final NativeVault INSTANCE = new NativeVault();

    static {
        System.loadLibrary("render_core");
    }

    private NativeVault() {
    }

    public static final native String readKeyServerConfig(Context context, int i);

    public static final native String readSlot(int i);

    public static final native boolean verifyKeyToken(Context context, String str, String str2, String str3);
}
