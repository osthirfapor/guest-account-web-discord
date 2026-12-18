package studio.guild.preview;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import o.a1;
import o.f;
import o.g;
import o.j;
import o.n0;

/* JADX INFO: loaded from: classes.dex */
public final class BotForegroundService extends Service {
    public static volatile boolean j;
    public PowerManager.WakeLock a;
    public WifiManager.WifiLock b;
    public volatile boolean e;
    public long f;
    public long g;
    public int h;
    public final ExecutorService c = Executors.newSingleThreadExecutor();
    public final Handler d = new Handler(Looper.getMainLooper());
    public final j i = new j(this, 0);

    public final Notification a(String str, String str2) {
        Intent intent = new Intent(this, (Class<?>) MainActivity.class);
        intent.setFlags(603979776);
        PendingIntent activity = PendingIntent.getActivity(this, 0, intent, 201326592);
        Intent intent2 = new Intent(this, (Class<?>) BotForegroundService.class);
        intent2.setAction("studio.guild.preview.ACTION_STOP_BOTS");
        PendingIntent service = PendingIntent.getService(this, 1, intent2, 201326592);
        o.a aVar = o.a.a;
        SpannableString spannableString = new SpannableString(o.a.f("notif_stop", "STOP"));
        spannableString.setSpan(new ForegroundColorSpan(Color.rgb(255, 72, 72)), 0, spannableString.length(), 33);
        spannableString.setSpan(new StyleSpan(1), 0, spannableString.length(), 33);
        Notification.Action actionBuild = new Notification.Action.Builder(android.R.drawable.ic_media_pause, spannableString, service).build();
        a1.f("build(...)", actionBuild);
        int i = Build.VERSION.SDK_INT;
        Notification.Builder builder = new Notification.Builder(this, "guild_live_status_v3");
        if (i >= 31) {
            builder.setForegroundServiceBehavior(1);
        }
        Notification notificationBuild = builder.setContentTitle(str).setContentText(str2).setStyle(new Notification.BigTextStyle().bigText(str2)).setSmallIcon(R.drawable.crest).setContentIntent(activity).setOngoing(true).setOnlyAlertOnce(true).setVisibility(1).setCategory("service").setColor(Color.rgb(255, 72, 72)).addAction(actionBuild).build();
        a1.f("build(...)", notificationBuild);
        return notificationBuild;
    }

    public final void b() {
        WifiManager.WifiLock wifiLock;
        PowerManager.WakeLock wakeLock;
        try {
            PowerManager.WakeLock wakeLock2 = this.a;
            if (wakeLock2 != null && wakeLock2.isHeld() && (wakeLock = this.a) != null) {
                wakeLock.release();
            }
            WifiManager.WifiLock wifiLock2 = this.b;
            if (wifiLock2 == null || !wifiLock2.isHeld() || (wifiLock = this.b) == null) {
                return;
            }
            wifiLock.release();
        } catch (Throwable unused) {
        }
    }

    public final void c() {
        j = false;
        this.e = false;
        this.d.removeCallbacks(this.i);
        b();
        stopForeground(1);
        stopSelf();
    }

    public final void d(String str, String str2) {
        try {
            Object systemService = getSystemService("notification");
            a1.e("null cannot be cast to non-null type android.app.NotificationManager", systemService);
            ((NotificationManager) systemService).notify(7001, a(str, str2));
        } catch (Throwable unused) {
        }
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public final void onCreate() {
        super.onCreate();
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        SecureRuntime.checkIntegrity(applicationContext);
        o.a aVar = o.a.a;
        Context applicationContext2 = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext2);
        aVar.a(applicationContext2);
        Context applicationContext3 = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext3);
        NotificationChannel notificationChannel = new NotificationChannel("guild_live_status_v3", SecureRuntime.appTitle(applicationContext3) + " Live Status", 3);
        notificationChannel.setDescription("Shows live Team status, Matches Started, and Stop control");
        notificationChannel.setShowBadge(false);
        notificationChannel.setSound(null, null);
        notificationChannel.enableVibration(false);
        notificationChannel.setLockscreenVisibility(1);
        Object systemService = getSystemService("notification");
        a1.e("null cannot be cast to non-null type android.app.NotificationManager", systemService);
        ((NotificationManager) systemService).createNotificationChannel(notificationChannel);
        Object systemService2 = getSystemService("power");
        a1.e("null cannot be cast to non-null type android.os.PowerManager", systemService2);
        PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) systemService2).newWakeLock(1, "GuildGloryPro::BotWakeLock");
        wakeLockNewWakeLock.setReferenceCounted(false);
        this.a = wakeLockNewWakeLock;
        Object systemService3 = getApplicationContext().getSystemService("wifi");
        a1.e("null cannot be cast to non-null type android.net.wifi.WifiManager", systemService3);
        WifiManager.WifiLock wifiLockCreateWifiLock = ((WifiManager) systemService3).createWifiLock(Build.VERSION.SDK_INT >= 29 ? 4 : 3, "GuildGloryPro::BotWifiLock");
        wifiLockCreateWifiLock.setReferenceCounted(false);
        this.b = wifiLockCreateWifiLock;
    }

    @Override // android.app.Service
    public final void onDestroy() {
        j = false;
        this.e = false;
        this.d.removeCallbacks(this.i);
        b();
        super.onDestroy();
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i, int i2) {
        String strG;
        String strAppTitle;
        WifiManager.WifiLock wifiLock;
        PowerManager.WakeLock wakeLock;
        int i3 = 0;
        o.a aVar = o.a.a;
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        aVar.a(applicationContext);
        String action = intent != null ? intent.getAction() : null;
        if (action != null) {
            int iHashCode = action.hashCode();
            if (iHashCode != -1937503566) {
                if (iHashCode != -343228167) {
                    if (iHashCode == 2128104313 && action.equals("studio.guild.preview.ACTION_UPDATE")) {
                        String stringExtra = intent.getStringExtra("status_text");
                        if (stringExtra == null) {
                            stringExtra = o.a.g("notif_body_active", 0, 0, 0, 4);
                        }
                        String stringExtra2 = intent.getStringExtra("title_text");
                        if (stringExtra2 == null) {
                            Context applicationContext2 = getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext2);
                            stringExtra2 = SecureRuntime.appTitle(applicationContext2);
                        }
                        d(stringExtra2, stringExtra);
                        return 1;
                    }
                } else if (action.equals("studio.guild.preview.ACTION_STOP_BOTS")) {
                    this.e = false;
                    this.d.removeCallbacks(this.i);
                    d(o.a.f("notif_stopping_title", "notif_stopping_title"), o.a.f("notif_stopping_body", "notif_stopping_body"));
                    n0 n0Var = n0.a;
                    Context applicationContext3 = getApplicationContext();
                    a1.f("getApplicationContext(...)", applicationContext3);
                    n0.i(applicationContext3, new f(this, i3));
                    return 2;
                }
            } else if (action.equals("studio.guild.preview.ACTION_STOP")) {
                c();
                return 2;
            }
        }
        if (intent == null || (strG = intent.getStringExtra("status_text")) == null) {
            strG = o.a.g("notif_body_active", 0, 0, 0, 4);
        }
        if (intent == null || (strAppTitle = intent.getStringExtra("title_text")) == null) {
            Context applicationContext4 = getApplicationContext();
            a1.f("getApplicationContext(...)", applicationContext4);
            strAppTitle = SecureRuntime.appTitle(applicationContext4);
        }
        Notification notificationA = a(strAppTitle, strG);
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(7001, notificationA, 1);
        } else {
            startForeground(7001, notificationA);
        }
        j = true;
        try {
            PowerManager.WakeLock wakeLock2 = this.a;
            if (wakeLock2 != null && !wakeLock2.isHeld() && (wakeLock = this.a) != null) {
                wakeLock.acquire(43200000L);
            }
            WifiManager.WifiLock wifiLock2 = this.b;
            if (wifiLock2 != null && !wifiLock2.isHeld() && (wifiLock = this.b) != null) {
                wifiLock.acquire();
            }
        } catch (Throwable unused) {
        }
        int intExtra = intent != null ? intent.getIntExtra("start_team_id", -1) : -1;
        if (intExtra > 0) {
            n0 n0Var2 = n0.a;
            Context applicationContext5 = getApplicationContext();
            a1.f("getApplicationContext(...)", applicationContext5);
            n0.h(applicationContext5, intExtra, new g(i3));
        }
        if (!this.e) {
            this.e = true;
            this.d.postDelayed(this.i, 1500L);
        }
        return 1;
    }
}
