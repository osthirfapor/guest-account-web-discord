package o;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.SharedPreferences;
import android.widget.Toast;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureSessionStore;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p0 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ int b;
    public final /* synthetic */ ContextWrapper c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ p0(ContextWrapper contextWrapper, Object obj, int i, Object obj2, int i2) {
        this.a = i2;
        this.c = contextWrapper;
        this.d = obj;
        this.b = i;
        this.e = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() throws JSONException {
        int i = 0;
        switch (this.a) {
            case 0:
                FloatingOverlayService floatingOverlayService = (FloatingOverlayService) this.c;
                a5 a5Var = (a5) this.d;
                int i2 = this.b;
                SharedPreferences sharedPreferences = (SharedPreferences) this.e;
                floatingOverlayService.n = false;
                if (FloatingOverlayService.x) {
                    if (a5Var instanceof u4) {
                        n0 n0Var = n0.a;
                        n0.l = i2;
                        sharedPreferences.edit().putInt("mc_timer_tid", i2).putLong("mc_timer_start_ms", System.currentTimeMillis()).apply();
                        Context applicationContext = floatingOverlayService.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext);
                        n0.h(applicationContext, i2, new r0(floatingOverlayService, i));
                        floatingOverlayService.n();
                        return;
                    }
                    try {
                        if (!(a5Var instanceof v4)) {
                            if (a5Var instanceof y4) {
                                Toast.makeText(floatingOverlayService.getApplicationContext(), "Security violation: " + ((y4) a5Var).b, 1).show();
                                Context applicationContext2 = floatingOverlayService.getApplicationContext();
                                a1.f("getApplicationContext(...)", applicationContext2);
                                Intent intent = new Intent(applicationContext2, (Class<?>) BotForegroundService.class);
                                intent.setAction("studio.guild.preview.ACTION_STOP");
                                try {
                                    if (BotForegroundService.j) {
                                        applicationContext2.startService(intent);
                                    } else {
                                        applicationContext2.stopService(new Intent(applicationContext2, (Class<?>) BotForegroundService.class));
                                    }
                                } catch (Throwable unused) {
                                    applicationContext2.stopService(new Intent(applicationContext2, (Class<?>) BotForegroundService.class));
                                }
                            } else if (a5Var instanceof z4) {
                                Toast.makeText(floatingOverlayService.getApplicationContext(), "App version expired or update required", 1).show();
                                Context applicationContext3 = floatingOverlayService.getApplicationContext();
                                a1.f("getApplicationContext(...)", applicationContext3);
                                Intent intent2 = new Intent(applicationContext3, (Class<?>) BotForegroundService.class);
                                intent2.setAction("studio.guild.preview.ACTION_STOP");
                                try {
                                    if (BotForegroundService.j) {
                                        applicationContext3.startService(intent2);
                                    } else {
                                        applicationContext3.stopService(new Intent(applicationContext3, (Class<?>) BotForegroundService.class));
                                    }
                                } catch (Throwable unused2) {
                                    applicationContext3.stopService(new Intent(applicationContext3, (Class<?>) BotForegroundService.class));
                                }
                            } else {
                                if (!(a5Var instanceof w4)) {
                                    if (!(a5Var instanceof x4)) {
                                        throw new i4();
                                    }
                                    Toast.makeText(floatingOverlayService.getApplicationContext(), "Verification failed: " + ((x4) a5Var).a, 1).show();
                                    return;
                                }
                                Context applicationContext4 = floatingOverlayService.getApplicationContext();
                                a1.f("getApplicationContext(...)", applicationContext4);
                                SecureSessionStore.clearSessionKey(applicationContext4);
                                Toast.makeText(floatingOverlayService.getApplicationContext(), ((w4) a5Var).a, 1).show();
                                Context applicationContext5 = floatingOverlayService.getApplicationContext();
                                a1.f("getApplicationContext(...)", applicationContext5);
                                Intent intent3 = new Intent(applicationContext5, (Class<?>) BotForegroundService.class);
                                intent3.setAction("studio.guild.preview.ACTION_STOP");
                                try {
                                    if (BotForegroundService.j) {
                                        applicationContext5.startService(intent3);
                                    } else {
                                        applicationContext5.stopService(new Intent(applicationContext5, (Class<?>) BotForegroundService.class));
                                    }
                                } catch (Throwable unused3) {
                                    applicationContext5.stopService(new Intent(applicationContext5, (Class<?>) BotForegroundService.class));
                                }
                            }
                            break;
                        } else {
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Device banned: " + ((v4) a5Var).a, 1).show();
                            Context applicationContext6 = floatingOverlayService.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext6);
                            Intent intent4 = new Intent(applicationContext6, (Class<?>) BotForegroundService.class);
                            intent4.setAction("studio.guild.preview.ACTION_STOP");
                            try {
                                if (BotForegroundService.j) {
                                    applicationContext6.startService(intent4);
                                } else {
                                    applicationContext6.stopService(new Intent(applicationContext6, (Class<?>) BotForegroundService.class));
                                }
                            } catch (Throwable unused4) {
                                applicationContext6.stopService(new Intent(applicationContext6, (Class<?>) BotForegroundService.class));
                            }
                            break;
                        }
                        return;
                    } catch (Throwable unused5) {
                        return;
                    }
                }
                return;
            default:
                MainActivity mainActivity = (MainActivity) this.c;
                JSONObject jSONObject = (JSONObject) this.d;
                int i3 = this.b;
                JSONArray jSONArray = (JSONArray) this.e;
                boolean z = MainActivity.z0;
                if (mainActivity.Q(jSONObject)) {
                    return;
                }
                mainActivity.g1(jSONObject);
                int iOptInt = jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1);
                if (iOptInt > 0) {
                    boolean z2 = BotForegroundService.j;
                    if (!BotForegroundService.j) {
                        int iOptInt2 = jSONObject.optInt("running_started", 0);
                        String strOptString = jSONObject.optString("running_guild_id", "—");
                        int iJ1 = MainActivity.j1(iOptInt);
                        Context applicationContext7 = mainActivity.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext7);
                        q6.a(applicationContext7, "Matches Started: " + iOptInt2 + "  |  Completed: " + jSONObject.optInt("running_completed", 0), "Team " + iJ1 + " Active · Guild " + strOptString, 4);
                    }
                }
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("teams");
                int length = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.length() : 0;
                mainActivity.u();
                if (!mainActivity.l && ((a1.b(mainActivity.k, "Home") || a1.b(mainActivity.k, "Dashboard") || a1.b(mainActivity.k, "Team")) && length != i3)) {
                    mainActivity.B0();
                    return;
                }
                int length2 = jSONArray.length();
                for (int i4 = 0; i4 < length2; i4++) {
                    JSONObject jSONObject2 = jSONArray.getJSONObject(i4);
                    mainActivity.m = Math.max(mainActivity.m, jSONObject2.optInt("id", 0));
                    mainActivity.f5o.add(new j4("[" + jSONObject2.optString("time") + "] " + jSONObject2.optString("msg"), jSONObject2.optString("level", "info")));
                    if (mainActivity.f5o.size() > 300) {
                        mainActivity.f5o.remove(0);
                    }
                }
                mainActivity.o1();
                return;
        }
    }
}
