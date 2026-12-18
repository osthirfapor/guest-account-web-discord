package o;

import android.content.Context;
import android.content.ContextWrapper;
import android.widget.ImageView;
import org.json.JSONArray;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final class j implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ ContextWrapper b;

    public /* synthetic */ j(ContextWrapper contextWrapper, int i) {
        this.a = i;
        this.b = contextWrapper;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i = 0;
        switch (this.a) {
            case 0:
                if (((BotForegroundService) this.b).e) {
                    final long jCurrentTimeMillis = System.currentTimeMillis();
                    BotForegroundService botForegroundService = (BotForegroundService) this.b;
                    if (jCurrentTimeMillis - botForegroundService.f > 15000) {
                        botForegroundService.f = jCurrentTimeMillis;
                        Context applicationContext = botForegroundService.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext);
                        if (!SecureRuntime.checkIntegrity(applicationContext)) {
                            ((BotForegroundService) this.b).e = false;
                            n0 n0Var = n0.a;
                            Context applicationContext2 = ((BotForegroundService) this.b).getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext2);
                            n0.i(applicationContext2, new f((BotForegroundService) this.b, 1));
                        }
                    }
                    n0 n0Var2 = n0.a;
                    if (n0.d()) {
                        final BotForegroundService botForegroundService2 = (BotForegroundService) this.b;
                        botForegroundService2.c.execute(new Runnable() { // from class: o.i
                            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                            /* JADX WARN: Code duplicated, block: B:111:0x0281 A[Catch: all -> 0x02c4, TryCatch #0 {all -> 0x02c4, blocks: (B:3:0x000c, B:6:0x001a, B:8:0x002d, B:9:0x0030, B:11:0x0034, B:13:0x003b, B:14:0x0050, B:16:0x0054, B:18:0x0058, B:20:0x005c, B:23:0x0061, B:24:0x0066, B:25:0x0067, B:26:0x007d, B:28:0x0099, B:30:0x00a7, B:32:0x00af, B:35:0x00ba, B:39:0x00ce, B:42:0x00e4, B:44:0x00eb, B:46:0x00fb, B:56:0x0126, B:58:0x0151, B:60:0x0158, B:62:0x0165, B:65:0x017f, B:67:0x0187, B:70:0x018f, B:72:0x0198, B:74:0x01a2, B:75:0x01a6, B:77:0x01ab, B:89:0x01d0, B:90:0x01d2, B:80:0x01b5, B:83:0x01be, B:86:0x01c7, B:94:0x01e0, B:96:0x01f4, B:98:0x0225, B:97:0x020f, B:92:0x01d7, B:100:0x022c, B:104:0x0236, B:106:0x023e, B:108:0x0267, B:107:0x0253, B:109:0x0273, B:111:0x0281, B:113:0x0299, B:112:0x0291, B:38:0x00ca, B:114:0x02af), top: B:121:0x000c }] */
                            /* JADX WARN: Code duplicated, block: B:112:0x0291 A[Catch: all -> 0x02c4, TryCatch #0 {all -> 0x02c4, blocks: (B:3:0x000c, B:6:0x001a, B:8:0x002d, B:9:0x0030, B:11:0x0034, B:13:0x003b, B:14:0x0050, B:16:0x0054, B:18:0x0058, B:20:0x005c, B:23:0x0061, B:24:0x0066, B:25:0x0067, B:26:0x007d, B:28:0x0099, B:30:0x00a7, B:32:0x00af, B:35:0x00ba, B:39:0x00ce, B:42:0x00e4, B:44:0x00eb, B:46:0x00fb, B:56:0x0126, B:58:0x0151, B:60:0x0158, B:62:0x0165, B:65:0x017f, B:67:0x0187, B:70:0x018f, B:72:0x0198, B:74:0x01a2, B:75:0x01a6, B:77:0x01ab, B:89:0x01d0, B:90:0x01d2, B:80:0x01b5, B:83:0x01be, B:86:0x01c7, B:94:0x01e0, B:96:0x01f4, B:98:0x0225, B:97:0x020f, B:92:0x01d7, B:100:0x022c, B:104:0x0236, B:106:0x023e, B:108:0x0267, B:107:0x0253, B:109:0x0273, B:111:0x0281, B:113:0x0299, B:112:0x0291, B:38:0x00ca, B:114:0x02af), top: B:121:0x000c }] */
                            /* JADX WARN: Code duplicated, block: B:76:0x01a9  */
                            /* JADX WARN: Code duplicated, block: B:79:0x01b3  */
                            /* JADX WARN: Instruction removed from duplicated block: B:111:0x0281, please report this as an issue */
                            @Override // java.lang.Runnable
                            public final void run() {
                                int iOptInt;
                                boolean z;
                                String strOptString;
                                int i2;
                                String strF;
                                String strG;
                                int length;
                                int i3;
                                int i4;
                                long j = jCurrentTimeMillis;
                                BotForegroundService botForegroundService3 = botForegroundService2;
                                j jVar = this;
                                try {
                                    if (j - botForegroundService3.g >= 300000) {
                                        botForegroundService3.g = j;
                                        SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                                        Context applicationContext3 = botForegroundService3.getApplicationContext();
                                        a1.f("getApplicationContext(...)", applicationContext3);
                                        a5 a5VarVerifyActionWithServer = secureRuntime.verifyActionWithServer(applicationContext3);
                                        if (a5VarVerifyActionWithServer instanceof u4) {
                                            botForegroundService3.h = 0;
                                        } else {
                                            if (!(a5VarVerifyActionWithServer instanceof x4)) {
                                                if (!(a5VarVerifyActionWithServer instanceof w4) && !(a5VarVerifyActionWithServer instanceof v4) && !(a5VarVerifyActionWithServer instanceof y4) && !(a5VarVerifyActionWithServer instanceof z4)) {
                                                    throw new i4();
                                                }
                                                botForegroundService3.e = false;
                                                n0 n0Var3 = n0.a;
                                                Context applicationContext4 = botForegroundService3.getApplicationContext();
                                                a1.f("getApplicationContext(...)", applicationContext4);
                                                n0.i(applicationContext4, new f(botForegroundService3, 3));
                                                return;
                                            }
                                            int i5 = botForegroundService3.h + 1;
                                            botForegroundService3.h = i5;
                                            if (i5 >= 2) {
                                                botForegroundService3.e = false;
                                                n0 n0Var4 = n0.a;
                                                Context applicationContext5 = botForegroundService3.getApplicationContext();
                                                a1.f("getApplicationContext(...)", applicationContext5);
                                                n0.i(applicationContext5, new f(botForegroundService3, 2));
                                                return;
                                            }
                                        }
                                    }
                                    SecureRuntime secureRuntime2 = SecureRuntime.INSTANCE;
                                    Context applicationContext6 = botForegroundService3.getApplicationContext();
                                    a1.f("getApplicationContext(...)", applicationContext6);
                                    JSONObject jSONObjectCall$default = SecureRuntime.call$default(secureRuntime2, applicationContext6, "get_state", null, 4, null);
                                    if (jSONObjectCall$default.optBoolean("ok", false)) {
                                        JSONObject jSONObject = jSONObjectCall$default.getJSONObject("data");
                                        if (jSONObject.optBoolean("version_expired", false) || jSONObject.optBoolean("key_revoked", false) || jSONObject.optBoolean("integrity_locked", false)) {
                                            botForegroundService3.e = false;
                                            n0 n0Var5 = n0.a;
                                            Context applicationContext7 = botForegroundService3.getApplicationContext();
                                            a1.f("getApplicationContext(...)", applicationContext7);
                                            n0.i(applicationContext7, new f(botForegroundService3, 4));
                                            return;
                                        }
                                        n0 n0Var6 = n0.a;
                                        n0.m = jSONObject;
                                        n0.f();
                                        int iOptInt2 = jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1);
                                        int i6 = n0.i;
                                        String strOptString2 = jSONObject.optString("game_session_state", "NONE");
                                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("jobs");
                                        if (jSONArrayOptJSONArray == null) {
                                            iOptInt = 0;
                                            z = false;
                                            strOptString = "";
                                            i2 = 4;
                                            break;
                                        }
                                        int length2 = jSONArrayOptJSONArray.length();
                                        int i7 = 0;
                                        while (true) {
                                            if (i7 >= length2) {
                                                iOptInt = 0;
                                                z = false;
                                                strOptString = "";
                                                i2 = 4;
                                                break;
                                            }
                                            JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i7);
                                            if (a1.b(jSONObject2.optString("status"), "running")) {
                                                strOptString = jSONObject2.optString("kind");
                                                iOptInt = jSONObject2.optInt("done", 0);
                                                int iOptInt3 = jSONObject2.optInt("total", 4);
                                                z = true;
                                                i2 = iOptInt3 < 1 ? 1 : iOptInt3;
                                                break;
                                            }
                                            i7++;
                                        }
                                        if (iOptInt2 > 0) {
                                            String strOptString3 = jSONObject.optString("running_guild_id", "—");
                                            int iOptInt4 = jSONObject.optInt("running_started", 0);
                                            int iOptInt5 = jSONObject.optInt("running_completed", 0);
                                            String str = "Team " + iOptInt2;
                                            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("teams");
                                            if (jSONArrayOptJSONArray2 == null) {
                                                length = 4;
                                                i3 = 0;
                                                break;
                                            }
                                            int length3 = jSONArrayOptJSONArray2.length();
                                            int i8 = 0;
                                            while (true) {
                                                if (i8 < length3) {
                                                    JSONObject jSONObject3 = jSONArrayOptJSONArray2.getJSONObject(i8);
                                                    if (jSONObject3.optInt("id", -1) == iOptInt2) {
                                                        String strOptString4 = jSONObject3.optString("name", "");
                                                        a1.f("optString(...)", strOptString4);
                                                        String string = e6.F(strOptString4).toString();
                                                        if (string.length() > 0) {
                                                            str = string;
                                                        }
                                                        JSONArray jSONArrayOptJSONArray3 = jSONObject3.optJSONArray("members");
                                                        if (jSONArrayOptJSONArray3 != null) {
                                                            length = jSONArrayOptJSONArray3.length();
                                                            if (length < 1) {
                                                                length = 1;
                                                            }
                                                            int length4 = jSONArrayOptJSONArray3.length();
                                                            int i9 = 0;
                                                            int i10 = 0;
                                                            while (i9 < length4) {
                                                                String strOptString5 = jSONArrayOptJSONArray3.getJSONObject(i9).optString("status", "");
                                                                if (strOptString5 != null) {
                                                                    switch (strOptString5) {
                                                                        case "ONLINE":
                                                                        case "IN_TEAM":
                                                                        case "SEARCHING":
                                                                        case "IN_MATCH":
                                                                            i4 = 1;
                                                                            i10++;
                                                                            break;
                                                                        default:
                                                                            i4 = 1;
                                                                            break;
                                                                    }
                                                                } else {
                                                                    i4 = 1;
                                                                }
                                                                i9 += i4;
                                                            }
                                                            i3 = i10;
                                                        }
                                                    } else {
                                                        i8++;
                                                    }
                                                }
                                                length = 4;
                                                i3 = 0;
                                                break;
                                            }
                                            a aVar = a.a;
                                            botForegroundService3.d(a.g("notif_team_active", str, strOptString3), a1.b(strOptString2, "ACTIVE") ? a.g("notif_body_active", Integer.valueOf(iOptInt4), Integer.valueOf(iOptInt5), Integer.valueOf(i3), Integer.valueOf(length)) : a.g("notif_body_conn", Integer.valueOf(iOptInt4), Integer.valueOf(i3), Integer.valueOf(length)));
                                        } else if (i6 <= 0) {
                                            n0 n0Var7 = n0.a;
                                            if (n0.j == 7) {
                                                if (i6 > 0) {
                                                    strF = "Team " + i6;
                                                } else {
                                                    a aVar2 = a.a;
                                                    strF = a.f("nav_team", "nav_team");
                                                }
                                                a aVar3 = a.a;
                                                botForegroundService3.d(a.g("notif_team_starting", strF), a.f("notif_body_starting", "notif_body_starting"));
                                            } else {
                                                if (!z) {
                                                    botForegroundService3.d.post(new h(botForegroundService3, 1));
                                                    return;
                                                }
                                                if (a1.b(strOptString, "auto_create")) {
                                                    a aVar4 = a.a;
                                                    strG = a.g("notif_creating_acc", Integer.valueOf(iOptInt), Integer.valueOf(i2));
                                                } else {
                                                    a aVar5 = a.a;
                                                    strG = a.g("notif_verifying_acc", Integer.valueOf(iOptInt), Integer.valueOf(i2));
                                                }
                                                a aVar6 = a.a;
                                                botForegroundService3.d(strG, a.f("notif_running_bg", "notif_running_bg"));
                                            }
                                        } else {
                                            if (i6 > 0) {
                                                strF = "Team " + i6;
                                            } else {
                                                a aVar7 = a.a;
                                                strF = a.f("nav_team", "nav_team");
                                            }
                                            a aVar8 = a.a;
                                            botForegroundService3.d(a.g("notif_team_starting", strF), a.f("notif_body_starting", "notif_body_starting"));
                                        }
                                    }
                                } catch (Throwable unused) {
                                }
                                if (botForegroundService3.e) {
                                    botForegroundService3.d.postDelayed(jVar, 2000L);
                                }
                            }
                        });
                    } else if (n0.j != 10 && n0.j != 1) {
                        ((BotForegroundService) this.b).d.postDelayed(this, 1500L);
                    } else if (n0.i > 0) {
                        ((BotForegroundService) this.b).d.postDelayed(this, 1500L);
                    } else {
                        ((BotForegroundService) this.b).c();
                    }
                    break;
                }
                break;
            case 1:
                n0 n0Var3 = n0.a;
                boolean zD = n0.d();
                FloatingOverlayService floatingOverlayService = (FloatingOverlayService) this.b;
                if (zD) {
                    Context applicationContext3 = floatingOverlayService.getApplicationContext();
                    a1.f("getApplicationContext(...)", applicationContext3);
                    r0 r0Var = new r0(floatingOverlayService, 2);
                    if (n0.d() && n0.h.compareAndSet(false, true)) {
                        n0.b.execute(new j0(applicationContext3.getApplicationContext(), r0Var, i));
                    }
                }
                boolean z = FloatingOverlayService.x;
                floatingOverlayService.n();
                floatingOverlayService.f4o.postDelayed(this, 1000L);
                break;
            default:
                ((MainActivity) this.b).getClass();
                if (MainActivity.l1()) {
                    n0 n0Var4 = n0.a;
                    if (n0.d()) {
                        MainActivity mainActivity = (MainActivity) this.b;
                        mainActivity.getClass();
                        JSONArray jSONArrayOptJSONArray = n0.m.optJSONArray("teams");
                        int length = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.length() : 0;
                        Context applicationContext4 = mainActivity.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext4);
                        int i2 = mainActivity.m;
                        p1 p1Var = new p1(mainActivity, length);
                        if (n0.d() && n0.h.compareAndSet(false, true)) {
                            n0.b.execute(new l0(applicationContext4.getApplicationContext(), i2, p1Var, i));
                        }
                    }
                }
                ((MainActivity) this.b).getClass();
                if (MainActivity.l1()) {
                    ((MainActivity) this.b).m1();
                }
                ((MainActivity) this.b).getClass();
                if (MainActivity.l1() && a1.b(((MainActivity) this.b).k, "Dashboard")) {
                    MainActivity mainActivity2 = (MainActivity) this.b;
                    if (!mainActivity2.l) {
                        mainActivity2.p1();
                    }
                }
                boolean z2 = FloatingOverlayService.x;
                if (!Boolean.valueOf(FloatingOverlayService.x).equals(((MainActivity) this.b).y0)) {
                    MainActivity mainActivity3 = (MainActivity) this.b;
                    ImageView imageView = mainActivity3.w0;
                    if (imageView == null) {
                        imageView = null;
                    }
                    if (imageView != null) {
                        mainActivity3.n1(imageView);
                    }
                }
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                MainActivity mainActivity4 = (MainActivity) this.b;
                if (jCurrentTimeMillis2 - mainActivity4.n > 8000) {
                    mainActivity4.n = jCurrentTimeMillis2;
                    Context applicationContext5 = mainActivity4.getApplicationContext();
                    a1.f("getApplicationContext(...)", applicationContext5);
                    SecureRuntime.checkIntegrity(applicationContext5);
                }
                ((MainActivity) this.b).g.postDelayed(this, 1000L);
                break;
        }
    }
}
