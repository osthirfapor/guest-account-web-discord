package o;

import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.SystemClock;
import android.view.View;
import android.widget.Toast;
import java.util.Locale;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g1 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ p4 c;

    public /* synthetic */ g1(p4 p4Var, MainActivity mainActivity, int i) {
        this.a = i;
        this.c = p4Var;
        this.b = mainActivity;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v12, types: [java.util.Map] */
    /* JADX WARN: Type inference failed for: r4v16 */
    /* JADX WARN: Type inference failed for: r4v17 */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.lang.Object, java.util.Map] */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        String lowerCase;
        String str;
        String string;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                Object obj = this.c.a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                MainActivity mainActivity = this.b;
                mainActivity.getClass();
                MainActivity.A((AlertDialog) obj);
                mainActivity.B0();
                return;
            case 1:
                MainActivity mainActivity2 = this.b;
                mainActivity2.a0 = true;
                Object obj2 = this.c.a;
                if (obj2 == null) {
                    a1.m("dialog");
                    throw null;
                }
                MainActivity.A((AlertDialog) obj2);
                if (!mainActivity2.R() && Build.VERSION.SDK_INT >= 33) {
                    mainActivity2.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2001);
                    return;
                } else {
                    if (mainActivity2.W()) {
                        return;
                    }
                    mainActivity2.a0 = false;
                    mainActivity2.g.postDelayed(new r1(mainActivity2, 1), 250L);
                    return;
                }
            case 2:
                this.b.a0 = false;
                Object obj3 = this.c.a;
                if (obj3 != null) {
                    MainActivity.A((AlertDialog) obj3);
                    return;
                } else {
                    a1.m("dialog");
                    throw null;
                }
            case 3:
                boolean z2 = MainActivity.z0;
                Object obj4 = this.c.a;
                if (obj4 == null) {
                    a1.m("dlg");
                    throw null;
                }
                ((AlertDialog) obj4).dismiss();
                MainActivity mainActivity3 = this.b;
                mainActivity3.K().edit().remove("modules_installed").remove("modules_installed_ver").apply();
                mainActivity3.T();
                return;
            case 4:
                boolean z3 = MainActivity.z0;
                Object obj5 = this.c.a;
                if (obj5 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj5).dismiss();
                MainActivity mainActivity4 = this.b;
                mainActivity4.n0(SecureRuntime.getKeyUrl(mainActivity4));
                return;
            case 5:
                boolean z4 = MainActivity.z0;
                Object obj6 = this.c.a;
                if (obj6 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj6).dismiss();
                MainActivity mainActivity5 = this.b;
                mainActivity5.n0(SecureRuntime.getKeyUrl(mainActivity5));
                return;
            case 6:
                boolean z5 = MainActivity.z0;
                Object obj7 = this.c.a;
                if (obj7 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj7).dismiss();
                MainActivity.y(this.b);
                return;
            case 7:
                boolean z6 = MainActivity.z0;
                Object obj8 = this.c.a;
                if (obj8 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj8).dismiss();
                MainActivity mainActivity6 = this.b;
                if (mainActivity6.W()) {
                    a aVar = a.a;
                    Toast.makeText(mainActivity6, a.f("perm_bg_already", "Background running is already allowed"), 0).show();
                    return;
                }
                try {
                    Intent intent = new Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS", Uri.parse("package:" + mainActivity6.getPackageName()));
                    if (intent.resolveActivity(mainActivity6.getPackageManager()) != null) {
                        mainActivity6.b0 = SystemClock.elapsedRealtime();
                        mainActivity6.startActivityForResult(intent, 2003);
                        return;
                    }
                } catch (Throwable unused) {
                }
                mainActivity6.g0("Open Battery usage -> Allow background activity");
                return;
            case 8:
                MainActivity mainActivity7 = this.b;
                p4 p4Var = this.c;
                boolean z7 = MainActivity.z0;
                synchronized (a.a) {
                    try {
                        a1.g("context", mainActivity7);
                        SharedPreferences sharedPreferences = mainActivity7.getSharedPreferences("preview", 0);
                        String string2 = sharedPreferences.getString("detected_lang", "en");
                        if (string2 == null || (string = e6.F(string2).toString()) == null) {
                            lowerCase = null;
                        } else {
                            Locale locale = Locale.ROOT;
                            a1.f("ROOT", locale);
                            lowerCase = string.toLowerCase(locale);
                            a1.f("toLowerCase(...)", lowerCase);
                        }
                        if (lowerCase == null) {
                            lowerCase = "";
                        }
                        str = a.b(lowerCase).a;
                        sharedPreferences.edit().putBoolean("manual_lang_selected", false).putString("preferred_lang", str).apply();
                        if (a.d.isEmpty()) {
                            a.d = a.d(mainActivity7, "en");
                        }
                        a.e = a1.b(str, "en") ? a.d : a.d(mainActivity7, str);
                        a.c = str;
                    } catch (Throwable th) {
                        throw th;
                    }
                }
                c1 c1VarB = a.b(str);
                Object obj9 = p4Var.a;
                if (obj9 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj9).dismiss();
                Toast.makeText(mainActivity7, a.g("lang_auto_toast", c1VarB.b), 0).show();
                mainActivity7.s0();
                return;
            default:
                boolean z8 = MainActivity.z0;
                Object obj10 = this.c.a;
                if (obj10 == null) {
                    a1.m("dlg");
                    throw null;
                }
                MainActivity mainActivity8 = this.b;
                mainActivity8.getClass();
                MainActivity.A((AlertDialog) obj10);
                mainActivity8.B0();
                return;
        }
    }

    public /* synthetic */ g1(MainActivity mainActivity, p4 p4Var, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = p4Var;
    }
}
