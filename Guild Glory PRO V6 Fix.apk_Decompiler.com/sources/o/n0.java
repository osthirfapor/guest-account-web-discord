package o;

import android.content.Context;
import java.util.Locale;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.BiConsumer;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final class n0 {
    public static final n0 a = new n0();
    public static final ExecutorService b;
    public static final ScheduledExecutorService c;
    public static final Object d;
    public static CompletableFuture e;
    public static final AtomicLong f;
    public static final AtomicLong g;
    public static final AtomicBoolean h;
    public static volatile int i;
    public static volatile int j;
    public static volatile String k;
    public static volatile int l;
    public static volatile JSONObject m;

    static {
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        b = executorServiceNewSingleThreadExecutor;
        c = Executors.newSingleThreadScheduledExecutor();
        a1.f("workExec", executorServiceNewSingleThreadExecutor);
        d = new Object();
        f = new AtomicLong(0L);
        g = new AtomicLong(0L);
        h = new AtomicBoolean(false);
        i = -1;
        j = 1;
        l = -1;
        JSONObject jSONObjectPut = new JSONObject().put("guilds", new JSONArray()).put("active_guild_id", "").put("teams", new JSONArray()).put("jobs", new JSONArray()).put("engine_ready", false).put("game_session_state", "NONE").put("engine", new JSONObject());
        a1.f("put(...)", jSONObjectPut);
        m = jSONObjectPut;
    }

    public static String b() {
        return k;
    }

    public static String c(Context context) {
        String upperCase;
        String string;
        a1.g("context", context);
        String string2 = context.getApplicationContext().getSharedPreferences("preview", 0).getString("udp_stream_mode", "A");
        if (string2 == null || (string = e6.F(string2).toString()) == null) {
            upperCase = "A";
        } else {
            upperCase = string.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase);
        }
        return upperCase.equals("B") ? "B" : "A";
    }

    public static boolean d() {
        return j == 6 || j == 7 || j == 8;
    }

    public static CompletableFuture e(Context context, long j2, Function2 function2) {
        final Context applicationContext = context.getApplicationContext();
        final long j3 = f.get();
        synchronized (d) {
            CompletableFuture completableFuture = e;
            if (completableFuture != null && !completableFuture.isDone()) {
                if (function2 != null) {
                    completableFuture.whenComplete((BiConsumer) new c0(new b0(function2, j3), 2));
                }
                return completableFuture;
            }
            if (d()) {
                Boolean bool = Boolean.TRUE;
                CompletableFuture completableFutureCompletedFuture = CompletableFuture.completedFuture(bool);
                if (function2 != null) {
                    function2.invoke(bool, null);
                }
                a1.d(completableFutureCompletedFuture);
                return completableFutureCompletedFuture;
            }
            final CompletableFuture completableFuture2 = new CompletableFuture();
            e = completableFuture2;
            k = null;
            j = 2;
            final ScheduledFuture<?> scheduledFutureSchedule = c.schedule(new z(completableFuture2, j2, 0), j2, TimeUnit.MILLISECONDS);
            a1.f("schedule(...)", scheduledFutureSchedule);
            b.execute(new Runnable() { // from class: o.a0
                @Override // java.lang.Runnable
                public final void run() {
                    Object obj;
                    final long j4 = j3;
                    CompletableFuture completableFuture3 = completableFuture2;
                    Context context2 = applicationContext;
                    ScheduledFuture scheduledFuture = scheduledFutureSchedule;
                    try {
                        AtomicLong atomicLong = n0.f;
                        if (atomicLong.get() != j4) {
                            completableFuture3.complete(Boolean.FALSE);
                            scheduledFuture.cancel(false);
                            obj = n0.d;
                            synchronized (obj) {
                                if (n0.e == completableFuture3) {
                                    n0.e = null;
                                }
                            }
                        } else {
                            SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                            a1.d(context2);
                            secureRuntime.ensureBooted(context2, new Function1() { // from class: o.g0
                                /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                                /* JADX WARN: Code duplicated, block: B:21:0x0044  */
                                @Override // kotlin.jvm.functions.Function1
                                public final Object invoke(Object obj2) {
                                    int i2;
                                    long j5 = j4;
                                    String str = (String) obj2;
                                    a1.g("step", str);
                                    if (n0.f.get() == j5) {
                                        switch (str) {
                                            case "DEPENDENCIES":
                                                i2 = 5;
                                                break;
                                            case "VALIDATING":
                                                i2 = 3;
                                                break;
                                            case "PREPARING":
                                                i2 = 2;
                                                break;
                                            case "INITIALIZING":
                                                i2 = 4;
                                                break;
                                            default:
                                                i2 = n0.j;
                                                break;
                                        }
                                        n0.j = i2;
                                    }
                                    return q6.c;
                                }
                            });
                            if (atomicLong.get() != j4) {
                                secureRuntime.resetSession();
                                completableFuture3.complete(Boolean.FALSE);
                                scheduledFuture.cancel(false);
                                obj = n0.d;
                                synchronized (obj) {
                                    if (n0.e == completableFuture3) {
                                        n0.e = null;
                                    }
                                }
                            } else {
                                try {
                                    JSONObject jSONObject = new JSONObject();
                                    n0 n0Var = n0.a;
                                    JSONObject jSONObjectPut = jSONObject.put("udp_mode", n0.c(context2));
                                    a1.f("put(...)", jSONObjectPut);
                                    secureRuntime.call(context2, "set_udp_mode", jSONObjectPut);
                                } catch (Throwable unused) {
                                }
                                try {
                                    boolean zIsPerIdDeviceBindingEnabled = SecureRuntime.isPerIdDeviceBindingEnabled(context2);
                                    SecureRuntime secureRuntime2 = SecureRuntime.INSTANCE;
                                    JSONObject jSONObjectPut2 = new JSONObject().put("enabled", zIsPerIdDeviceBindingEnabled);
                                    a1.f("put(...)", jSONObjectPut2);
                                    secureRuntime2.call(context2, "set_device_binding_mode", jSONObjectPut2);
                                } catch (Throwable unused2) {
                                }
                                SecureRuntime secureRuntime3 = SecureRuntime.INSTANCE;
                                JSONObject jSONObjectCall$default = SecureRuntime.call$default(secureRuntime3, context2, "get_state", null, 4, null);
                                if (n0.f.get() != j4) {
                                    secureRuntime3.resetSession();
                                    completableFuture3.complete(Boolean.FALSE);
                                    scheduledFuture.cancel(false);
                                    obj = n0.d;
                                    synchronized (obj) {
                                        if (n0.e == completableFuture3) {
                                            n0.e = null;
                                        }
                                    }
                                } else {
                                    if (jSONObjectCall$default.optBoolean("ok", false)) {
                                        JSONObject jSONObjectOptJSONObject = jSONObjectCall$default.optJSONObject("data");
                                        if (jSONObjectOptJSONObject != null) {
                                            n0.m = jSONObjectOptJSONObject;
                                        }
                                        n0 n0Var2 = n0.a;
                                        n0.f();
                                        completableFuture3.complete(Boolean.TRUE);
                                    } else {
                                        n0.k = jSONObjectCall$default.optString("error", "Failed to fetch engine state");
                                        n0.j = 10;
                                        completableFuture3.complete(Boolean.FALSE);
                                    }
                                    scheduledFuture.cancel(false);
                                    obj = n0.d;
                                    synchronized (obj) {
                                        if (n0.e == completableFuture3) {
                                            n0.e = null;
                                        }
                                    }
                                }
                            }
                        }
                    } catch (Throwable th) {
                        try {
                            if (n0.f.get() == j4) {
                                SecureRuntime secureRuntime4 = SecureRuntime.INSTANCE;
                                String lastError = secureRuntime4.getLastError();
                                if (lastError == null && (lastError = n0.k) == null) {
                                    lastError = secureRuntime4.getLastBootDetail();
                                }
                                if (lastError == null && (lastError = th.getMessage()) == null) {
                                    lastError = th.getClass().getSimpleName();
                                }
                                n0.k = lastError;
                                n0.j = 10;
                            }
                            SecureRuntime.INSTANCE.resetSession();
                            completableFuture3.complete(Boolean.FALSE);
                            scheduledFuture.cancel(false);
                            obj = n0.d;
                            synchronized (obj) {
                                if (n0.e == completableFuture3) {
                                    n0.e = null;
                                }
                            }
                        } catch (Throwable th2) {
                            scheduledFuture.cancel(false);
                            synchronized (n0.d) {
                                if (n0.e == completableFuture3) {
                                    n0.e = null;
                                }
                                throw th2;
                            }
                        }
                    }
                }
            });
            if (function2 != null) {
                completableFuture2.whenComplete((BiConsumer) new c0(new b0(j3, function2, 0), 0));
            }
            return completableFuture2;
        }
    }

    public static void f() {
        int i2;
        if (j == 9) {
            return;
        }
        if (!m.optBoolean("engine_ready", false)) {
            j = 1;
            return;
        }
        int iOptInt = m.isNull("running_team_id") ? -1 : m.optInt("running_team_id", -1);
        String strOptString = m.optString("game_session_state", "NONE");
        if (iOptInt <= 0 || !a1.b(strOptString, "ACTIVE")) {
            i2 = iOptInt > 0 ? 7 : 6;
        } else {
            i2 = 8;
        }
        j = i2;
    }

    public static void g(Context context, Function2 function2) {
        Context applicationContext = context.getApplicationContext();
        synchronized (d) {
            CompletableFuture completableFuture = e;
            if (completableFuture != null && !completableFuture.isDone()) {
                completableFuture.whenComplete((BiConsumer) new c0(new b0(f.get(), function2, 1), 1));
                return;
            }
            f.incrementAndGet();
            g.incrementAndGet();
            i = -1;
            k = null;
            j = 1;
            a1.d(applicationContext);
            e(applicationContext, 150000L, function2);
        }
    }

    public static void h(Context context, final int i2, final Function1 function1) {
        final Context applicationContext = context.getApplicationContext();
        if (j == 7 && i == i2) {
            JSONObject jSONObjectPut = new JSONObject().put("ok", true).put("deduped", true);
            a1.f("put(...)", jSONObjectPut);
            function1.invoke(jSONObjectPut);
            return;
        }
        i = i2;
        final long jIncrementAndGet = g.incrementAndGet();
        k = null;
        boolean z = BotForegroundService.j;
        a1.d(applicationContext);
        q6.a(applicationContext, "Matches Started: 0  |  Connecting bots...", "Team " + i2 + " Active · Starting...", 4);
        final long j2 = 150000;
        e(applicationContext, 150000L, new Function2() { // from class: o.i0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) throws JSONException {
                final long j3 = jIncrementAndGet;
                final int i3 = i2;
                final Function1 function2 = function1;
                final Context context2 = applicationContext;
                final long j4 = j2;
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                String str = (String) obj2;
                if (n0.g.get() != j3) {
                    if (n0.i == i3) {
                        n0.i = -1;
                    }
                    JSONObject jSONObjectPut2 = new JSONObject().put("ok", false).put("aborted", true).put("error", "Start cancelled");
                    a1.f("put(...)", jSONObjectPut2);
                    function2.invoke(jSONObjectPut2);
                } else if (zBooleanValue) {
                    n0.j = 7;
                    final ScheduledFuture<?> scheduledFutureSchedule = n0.c.schedule(new Runnable() { // from class: o.d0
                        @Override // java.lang.Runnable
                        public final void run() throws JSONException {
                            long j5 = j3;
                            int i4 = i3;
                            long j6 = j4;
                            Context context3 = context2;
                            if (n0.g.get() == j5 && n0.j == 7) {
                                n0.i = -1;
                                n0.k = "Team " + i4 + " start timed out after " + (j6 / ((long) 1000)) + "s";
                                n0.j = 10;
                                SecureRuntime.INSTANCE.resetSession();
                                boolean z2 = BotForegroundService.j;
                                q6.b(context3);
                            }
                        }
                    }, j4, TimeUnit.MILLISECONDS);
                    n0.b.execute(new Runnable() { // from class: o.e0
                        @Override // java.lang.Runnable
                        public final void run() {
                            long j5 = j3;
                            Function1 function3 = function2;
                            Context context3 = context2;
                            int i4 = i3;
                            ScheduledFuture scheduledFuture = scheduledFutureSchedule;
                            AtomicLong atomicLong = n0.g;
                            if (atomicLong.get() != j5) {
                                JSONObject jSONObjectPut3 = new JSONObject().put("ok", false).put("aborted", true).put("error", "Start cancelled");
                                a1.f("put(...)", jSONObjectPut3);
                                function3.invoke(jSONObjectPut3);
                                if (n0.i == i4) {
                                    n0.i = -1;
                                }
                                scheduledFuture.cancel(false);
                                return;
                            }
                            SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                            JSONObject jSONObjectPut4 = new JSONObject().put("team_id", i4);
                            n0 n0Var = n0.a;
                            try {
                                JSONObject jSONObjectPut5 = jSONObjectPut4.put("udp_mode", n0.c(context3));
                                a1.f("put(...)", jSONObjectPut5);
                                JSONObject jSONObjectCall = secureRuntime.call(context3, "start_team", jSONObjectPut5);
                                if (atomicLong.get() != j5) {
                                    secureRuntime.resetSession();
                                    boolean z2 = BotForegroundService.j;
                                    q6.b(context3);
                                    JSONObject jSONObjectPut6 = new JSONObject().put("ok", false).put("aborted", true).put("error", "Start cancelled");
                                    a1.f("put(...)", jSONObjectPut6);
                                    function3.invoke(jSONObjectPut6);
                                    if (n0.i == i4) {
                                        n0.i = -1;
                                    }
                                    scheduledFuture = scheduledFuture;
                                } else {
                                    scheduledFuture = scheduledFuture;
                                    if (jSONObjectCall.optBoolean("ok", false)) {
                                        JSONObject jSONObjectOptJSONObject = jSONObjectCall.optJSONObject("data");
                                        if (jSONObjectOptJSONObject != null) {
                                            n0.m = jSONObjectOptJSONObject;
                                        }
                                        n0.f();
                                        function3.invoke(jSONObjectCall);
                                    } else {
                                        n0.j = n0.d() ? 6 : 10;
                                        if (n0.m.isNull("running_team_id")) {
                                            boolean z3 = BotForegroundService.j;
                                            q6.b(context3);
                                        }
                                        function3.invoke(jSONObjectCall);
                                    }
                                    if (n0.i == i4) {
                                        n0.i = -1;
                                    }
                                }
                            } catch (Throwable th) {
                                th = th;
                                scheduledFuture = scheduledFuture;
                                try {
                                    String str2 = "Start failed";
                                    if (n0.g.get() == j5) {
                                        String message = th.getMessage();
                                        if (message == null) {
                                            message = "Start failed";
                                        }
                                        n0.k = message;
                                        n0.j = 10;
                                        SecureRuntime.INSTANCE.resetSession();
                                        boolean z4 = BotForegroundService.j;
                                        q6.b(context3);
                                    }
                                    JSONObject jSONObjectPut7 = new JSONObject().put("ok", false);
                                    String message2 = th.getMessage();
                                    if (message2 != null) {
                                        str2 = message2;
                                    }
                                    JSONObject jSONObjectPut8 = jSONObjectPut7.put("error", str2);
                                    a1.f("put(...)", jSONObjectPut8);
                                    function3.invoke(jSONObjectPut8);
                                } finally {
                                    if (n0.i == i4) {
                                        n0.i = -1;
                                    }
                                    scheduledFuture.cancel(false);
                                }
                            }
                        }
                    });
                } else {
                    n0.i = -1;
                    boolean z2 = BotForegroundService.j;
                    q6.b(context2);
                    JSONObject jSONObjectPut3 = new JSONObject().put("ok", false);
                    if (str == null) {
                        str = "Engine preparation failed";
                    }
                    JSONObject jSONObjectPut4 = jSONObjectPut3.put("error", str);
                    a1.f("put(...)", jSONObjectPut4);
                    function2.invoke(jSONObjectPut4);
                }
                return q6.c;
            }
        });
    }

    public static void i(Context context, Function1 function1) {
        Context applicationContext = context.getApplicationContext();
        f.incrementAndGet();
        g.incrementAndGet();
        i = -1;
        j = 9;
        b.execute(new j0(applicationContext, function1, 1));
    }

    public final void a(Context context, String str, JSONObject jSONObject, Function1 function1) {
        a1.g("params", jSONObject);
        Context applicationContext = context.getApplicationContext();
        a1.d(applicationContext);
        e(applicationContext, 150000L, new f0(function1, applicationContext, str, jSONObject, 0));
    }
}
