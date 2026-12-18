package studio.guild.preview;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.os.BatteryManager;
import o.a1;
import o.g3;
import o.n0;

/* JADX INFO: loaded from: classes.dex */
public final class ScheduleReceiver extends BroadcastReceiver {
    public static final /* synthetic */ int a = 0;

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        a1.g("context", context);
        a1.g("intent", intent);
        boolean z = false;
        SharedPreferences sharedPreferences = context.getSharedPreferences("preview", 0);
        Object systemService = context.getSystemService("connectivity");
        a1.e("null cannot be cast to non-null type android.net.ConnectivityManager", systemService);
        ConnectivityManager connectivityManager = (ConnectivityManager) systemService;
        NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
        if (networkCapabilities != null && (networkCapabilities.hasTransport(1) || networkCapabilities.hasTransport(0) || networkCapabilities.hasTransport(3))) {
            z = true;
        }
        Object systemService2 = context.getSystemService("batterymanager");
        a1.e("null cannot be cast to non-null type android.os.BatteryManager", systemService2);
        int intProperty = ((BatteryManager) systemService2).getIntProperty(4);
        int i = sharedPreferences.getInt("sched_min_battery", 20);
        if (!z) {
            sharedPreferences.edit().putString("sched_last_status", "Skipped: No network connection").apply();
            return;
        }
        if (intProperty >= 0 && intProperty < i) {
            sharedPreferences.edit().putString("sched_last_status", "Skipped: Battery " + intProperty + "% < " + i + "%").apply();
            return;
        }
        int i2 = sharedPreferences.getInt("sched_team_id", -1);
        if (i2 <= 0) {
            sharedPreferences.edit().putString("sched_last_status", "Skipped: No team selected").apply();
            return;
        }
        n0 n0Var = n0.a;
        Context applicationContext = context.getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        n0.h(applicationContext, i2, new g3(sharedPreferences, i2, intProperty, 2));
    }
}
