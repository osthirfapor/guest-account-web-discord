package o;

import android.content.Context;
import android.content.Intent;
import studio.guild.preview.BotForegroundService;

/* JADX INFO: loaded from: classes.dex */
public final class q6 {
    public static final q6 b = new q6(0);
    public static final q6 c = new q6(1);
    public final /* synthetic */ int a;

    public /* synthetic */ q6(int i) {
        this.a = i;
    }

    public static void a(Context context, String str, String str2, int i) {
        boolean z = BotForegroundService.j;
        if ((i & 8) != 0) {
            str2 = null;
        }
        a1.g("context", context);
        a1.g("statusText", str);
        Intent intent = new Intent(context, (Class<?>) BotForegroundService.class);
        intent.setAction("studio.guild.preview.ACTION_START");
        intent.putExtra("status_text", str);
        if (str2 != null && !e6.z(str2)) {
            intent.putExtra("title_text", str2);
        }
        try {
            context.startForegroundService(intent);
        } catch (Throwable unused) {
        }
    }

    public static void b(Context context) {
        a1.g("context", context);
        Intent intent = new Intent(context, (Class<?>) BotForegroundService.class);
        intent.setAction("studio.guild.preview.ACTION_STOP");
        try {
            try {
                if (BotForegroundService.j) {
                    context.startService(intent);
                } else {
                    context.stopService(new Intent(context, (Class<?>) BotForegroundService.class));
                }
            } catch (Throwable unused) {
                context.stopService(new Intent(context, (Class<?>) BotForegroundService.class));
            }
        } catch (Throwable unused2) {
        }
    }

    public String toString() {
        switch (this.a) {
            case 1:
                return "kotlin.Unit";
            default:
                return super.toString();
        }
    }
}
