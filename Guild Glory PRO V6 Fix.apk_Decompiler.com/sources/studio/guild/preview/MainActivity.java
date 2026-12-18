package studio.guild.preview;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlarmManager;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.Editable;
import android.text.InputFilter;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.method.DigitsKeyListener;
import android.text.method.PasswordTransformationMethod;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Space;
import android.widget.TextView;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Pattern;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import o.a1;
import o.a2;
import o.b;
import o.b4;
import o.c1;
import o.c2;
import o.d2;
import o.d3;
import o.d4;
import o.d6;
import o.e2;
import o.e4;
import o.e6;
import o.f1;
import o.f3;
import o.f4;
import o.g1;
import o.g4;
import o.h1;
import o.i1;
import o.j;
import o.j0;
import o.j1;
import o.j4;
import o.k1;
import o.k2;
import o.l;
import o.l0;
import o.l1;
import o.l2;
import o.l3;
import o.m;
import o.m0;
import o.m1;
import o.m4;
import o.m6;
import o.n;
import o.n0;
import o.n1;
import o.n3;
import o.n4;
import o.o1;
import o.o6;
import o.p4;
import o.p6;
import o.q1;
import o.q6;
import o.r1;
import o.r2;
import o.s;
import o.s0;
import o.s3;
import o.t1;
import o.v;
import o.v1;
import o.v2;
import o.v3;
import o.w1;
import o.w2;
import o.w3;
import o.x3;
import o.y0;
import o.y3;
import o.z;
import o.z0;
import o.z1;
import o.z3;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final class MainActivity extends Activity {
    public static volatile boolean A0 = false;
    public static volatile String B0 = "";
    public static volatile boolean C0 = false;
    public static volatile String D0 = "";
    public static volatile boolean E0;
    public static volatile boolean z0;
    public TextView A;
    public Button B;
    public Button C;
    public TextView E;
    public TextView F;
    public TextView G;
    public TextView H;
    public TextView I;
    public TextView J;
    public TextView K;
    public TextView L;
    public LinearLayout M;
    public LinearLayout N;
    public ProgressBar O;
    public TextView P;
    public TextView Q;
    public Button R;
    public TextView T;
    public long U;
    public boolean X;
    public boolean Y;
    public boolean Z;
    public boolean a0;
    public long b0;
    public boolean c0;
    public AlertDialog d0;
    public boolean e0;
    public AlertDialog f0;
    public AlertDialog g0;
    public AlertDialog h0;
    public LinearLayout i;
    public EditText i0;
    public LinearLayout j;
    public boolean k0;
    public boolean l;
    public int m;
    public long n;
    public AlertDialog n0;
    public AlertDialog p0;
    public final List r0;
    public AlertDialog s0;
    public AlertDialog t0;
    public TextView u;
    public final String u0;
    public final j v0;
    public TextView w;
    public ImageView w0;
    public TextView x;
    public float x0;
    public TextView y;
    public Boolean y0;
    public TextView z;
    public final int a = Color.rgb(21, 17, 32);
    public final int b = Color.rgb(44, 36, 58);
    public final int c = Color.rgb(255, 187, 133);
    public final int d = Color.rgb(253, 245, 243);
    public final int e = Color.rgb(202, 185, 208);
    public final o6 f = new o6(new l1(this, 28));
    public final Handler g = new Handler(Looper.getMainLooper());
    public final ExecutorService h = Executors.newSingleThreadExecutor();
    public String k = "Home";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f5o = new ArrayList();
    public final LinkedHashMap p = new LinkedHashMap();
    public final LinkedHashMap q = new LinkedHashMap();
    public final LinkedHashMap r = new LinkedHashMap();
    public final LinkedHashMap s = new LinkedHashMap();
    public final LinkedHashMap t = new LinkedHashMap();
    public boolean v = true;
    public int D = -1;
    public String S = "IND";
    public String V = "";
    public String W = "";
    public final List j0 = m.t(new j4("BD", "Bangladesh"), new j4("IND", "India"), new j4("ID", "Indonesia"), new j4("SG", "Singapore"), new j4("TH", "Thailand"), new j4("MY", "Malaysia"), new j4("VN", "Vietnam"), new j4("PH", "Philippines"), new j4("PK", "Pakistan"), new j4("ME", "Middle East"), new j4("BR", "Brazil"), new j4("US", "United States"), new j4("NA", "North America"), new j4("SAC", "South America"), new j4("TW", "Taiwan"), new j4("RU", "Russia"), new j4("CIS", "CIS"), new j4("EU", "Europe"));
    public final b l0 = new b();
    public String m0 = "Home";
    public final HashSet o0 = new HashSet();
    public final HashSet q0 = new HashSet();

    public MainActivity() {
        p6 p6Var = new p6("NextDNS", "c7c1e5.dns.nextdns.io", Boolean.TRUE);
        Boolean bool = Boolean.FALSE;
        this.r0 = m.t(p6Var, new p6("Cloudflare", "one.one.one.one", bool), new p6("AdGuard DNS", "dns.adguard-dns.com", bool), new p6("Google DNS", "dns.google", bool), new p6("Quad9", "dns.quad9.net", bool));
        this.u0 = "0.8.0";
        this.v0 = new j(this, 2);
    }

    public static void A(Dialog dialog) {
        if (dialog == null) {
            return;
        }
        try {
            if (dialog.isShowing()) {
                dialog.dismiss();
            }
        } catch (Throwable unused) {
        }
    }

    public static void A0(MainActivity mainActivity) {
        mainActivity.getClass();
        if (z0) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            synchronized (mainActivity.l0) {
                while (!mainActivity.l0.isEmpty()) {
                    try {
                        b bVar = mainActivity.l0;
                        if (!bVar.isEmpty()) {
                            if (jCurrentTimeMillis - ((Number) bVar.b[bVar.a]).longValue() < 60000) {
                                break;
                            } else {
                                mainActivity.l0.removeFirst();
                            }
                        } else {
                            throw new NoSuchElementException("ArrayDeque is empty.");
                        }
                    } catch (Throwable th) {
                        throw th;
                    }
                }
                mainActivity.l0.addLast(Long.valueOf(jCurrentTimeMillis));
            }
            new Thread(new w2(mainActivity, null, 2)).start();
        }
    }

    public static final void C0(LinearLayout linearLayout, MainActivity mainActivity) {
        View view = new View(mainActivity);
        view.setBackgroundColor(919977983);
        linearLayout.addView(view, new LinearLayout.LayoutParams(-1, mainActivity.B(1)));
    }

    public static final j4 D0(MainActivity mainActivity, LinearLayout linearLayout, String str, int i, int i2, String str2) {
        TextView textViewY;
        LinearLayout linearLayoutW = mainActivity.w();
        linearLayoutW.setBackground(mainActivity.N0(i, 14));
        linearLayoutW.setElevation(mainActivity.B(3));
        linearLayoutW.setPadding(mainActivity.B(12), mainActivity.B(10), mainActivity.B(12), mainActivity.B(10));
        int i3 = mainActivity.e;
        TextView textViewY2 = mainActivity.Y(str, 11, i3, true);
        textViewY2.setMaxLines(1);
        TextUtils.TruncateAt truncateAt = TextUtils.TruncateAt.END;
        textViewY2.setEllipsize(truncateAt);
        linearLayoutW.addView(textViewY2);
        TextView textViewY3 = mainActivity.Y("0", i2, i, true);
        textViewY3.setMaxLines(1);
        linearLayoutW.addView(textViewY3);
        if (str2 != null) {
            textViewY = mainActivity.Y(str2, 10, i3, true);
            textViewY.setMaxLines(1);
            textViewY.setEllipsize(truncateAt);
            textViewY.setPadding(0, mainActivity.B(2), 0, 0);
            linearLayoutW.addView(textViewY);
        } else {
            textViewY = null;
        }
        linearLayout.addView(linearLayoutW, new LinearLayout.LayoutParams(0, -1, 1.0f));
        return new j4(textViewY3, textViewY);
    }

    public static String E(int i) {
        if (i < 0) {
            i = 0;
        }
        return String.format("%02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i / 60), Integer.valueOf(i % 60)}, 2));
    }

    public static /* synthetic */ j4 E0(MainActivity mainActivity, LinearLayout linearLayout, String str, int i) {
        return D0(mainActivity, linearLayout, str, i, 20, null);
    }

    public static final LinearLayout F0(MainActivity mainActivity, String str, String str2, Function0 function0) {
        LinearLayout linearLayoutB = m0.b(mainActivity, 0, 17);
        linearLayoutB.setBackground(mainActivity.M(Color.argb(115, 56, 217, 255), 12));
        linearLayoutB.setElevation(mainActivity.B(3));
        linearLayoutB.setPadding(mainActivity.B(10), mainActivity.B(10), mainActivity.B(10), mainActivity.B(10));
        linearLayoutB.setClickable(true);
        linearLayoutB.setFocusable(true);
        linearLayoutB.setOnClickListener(new h1(function0, 0));
        ImageView imageView = new ImageView(mainActivity);
        imageView.setImageResource(R.drawable.ic_telegram);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(mainActivity.B(18), mainActivity.B(18));
        layoutParams.setMarginEnd(mainActivity.B(8));
        linearLayoutB.addView(imageView, layoutParams);
        LinearLayout linearLayoutW = mainActivity.w();
        linearLayoutW.addView(mainActivity.Y(str, 14, mainActivity.d, true));
        linearLayoutW.addView(mainActivity.Y(str2, 11, mainActivity.c, false));
        linearLayoutB.addView(linearLayoutW);
        return linearLayoutB;
    }

    public static final void G0(MainActivity mainActivity, LinearLayout linearLayout, String str, TextView textView, String str2, int i, Function0 function0) {
        LinearLayout linearLayoutB = m0.b(mainActivity, 0, 16);
        linearLayoutB.setMinimumHeight(mainActivity.B(56));
        linearLayoutB.setPadding(mainActivity.B(4), mainActivity.B(8), mainActivity.B(4), mainActivity.B(8));
        if (function0 != null) {
            linearLayoutB.setClickable(true);
            linearLayoutB.setFocusable(true);
            linearLayoutB.setOnClickListener(new h1(function0, 4));
        }
        if (function0 != null) {
            linearLayoutB.setOnTouchListener(new s0(1));
        }
        LinearLayout linearLayoutW = mainActivity.w();
        linearLayoutW.addView(mainActivity.Y(str, 16, mainActivity.d, true));
        linearLayoutW.addView(textView);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMarginEnd(mainActivity.B(8));
        linearLayoutB.addView(linearLayoutW, layoutParams);
        if (str2 != null) {
            TextView textViewY = mainActivity.Y(str2, 12, i, true);
            GradientDrawable gradientDrawableP = mainActivity.p(mainActivity.a, 8);
            gradientDrawableP.setStroke(mainActivity.B(1), -11451810);
            textViewY.setBackground(gradientDrawableP);
            textViewY.setPadding(mainActivity.B(10), mainActivity.B(4), mainActivity.B(10), mainActivity.B(4));
            linearLayoutB.addView(textViewY);
        } else if (function0 != null) {
            linearLayoutB.addView(mainActivity.z0(mainActivity.c, 587185029, 1728035717, 32));
        }
        linearLayout.addView(linearLayoutB);
    }

    public static final void H(EditText editText, LinearLayout linearLayout, final MainActivity mainActivity, final TextView textView, CheckBox checkBox, final SharedPreferences sharedPreferences, final p4 p4Var) {
        int i = 6;
        final String string = e6.F(editText.getText().toString()).toString();
        if (string.length() == 0) {
            GradientDrawable gradientDrawableP = mainActivity.p(mainActivity.a, 14);
            gradientDrawableP.setStroke(mainActivity.B(1), Color.rgb(255, 107, 134));
            linearLayout.setBackground(gradientDrawableP);
            linearLayout.animate().translationX(mainActivity.B(6)).setDuration(55L).withEndAction(new j0(linearLayout, mainActivity, i)).start();
            o.a aVar = o.a.a;
            String strF = o.a.f("gate_err_empty_msg", "Key not entered! Please enter your access key.");
            textView.setTextColor(Color.rgb(255, 110, 130));
            textView.setText(strF);
            editText.setError(o.a.f("gate_err_empty", "Enter key"));
            Toast.makeText(mainActivity, strF, 0).show();
            return;
        }
        GradientDrawable gradientDrawableP2 = mainActivity.p(mainActivity.a, 14);
        gradientDrawableP2.setStroke(mainActivity.B(1), -10135693);
        linearLayout.setBackground(gradientDrawableP2);
        Object systemService = mainActivity.getSystemService("input_method");
        a1.e("null cannot be cast to non-null type android.view.inputmethod.InputMethodManager", systemService);
        ((InputMethodManager) systemService).hideSoftInputFromWindow(editText.getWindowToken(), 0);
        final boolean zIsChecked = checkBox.isChecked();
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        if (!zIsChecked) {
            editorEdit.remove("Key");
        }
        editorEdit.putBoolean("Remember", zIsChecked);
        editorEdit.apply();
        Object obj = p4Var.a;
        if (obj == null) {
            a1.m("authBtn");
            throw null;
        }
        ((Button) obj).setEnabled(false);
        Object obj2 = p4Var.a;
        if (obj2 == null) {
            a1.m("authBtn");
            throw null;
        }
        ((Button) obj2).setAlpha(0.6f);
        textView.setTextColor(Color.rgb(56, 217, 255));
        o.a aVar2 = o.a.a;
        textView.setText(o.a.f("gate_authorizing", "AUTHORIZING..."));
        new Thread(new Runnable() { // from class: o.y1
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                boolean z = MainActivity.z0;
                SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                final MainActivity mainActivity2 = this.a;
                Context applicationContext = mainActivity2.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                final String str = string;
                w5 w5VarActivateLicense = secureRuntime.activateLicense(applicationContext, str);
                boolean z2 = w5VarActivateLicense instanceof s5;
                Handler handler = mainActivity2.g;
                final TextView textView2 = textView;
                if (z2) {
                    final SharedPreferences sharedPreferences2 = sharedPreferences;
                    final boolean z3 = zIsChecked;
                    handler.post(new Runnable() { // from class: o.y2
                        @Override // java.lang.Runnable
                        public final void run() {
                            SharedPreferences sharedPreferences3 = sharedPreferences2;
                            TextView textView3 = textView2;
                            MainActivity mainActivity3 = mainActivity2;
                            boolean z4 = z3;
                            String str2 = str;
                            boolean z5 = MainActivity.z0;
                            SharedPreferences.Editor editorEdit2 = sharedPreferences3.edit();
                            if (z4) {
                                editorEdit2.putString("Key", str2);
                                editorEdit2.putBoolean("Remember", true);
                            } else {
                                editorEdit2.remove("Key");
                                editorEdit2.putBoolean("Remember", false);
                            }
                            editorEdit2.apply();
                            MainActivity.C0 = false;
                            MainActivity.D0 = "";
                            textView3.setTextColor(Color.rgb(52, 227, 154));
                            MainActivity.z0 = true;
                            if (!mainActivity3.e0()) {
                                a aVar3 = a.a;
                                textView3.setText(a.f("gate_authorized", "AUTHORIZED · INSTALL MODULES..."));
                                mainActivity3.T();
                            } else {
                                a aVar4 = a.a;
                                textView3.setText(a.f("gate_authorized", "AUTHORIZED · STARTING ENGINE..."));
                                mainActivity3.n();
                                mainActivity3.B0();
                            }
                        }
                    });
                    return;
                }
                boolean z4 = w5VarActivateLicense instanceof t5;
                p4 p4Var2 = p4Var;
                if (z4) {
                    handler.post(new h0((t5) w5VarActivateLicense, p4Var2, textView2, mainActivity2, 1));
                    return;
                }
                if (w5VarActivateLicense instanceof v5) {
                    handler.post(new q1((v5) w5VarActivateLicense, p4Var2, mainActivity2, 1));
                } else {
                    if (!(w5VarActivateLicense instanceof u5)) {
                        throw new i4();
                    }
                    String upperCase = ((u5) w5VarActivateLicense).a.toUpperCase(Locale.ROOT);
                    a1.f("toUpperCase(...)", upperCase);
                    handler.post(new h0(p4Var2, textView2, "ERROR: ".concat(upperCase), mainActivity2));
                }
            }
        }).start();
    }

    public static final LinearLayout I(MainActivity mainActivity, String str, String str2, Function0 function0) {
        LinearLayout linearLayoutB = m0.b(mainActivity, 0, 17);
        linearLayoutB.setBackground(mainActivity.M(-9742715, 12));
        linearLayoutB.setPadding(mainActivity.B(10), mainActivity.B(9), mainActivity.B(10), mainActivity.B(9));
        linearLayoutB.setClickable(true);
        linearLayoutB.setFocusable(true);
        linearLayoutB.setOnClickListener(new h1(function0, 1));
        linearLayoutB.setOnTouchListener(new s0(1));
        ImageView imageView = new ImageView(mainActivity);
        imageView.setImageResource(R.drawable.ic_telegram);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(mainActivity.B(18), mainActivity.B(18));
        layoutParams.setMarginEnd(mainActivity.B(8));
        linearLayoutB.addView(imageView, layoutParams);
        LinearLayout linearLayoutW = mainActivity.w();
        TextView textViewY = mainActivity.Y(str, 13, Color.rgb(56, 217, 255), true);
        textViewY.setMaxLines(1);
        linearLayoutW.addView(textViewY);
        TextView textViewY2 = mainActivity.Y(str2, 10, mainActivity.e, false);
        textViewY2.setMaxLines(1);
        textViewY2.setTextDirection(3);
        linearLayoutW.addView(textViewY2);
        linearLayoutB.addView(linearLayoutW);
        return linearLayoutB;
    }

    public static JSONArray P() {
        n0 n0Var = n0.a;
        JSONArray jSONArrayOptJSONArray = n0.m.optJSONArray("guilds");
        return jSONArrayOptJSONArray == null ? new JSONArray() : jSONArrayOptJSONArray;
    }

    public static void P0(MainActivity mainActivity, String str, String str2, String str3, Function0 function0) {
        o.a aVar = o.a.a;
        String strF = o.a.f("btn_delete", "Delete");
        if (mainActivity.isFinishing() || mainActivity.isDestroyed()) {
            return;
        }
        int iRgb = Color.rgb(255, 107, 134);
        Color.rgb(205, 65, 88);
        LinearLayout linearLayoutW = mainActivity.w();
        linearLayoutW.setBackground(mainActivity.M(Color.rgb(185, 85, 85), 22));
        mainActivity.o0(linearLayoutW, 20);
        linearLayoutW.setElevation(mainActivity.B(10));
        TextView textViewY = mainActivity.Y(str, 11, iRgb, true);
        textViewY.setBackground(mainActivity.p(Color.argb(38, 255, 107, 134), 99));
        textViewY.setPadding(mainActivity.B(10), mainActivity.B(4), mainActivity.B(10), mainActivity.B(4));
        linearLayoutW.addView(textViewY, new LinearLayout.LayoutParams(-2, -2));
        mainActivity.F(linearLayoutW, 10);
        int i = mainActivity.d;
        linearLayoutW.addView(mainActivity.Y(str2, 20, i, true));
        mainActivity.F(linearLayoutW, 6);
        int i2 = mainActivity.e;
        TextView textViewY2 = mainActivity.Y(str3, 14, i2, false);
        textViewY2.setSingleLine(false);
        linearLayoutW.addView(textViewY2);
        mainActivity.F(linearLayoutW, 16);
        p4 p4Var = new p4();
        LinearLayout linearLayout = new LinearLayout(mainActivity);
        linearLayout.setOrientation(0);
        Button button = new Button(mainActivity);
        m0.c("btn_cancel", "Cancel", button, false, 14.0f);
        button.setTextColor(i2);
        GradientDrawable gradientDrawableP = mainActivity.p(mainActivity.a, 12);
        gradientDrawableP.setStroke(mainActivity.B(1), -11451810);
        button.setBackground(gradientDrawableP);
        button.setOnClickListener(new m1(p4Var, 6));
        Button button2 = new Button(mainActivity);
        button2.setText(strF);
        button2.setAllCaps(false);
        button2.setTextSize(14.0f);
        button2.setTextColor(i);
        button2.setTypeface(Typeface.DEFAULT_BOLD);
        button2.setBackground(mainActivity.O());
        button2.setOnClickListener(new k2(p4Var, function0));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, mainActivity.B(44), 1.0f);
        layoutParams.setMarginEnd(mainActivity.B(8));
        linearLayout.addView(button, layoutParams);
        linearLayout.addView(button2, new LinearLayout.LayoutParams(0, mainActivity.B(44), 1.0f));
        linearLayoutW.addView(linearLayout);
        p4Var.a = mainActivity.Y0(linearLayoutW, true);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0065  */
    /* JADX WARN: Code duplicated, block: B:26:0x0070  */
    public static final void U(LinkedHashMap linkedHashMap, JSONObject jSONObject) {
        JSONArray jSONArrayOptJSONArray;
        String str;
        String str2;
        String strF;
        int iRgb;
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("modules")) == null) {
            return;
        }
        int length = jSONArrayOptJSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("name");
                boolean zOptBoolean = jSONObjectOptJSONObject.optBoolean("installed", false);
                String strOptString2 = jSONObjectOptJSONObject.optString("version", "");
                TextView textView = (TextView) linkedHashMap.get(strOptString);
                if (textView != null) {
                    if (zOptBoolean) {
                        a1.d(strOptString2);
                        if (strOptString2.length() <= 0 || strOptString2.equals("installed")) {
                            o.a aVar = o.a.a;
                            str = "mod_installed";
                            str2 = "Installed";
                        } else {
                            strF = "v".concat(strOptString2);
                        }
                        textView.setText(strF);
                        if (zOptBoolean) {
                            iRgb = Color.rgb(52, 227, 154);
                        } else {
                            iRgb = Color.rgb(255, 110, 110);
                        }
                        textView.setTextColor(iRgb);
                    } else {
                        o.a aVar2 = o.a.a;
                        str = "mod_missing";
                        str2 = "Missing";
                    }
                    strF = o.a.f(str, str2);
                    textView.setText(strF);
                    if (zOptBoolean) {
                        iRgb = Color.rgb(52, 227, 154);
                    } else {
                        iRgb = Color.rgb(255, 110, 110);
                    }
                    textView.setTextColor(iRgb);
                }
            }
        }
    }

    public static final LinearLayout V(MainActivity mainActivity, boolean z, LinkedHashMap linkedHashMap, String str, String str2) {
        String strF;
        int i;
        int i2;
        int i3;
        String str3;
        String str4;
        LinearLayout linearLayoutB = m0.b(mainActivity, 1, 1);
        GradientDrawable gradientDrawableP = mainActivity.p(mainActivity.a, 10);
        gradientDrawableP.setStroke(mainActivity.B(1), -11451810);
        linearLayoutB.setBackground(gradientDrawableP);
        linearLayoutB.setPadding(mainActivity.B(6), mainActivity.B(8), mainActivity.B(6), mainActivity.B(8));
        TextView textViewY = mainActivity.Y(str2, 11, mainActivity.d, true);
        textViewY.setGravity(17);
        textViewY.setMaxLines(1);
        TextUtils.TruncateAt truncateAt = TextUtils.TruncateAt.END;
        textViewY.setEllipsize(truncateAt);
        linearLayoutB.addView(textViewY, new LinearLayout.LayoutParams(-1, -2));
        mainActivity.F(linearLayoutB, 4);
        if (z) {
            if (a1.b(str, "ram_engine")) {
                o.a aVar = o.a.a;
                str3 = "mod_ram_pill";
                str4 = "100% RAM";
            } else {
                o.a aVar2 = o.a.a;
                str3 = "mod_installed";
                str4 = "Installed";
            }
            strF = o.a.f(str3, str4);
        } else {
            o.a aVar3 = o.a.a;
            strF = o.a.f("mod_pending", "Pending");
        }
        if (z) {
            i = 154;
            i2 = 52;
            i3 = 227;
        } else {
            i = 90;
            i2 = 255;
            i3 = 180;
        }
        TextView textViewY2 = mainActivity.Y(strF, 10, Color.rgb(i2, i3, i), true);
        textViewY2.setGravity(17);
        textViewY2.setMaxLines(1);
        textViewY2.setEllipsize(truncateAt);
        linkedHashMap.put(str, textViewY2);
        linearLayoutB.addView(textViewY2, new LinearLayout.LayoutParams(-1, -2));
        return linearLayoutB;
    }

    public static final void W0(LinearLayout linearLayout, MainActivity mainActivity, String str, String str2, String str3, p4 p4Var, Function1 function1, String str4) {
        int i;
        linearLayout.removeAllViews();
        String lowerCase = e6.F(str4).toString().toLowerCase(Locale.ROOT);
        a1.f("toLowerCase(...)", lowerCase);
        List list = mainActivity.j0;
        ArrayList<j4> arrayList = new ArrayList();
        for (Object obj : list) {
            j4 j4Var = (j4) obj;
            String str5 = (String) j4Var.a;
            String str6 = (String) j4Var.b;
            if (lowerCase.length() != 0) {
                Locale locale = Locale.ROOT;
                String lowerCase2 = str5.toLowerCase(locale);
                a1.f("toLowerCase(...)", lowerCase2);
                if (!e6.w(lowerCase2, lowerCase)) {
                    String lowerCase3 = str6.toLowerCase(locale);
                    a1.f("toLowerCase(...)", lowerCase3);
                    if (e6.w(lowerCase3, lowerCase)) {
                    }
                }
            }
            arrayList.add(obj);
        }
        int i2 = 0;
        if (arrayList.isEmpty()) {
            o.a aVar = o.a.a;
            linearLayout.addView(mainActivity.Y(o.a.f("srv_no_match", "No matching server found."), 13, mainActivity.e, false));
            return;
        }
        for (j4 j4Var2 : arrayList) {
            String str7 = (String) j4Var2.a;
            String str8 = (String) j4Var2.b;
            String upperCase = e6.F(str).toString().toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase);
            boolean zB = a1.b(str7, upperCase);
            boolean zB2 = a1.b(str7, str2);
            int iJ0 = mainActivity.J0(str7);
            LinearLayout linearLayoutB = m0.b(mainActivity, i2, 16);
            int i3 = mainActivity.a;
            GradientDrawable gradientDrawableP = mainActivity.p(zB ? -12898995 : i3, 12);
            gradientDrawableP.setStroke(mainActivity.B(1), zB ? iJ0 : -11451810);
            linearLayoutB.setBackground(gradientDrawableP);
            linearLayoutB.setPadding(mainActivity.B(12), mainActivity.B(10), mainActivity.B(12), mainActivity.B(10));
            linearLayoutB.setOnClickListener(new f1(p4Var, function1, str7));
            LinearLayout linearLayoutW = mainActivity.w();
            linearLayoutW.addView(mainActivity.Y(str8, 15, zB ? iJ0 : mainActivity.d, true));
            if (zB2) {
                o.a aVar2 = o.a.a;
                i = 0;
                linearLayoutW.addView(mainActivity.Y(o.a.g("srv_auto_ip_row", str3), 11, Color.rgb(52, 227, 154), false));
            } else {
                i = 0;
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i, -2, 1.0f);
            layoutParams.setMarginEnd(mainActivity.B(8));
            linearLayoutB.addView(linearLayoutW, layoutParams);
            TextView textViewY = mainActivity.Y(str7, 11, i3, true);
            textViewY.setBackground(mainActivity.p(iJ0, 8));
            textViewY.setPadding(mainActivity.B(10), mainActivity.B(4), mainActivity.B(10), mainActivity.B(4));
            linearLayoutB.addView(textViewY);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.bottomMargin = mainActivity.B(7);
            linearLayout.addView(linearLayoutB, layoutParams2);
            i2 = 0;
        }
    }

    public static j4 X(String str) {
        if (str == null) {
            str = "";
        }
        String string = e6.F(str).toString();
        if (string.length() == 0) {
            return new j4(Boolean.FALSE, "");
        }
        JSONArray jSONArrayP = P();
        int length = jSONArrayP.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayP.optJSONObject(i);
            if (jSONObjectOptJSONObject != null && a1.b(jSONObjectOptJSONObject.optString("guild_id"), string)) {
                if (jSONObjectOptJSONObject.optBoolean("invalid", false)) {
                    Boolean bool = Boolean.TRUE;
                    o.a aVar = o.a.a;
                    return new j4(bool, o.a.f("guild_invalid_play_lock", "Invalid Guild ID"));
                }
                if (!jSONObjectOptJSONObject.optBoolean("rejoin_pending", false)) {
                    return new j4(Boolean.FALSE, "");
                }
                Boolean bool2 = Boolean.TRUE;
                o.a aVar2 = o.a.a;
                return new j4(bool2, o.a.f("guild_rejoin_play_lock", "Re-join Guild First"));
            }
        }
        return new j4(Boolean.FALSE, "");
    }

    public static final void X0(m4 m4Var, m4 m4Var2, MainActivity mainActivity) {
        if (!m4Var.a || !m4Var2.a || mainActivity.isFinishing() || mainActivity.isDestroyed()) {
            return;
        }
        mainActivity.L().animate().alpha(0.0f).setDuration(250L).withEndAction(new r1(mainActivity, 12)).start();
    }

    public static /* synthetic */ TextView Z(MainActivity mainActivity, String str, int i, int i2) {
        return mainActivity.Y(str, i, i2, false);
    }

    public static /* synthetic */ Button b(MainActivity mainActivity, LinearLayout linearLayout, String str, Function0 function0) {
        return mainActivity.a(linearLayout, str, false, function0);
    }

    public static JSONObject c() {
        n0 n0Var = n0.a;
        String strOptString = n0.m.optString("active_guild_id", "");
        JSONArray jSONArrayP = P();
        int length = jSONArrayP.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObject = jSONArrayP.getJSONObject(i);
            if (a1.b(jSONObject.optString("guild_id"), strOptString)) {
                return jSONObject;
            }
        }
        if (jSONArrayP.length() > 0) {
            return jSONArrayP.getJSONObject(0);
        }
        return null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0024, code lost:
    
        if (r3.equals("SEARCHING") != false) goto L32;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x002d, code lost:
    
        if (r3.equals("CONNECTING") == false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x005f, code lost:
    
        if (r3.equals("IN_TEAM") == false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0068, code lost:
    
        if (r3.equals("ONLINE") == false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0078, code lost:
    
        return android.graphics.Color.rgb(45, 165, 110);
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:?, code lost:
    
        return android.graphics.Color.rgb(210, 145, 50);
     */
    /* JADX WARN: Code restructure failed: missing block: B:6:0x0012, code lost:
    
        if (r3.equals("STARTING") == false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x001b, code lost:
    
        if (r3.equals("IN_MATCH") == false) goto L31;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static int c1(java.lang.String r3) {
        /*
            int r0 = r3.hashCode()
            r1 = 50
            r2 = 145(0x91, float:2.03E-43)
            switch(r0) {
                case -1958892973: goto L62;
                case -1608328905: goto L59;
                case -1166336595: goto L47;
                case -524929698: goto L37;
                case -290559304: goto L27;
                case 269844762: goto L1e;
                case 1674845707: goto L15;
                case 2099433536: goto Lc;
                default: goto Lb;
            }
        Lb:
            goto L6a
        Lc:
            java.lang.String r0 = "STARTING"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L30
            goto L6a
        L15:
            java.lang.String r0 = "IN_MATCH"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L6e
            goto L6a
        L1e:
            java.lang.String r0 = "SEARCHING"
            boolean r3 = r3.equals(r0)
            if (r3 == 0) goto L6a
            goto L6e
        L27:
            java.lang.String r0 = "CONNECTING"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L30
            goto L6a
        L30:
            r3 = 210(0xd2, float:2.94E-43)
            int r3 = android.graphics.Color.rgb(r3, r2, r1)
            goto L78
        L37:
            java.lang.String r0 = "INCOMPLETE"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L40
            goto L6a
        L40:
            r3 = 225(0xe1, float:3.15E-43)
            int r3 = android.graphics.Color.rgb(r3, r2, r1)
            goto L78
        L47:
            java.lang.String r0 = "STOPPED"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L50
            goto L6a
        L50:
            r3 = 185(0xb9, float:2.59E-43)
            r0 = 85
            int r3 = android.graphics.Color.rgb(r3, r0, r0)
            goto L78
        L59:
            java.lang.String r0 = "IN_TEAM"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L6e
            goto L6a
        L62:
            java.lang.String r0 = "ONLINE"
            boolean r3 = r3.equals(r0)
            if (r3 != 0) goto L6e
        L6a:
            r3 = -11451810(0xffffffffff51425e, float:-2.7815325E38)
            goto L78
        L6e:
            r3 = 110(0x6e, float:1.54E-43)
            r0 = 45
            r1 = 165(0xa5, float:2.31E-43)
            int r3 = android.graphics.Color.rgb(r0, r1, r3)
        L78:
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: studio.guild.preview.MainActivity.c1(java.lang.String):int");
    }

    public static JSONArray d() {
        n0 n0Var = n0.a;
        JSONArray jSONArrayOptJSONArray = n0.m.optJSONArray("teams");
        return jSONArrayOptJSONArray == null ? new JSONArray() : jSONArrayOptJSONArray;
    }

    /* JADX WARN: Code duplicated, block: B:218:0x02e8 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:246:0x0340 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:250:0x034c A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:254:0x0358 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:258:0x0364 A[ORIG_RETURN, RETURN] */
    public static String d0(String str) {
        String str2;
        String upperCase = e6.F(str).toString().toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        switch (upperCase.hashCode()) {
            case 2084:
                if (upperCase.equals("AE")) {
                    return "ME";
                }
                return "IND";
            case 2092:
                if (upperCase.equals("AM")) {
                    return "CIS";
                }
                return "IND";
            case 2097:
                if (upperCase.equals("AR")) {
                    return "SAC";
                }
                return "IND";
            case 2099:
                if (upperCase.equals("AT")) {
                    return "EU";
                }
                return "IND";
            case 2105:
                if (upperCase.equals("AZ")) {
                    return "CIS";
                }
                return "IND";
            case 2114:
                str2 = "BD";
                if (!upperCase.equals("BD")) {
                    return "IND";
                }
                return str2;
            case 2115:
                if (upperCase.equals("BE")) {
                    return "EU";
                }
                return "IND";
            case 2117:
                if (upperCase.equals("BG")) {
                    return "EU";
                }
                return "IND";
            case 2118:
                if (upperCase.equals("BH")) {
                    return "ME";
                }
                return "IND";
            case 2125:
                if (upperCase.equals("BO")) {
                    return "SAC";
                }
                return "IND";
            case 2128:
                str2 = "BR";
                if (!upperCase.equals("BR")) {
                    return "IND";
                }
                return str2;
            case 2135:
                if (upperCase.equals("BY")) {
                    return "CIS";
                }
                return "IND";
            case 2142:
                if (upperCase.equals("CA")) {
                    return "NA";
                }
                return "IND";
            case 2149:
                if (upperCase.equals("CH")) {
                    return "EU";
                }
                return "IND";
            case 2153:
                if (upperCase.equals("CL")) {
                    return "SAC";
                }
                return "IND";
            case 2156:
                if (upperCase.equals("CO")) {
                    return "SAC";
                }
                return "IND";
            case 2167:
                if (upperCase.equals("CZ")) {
                    return "EU";
                }
                return "IND";
            case 2177:
                if (upperCase.equals("DE")) {
                    return "EU";
                }
                return "IND";
            case 2183:
                if (upperCase.equals("DK")) {
                    return "EU";
                }
                return "IND";
            case 2198:
                if (upperCase.equals("DZ")) {
                    return "ME";
                }
                return "IND";
            case 2206:
                if (upperCase.equals("EC")) {
                    return "SAC";
                }
                return "IND";
            case 2208:
                if (upperCase.equals("EE")) {
                    return "EU";
                }
                return "IND";
            case 2210:
                if (upperCase.equals("EG")) {
                    return "ME";
                }
                return "IND";
            case 2222:
                if (upperCase.equals("ES")) {
                    return "EU";
                }
                return "IND";
            case 2243:
                if (upperCase.equals("FI")) {
                    return "EU";
                }
                return "IND";
            case 2252:
                if (upperCase.equals("FR")) {
                    return "EU";
                }
                return "IND";
            case 2267:
                if (upperCase.equals("GB")) {
                    return "EU";
                }
                return "IND";
            case 2270:
                if (upperCase.equals("GE")) {
                    return "CIS";
                }
                return "IND";
            case 2283:
                if (upperCase.equals("GR")) {
                    return "EU";
                }
                return "IND";
            case 2307:
                if (!upperCase.equals("HK")) {
                    return "IND";
                }
                return "TW";
            case 2314:
                if (upperCase.equals("HR")) {
                    return "EU";
                }
                return "IND";
            case 2317:
                if (upperCase.equals("HU")) {
                    return "EU";
                }
                return "IND";
            case 2331:
                str2 = "ID";
                if (!upperCase.equals("ID")) {
                    return "IND";
                }
                return str2;
            case 2332:
                if (upperCase.equals("IE")) {
                    return "EU";
                }
                return "IND";
            case 2341:
                upperCase.equals("IN");
                return "IND";
            case 2344:
                if (upperCase.equals("IQ")) {
                    return "ME";
                }
                return "IND";
            case 2347:
                if (upperCase.equals("IT")) {
                    return "EU";
                }
                return "IND";
            case 2373:
                if (upperCase.equals("JO")) {
                    return "ME";
                }
                return "IND";
            case 2396:
                if (upperCase.equals("KG")) {
                    return "CIS";
                }
                return "IND";
            case 2412:
                if (upperCase.equals("KW")) {
                    return "ME";
                }
                return "IND";
            case 2415:
                if (upperCase.equals("KZ")) {
                    return "CIS";
                }
                return "IND";
            case 2422:
                if (upperCase.equals("LB")) {
                    return "ME";
                }
                return "IND";
            case 2440:
                if (upperCase.equals("LT")) {
                    return "EU";
                }
                return "IND";
            case 2442:
                if (upperCase.equals("LV")) {
                    return "EU";
                }
                return "IND";
            case 2445:
                if (upperCase.equals("LY")) {
                    return "ME";
                }
                return "IND";
            case 2452:
                if (upperCase.equals("MA")) {
                    return "ME";
                }
                return "IND";
            case 2455:
                if (upperCase.equals("MD")) {
                    return "CIS";
                }
                return "IND";
            case 2466:
                if (!upperCase.equals("MO")) {
                    return "IND";
                }
                return "TW";
            case 2475:
                if (upperCase.equals("MX")) {
                    return "NA";
                }
                return "IND";
            case 2476:
                str2 = "MY";
                if (!upperCase.equals("MY")) {
                    return "IND";
                }
                return str2;
            case 2494:
                if (upperCase.equals("NL")) {
                    return "EU";
                }
                return "IND";
            case 2497:
                if (upperCase.equals("NO")) {
                    return "EU";
                }
                return "IND";
            case 2526:
                if (upperCase.equals("OM")) {
                    return "ME";
                }
                return "IND";
            case 2549:
                if (upperCase.equals("PE")) {
                    return "SAC";
                }
                return "IND";
            case 2552:
                str2 = "PH";
                if (!upperCase.equals("PH")) {
                    return "IND";
                }
                return str2;
            case 2555:
                str2 = "PK";
                if (!upperCase.equals("PK")) {
                    return "IND";
                }
                return str2;
            case 2556:
                if (upperCase.equals("PL")) {
                    return "EU";
                }
                return "IND";
            case 2563:
                if (upperCase.equals("PS")) {
                    return "ME";
                }
                return "IND";
            case 2564:
                if (upperCase.equals("PT")) {
                    return "EU";
                }
                return "IND";
            case 2569:
                if (upperCase.equals("PY")) {
                    return "SAC";
                }
                return "IND";
            case 2576:
                if (upperCase.equals("QA")) {
                    return "ME";
                }
                return "IND";
            case 2621:
                if (upperCase.equals("RO")) {
                    return "EU";
                }
                return "IND";
            case 2625:
                if (upperCase.equals("RS")) {
                    return "EU";
                }
                return "IND";
            case 2627:
                str2 = "RU";
                if (!upperCase.equals("RU")) {
                    return "IND";
                }
                return str2;
            case 2638:
                if (upperCase.equals("SA")) {
                    return "ME";
                }
                return "IND";
            case 2642:
                if (upperCase.equals("SE")) {
                    return "EU";
                }
                return "IND";
            case 2644:
                str2 = "SG";
                if (!upperCase.equals("SG")) {
                    return "IND";
                }
                return str2;
            case 2646:
                if (upperCase.equals("SI")) {
                    return "EU";
                }
                return "IND";
            case 2648:
                if (upperCase.equals("SK")) {
                    return "EU";
                }
                return "IND";
            case 2662:
                if (upperCase.equals("SY")) {
                    return "ME";
                }
                return "IND";
            case 2676:
                str2 = "TH";
                if (!upperCase.equals("TH")) {
                    return "IND";
                }
                return str2;
            case 2678:
                if (upperCase.equals("TJ")) {
                    return "CIS";
                }
                return "IND";
            case 2681:
                if (upperCase.equals("TM")) {
                    return "CIS";
                }
                return "IND";
            case 2682:
                if (upperCase.equals("TN")) {
                    return "ME";
                }
                return "IND";
            case 2686:
                if (upperCase.equals("TR")) {
                    return "EU";
                }
                return "IND";
            case 2691:
                if (!upperCase.equals("TW")) {
                    return "IND";
                }
                return "TW";
            case 2700:
                if (upperCase.equals("UA")) {
                    return "CIS";
                }
                return "IND";
            case 2718:
                str2 = "US";
                if (!upperCase.equals("US")) {
                    return "IND";
                }
                return str2;
            case 2724:
                if (upperCase.equals("UY")) {
                    return "SAC";
                }
                return "IND";
            case 2725:
                if (upperCase.equals("UZ")) {
                    return "CIS";
                }
                return "IND";
            case 2735:
                if (upperCase.equals("VE")) {
                    return "SAC";
                }
                return "IND";
            case 2744:
                str2 = "VN";
                if (!upperCase.equals("VN")) {
                    return "IND";
                }
                return str2;
            case 2828:
                if (upperCase.equals("YE")) {
                    return "ME";
                }
                return "IND";
            default:
                return "IND";
        }
    }

    public static void f(LinearLayout linearLayout) {
        linearLayout.setAlpha(0.0f);
        linearLayout.setScaleX(0.92f);
        linearLayout.setScaleY(0.92f);
        linearLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(220L).setInterpolator(new OvershootInterpolator(1.08f)).start();
    }

    public static void g(SpannableStringBuilder spannableStringBuilder, String str, int i, boolean z) {
        int length = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) str);
        spannableStringBuilder.setSpan(new ForegroundColorSpan(i), length, spannableStringBuilder.length(), 33);
        if (z) {
            spannableStringBuilder.setSpan(new StyleSpan(1), length, spannableStringBuilder.length(), 33);
        }
    }

    public static final void h0(ArrayList arrayList, MainActivity mainActivity, LinearLayout linearLayout, d4 d4Var, p4 p4Var, String str, TextView textView, String str2, TextView textView2, boolean z, p4 p4Var2, LinkedHashSet linkedHashSet) {
        int size = (arrayList.size() / 4) + 1;
        mainActivity.F(linearLayout, 12);
        o.a aVar = o.a.a;
        mainActivity.a0(linearLayout, o.a.g("imp_team_n", Integer.valueOf(size)), 20, mainActivity.d, true);
        int i = 0;
        while (i < 4) {
            LinearLayout linearLayoutW = mainActivity.w();
            mainActivity.o0(linearLayoutW, 14);
            linearLayoutW.setBackground(mainActivity.p(mainActivity.b, 18));
            linearLayout.addView(linearLayoutW);
            mainActivity.F(linearLayout, 10);
            o.a aVar2 = o.a.a;
            int i2 = i + 1;
            mainActivity.a0(linearLayoutW, o.a.g("imp_guest_n", Integer.valueOf(i2)), 16, mainActivity.c, true);
            EditText editTextF0 = mainActivity.f0(linearLayoutW, o.a.f("imp_uid_hint", "Guest UID (numbers only)"));
            EditText editTextD = mainActivity.D(linearLayoutW, o.a.f("imp_pwd_hint", "Password"), 129);
            editTextD.setImportantForAutofill(2);
            arrayList.add(new j4(editTextF0, editTextD));
            editTextF0.addTextChangedListener(d4Var);
            editTextD.addTextChangedListener(d4Var);
            i = i2;
        }
        j0(arrayList, p4Var, str, textView, str2, textView2, mainActivity, z, p4Var2, linkedHashSet);
    }

    public static void i(View view) {
        o.a aVar = o.a.a;
        view.setLayoutDirection(o.a.b(o.a.c).e ? 1 : 0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final p6 i0(EditText editText, LinkedHashSet linkedHashSet) {
        List listSingletonList;
        ArrayList arrayList;
        String string = editText.getText().toString();
        a1.g("<this>", string);
        s sVar = new s(e6.A(string, new String[]{"\r\n", "\n", "\r"}, false, 0));
        boolean zHasNext = sVar.hasNext();
        v vVar = v.a;
        if (zHasNext) {
            z0 z0Var = (z0) sVar.next();
            a1.g("it", z0Var);
            String string2 = string.subSequence(z0Var.a, z0Var.b + 1).toString();
            if (sVar.hasNext()) {
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(string2);
                while (sVar.hasNext()) {
                    z0 z0Var2 = (z0) sVar.next();
                    a1.g("it", z0Var2);
                    arrayList2.add(string.subSequence(z0Var2.a, z0Var2.b + 1).toString());
                }
                listSingletonList = arrayList2;
            } else {
                listSingletonList = Collections.singletonList(string2);
                a1.f("singletonList(...)", listSingletonList);
            }
        } else {
            listSingletonList = vVar;
        }
        ArrayList arrayList3 = new ArrayList(n.u(listSingletonList));
        int i = 0;
        for (Object obj : listSingletonList) {
            int i2 = i + 1;
            if (i < 0) {
                throw new ArithmeticException("Index overflow has happened.");
            }
            arrayList3.add(new j4(Integer.valueOf(i2), e6.F((String) obj).toString()));
            i = i2;
        }
        ArrayList<j4> arrayList4 = new ArrayList();
        for (Object obj2 : arrayList3) {
            if (((CharSequence) ((j4) obj2).b).length() > 0) {
                arrayList4.add(obj2);
            }
        }
        if (arrayList4.isEmpty()) {
            return new p6(vVar, null, null);
        }
        ArrayList arrayList5 = new ArrayList();
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        for (j4 j4Var : arrayList4) {
            int iIntValue = ((Number) j4Var.a).intValue();
            String str = (String) j4Var.b;
            String[] strArr = {":"};
            a1.g("<this>", str);
            String str2 = strArr[0];
            if (str2.length() == 0) {
                d6 d6Var = new d6(e6.A(str, strArr, false, 2));
                arrayList = new ArrayList(n.u(d6Var));
                Iterator it = d6Var.iterator();
                while (true) {
                    s sVar2 = (s) it;
                    if (!sVar2.hasNext()) {
                        break;
                    }
                    z0 z0Var3 = (z0) sVar2.next();
                    a1.g("range", z0Var3);
                    arrayList.add(str.subSequence(z0Var3.a, z0Var3.b + 1).toString());
                }
            } else {
                int iX = e6.x(str, str2, 0, false);
                if (iX != -1) {
                    ArrayList arrayList6 = new ArrayList(2);
                    int length = 0;
                    do {
                        arrayList6.add(str.subSequence(length, iX).toString());
                        length = str2.length() + iX;
                        if (arrayList6.size() == 1) {
                            break;
                        }
                        iX = e6.x(str, str2, length, false);
                    } while (iX != -1);
                    arrayList6.add(str.subSequence(length, str.length()).toString());
                    arrayList = arrayList6;
                } else {
                    List listSingletonList2 = Collections.singletonList(str.toString());
                    a1.f("singletonList(...)", listSingletonList2);
                    arrayList = listSingletonList2;
                }
            }
            if (arrayList.size() != 2) {
                o.a aVar = o.a.a;
                return new p6(arrayList5, o.a.g("imp_err_colon", Integer.valueOf(iIntValue)), null);
            }
            String string3 = e6.F((String) arrayList.get(0)).toString();
            String string4 = e6.F((String) arrayList.get(1)).toString();
            Pattern patternCompile = Pattern.compile("[0-9]+");
            a1.f("compile(...)", patternCompile);
            a1.g("input", string3);
            if (!patternCompile.matcher(string3).matches()) {
                o.a aVar2 = o.a.a;
                return new p6(arrayList5, o.a.g("imp_err_digits", Integer.valueOf(iIntValue), string3), null);
            }
            if (string4.length() == 0 || e6.w(string4, " ")) {
                o.a aVar3 = o.a.a;
                return new p6(arrayList5, o.a.g("imp_err_pwd", Integer.valueOf(iIntValue), string3), null);
            }
            if (!linkedHashSet2.add(string3)) {
                o.a aVar4 = o.a.a;
                return new p6(arrayList5, o.a.g("imp_err_dup", Integer.valueOf(iIntValue), string3), null);
            }
            if (linkedHashSet.contains(string3)) {
                o.a aVar5 = o.a.a;
                return new p6(arrayList5, o.a.g("imp_err_exists", Integer.valueOf(iIntValue), string3), null);
            }
            arrayList5.add(new j4(string3, string4));
        }
        return new p6(arrayList5, null, null);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0065  */
    /* JADX WARN: Code duplicated, block: B:36:0x0088  */
    /* JADX WARN: Code duplicated, block: B:38:0x008e  */
    /* JADX WARN: Code duplicated, block: B:58:0x0086 A[SYNTHETIC] */
    public static int i1(JSONObject jSONObject) {
        int i;
        int i2;
        int i3;
        Integer numValueOf;
        int iDigit;
        int i4;
        int iOptInt = jSONObject.optInt("display_num", -1);
        if (iOptInt > 0) {
            return iOptInt;
        }
        String strOptString = jSONObject.optString("name", "");
        a1.f("optString(...)", strOptString);
        String string = e6.F(e6.C(e6.F(strOptString).toString(), "Team")).toString();
        a1.g("<this>", string);
        int length = string.length();
        Integer num = null;
        if (length != 0) {
            char cCharAt = string.charAt(0);
            int i5 = -2147483647;
            if (cCharAt >= '0') {
                i = 0;
            } else if (length != 1) {
                if (cCharAt == '+') {
                    i = 1;
                    i2 = 0;
                    i3 = 0;
                    int i6 = -59652323;
                    while (true) {
                        if (i < length) {
                            if (i2 != 0) {
                                numValueOf = Integer.valueOf(i3);
                            } else {
                                numValueOf = Integer.valueOf(-i3);
                            }
                            num = numValueOf;
                            break;
                        }
                        iDigit = Character.digit((int) string.charAt(i), 10);
                        if (iDigit >= 0 || ((i3 < i6 && (i6 != -59652323 || i3 < (i6 = i5 / 10))) || (i4 = i3 * 10) < i5 + iDigit)) {
                            break;
                        }
                        i3 = i4 - iDigit;
                        i++;
                    }
                } else if (cCharAt == '-') {
                    i5 = Integer.MIN_VALUE;
                    i = 1;
                }
            }
            i2 = i;
            i3 = 0;
            int i7 = -59652323;
            while (true) {
                if (i < length) {
                    if (i2 != 0) {
                        numValueOf = Integer.valueOf(i3);
                    } else {
                        numValueOf = Integer.valueOf(-i3);
                    }
                    num = numValueOf;
                    break;
                }
                iDigit = Character.digit((int) string.charAt(i), 10);
                if (iDigit >= 0) {
                    break;
                }
                i3 = i4 - iDigit;
                i++;
            }
        }
        if (num != null && num.intValue() > 0) {
            return num.intValue();
        }
        String strOptString2 = jSONObject.optString("guild_id", "");
        JSONArray jSONArrayD = d();
        int iOptInt2 = jSONObject.optInt("id", -1);
        int length2 = jSONArrayD.length();
        int i8 = 0;
        for (int i9 = 0; i9 < length2; i9++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayD.optJSONObject(i9);
            if (jSONObjectOptJSONObject != null && a1.b(jSONObjectOptJSONObject.optString("guild_id"), strOptString2)) {
                i8++;
                if (jSONObjectOptJSONObject.optInt("id", -1) == iOptInt2) {
                    return i8;
                }
            }
        }
        return jSONObject.optInt("id", 1);
    }

    public static void j(MainActivity mainActivity, View view, int i) {
        mainActivity.getClass();
        w3 w3Var = new w3(mainActivity.B(i), 2.4f * mainActivity.getResources().getDisplayMetrics().density);
        view.setBackground(w3Var);
        view.setElevation(mainActivity.B(6));
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 360.0f);
        valueAnimatorOfFloat.setDuration(3200L);
        valueAnimatorOfFloat.setRepeatCount(-1);
        valueAnimatorOfFloat.setInterpolator(new LinearInterpolator());
        valueAnimatorOfFloat.addUpdateListener(new i1(1, w3Var));
        view.addOnAttachStateChangeListener(new x3(valueAnimatorOfFloat));
        if (view.isAttachedToWindow()) {
            valueAnimatorOfFloat.start();
        }
    }

    public static final boolean j0(List list, p4 p4Var, String str, TextView textView, String str2, TextView textView2, MainActivity mainActivity, boolean z, p4 p4Var2, Set set) {
        int i;
        boolean z2;
        ArrayList arrayList = new ArrayList(n.u(list));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(e6.F(((EditText) ((j4) it.next()).a).getText().toString()).toString());
        }
        if (list.isEmpty()) {
            i = 0;
        } else {
            Iterator it2 = list.iterator();
            i = 0;
            while (it2.hasNext()) {
                j4 j4Var = (j4) it2.next();
                String string = e6.F(((EditText) j4Var.a).getText().toString()).toString();
                Pattern patternCompile = Pattern.compile("[0-9]+");
                a1.f("compile(...)", patternCompile);
                a1.g("input", string);
                if (patternCompile.matcher(string).matches() && !e6.z(((EditText) j4Var.b).getText().toString()) && (i = i + 1) < 0) {
                    throw new ArithmeticException("Count overflow has happened.");
                }
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((String) obj).length() > 0) {
                arrayList2.add(obj);
            }
        }
        if (l.x(new LinkedHashSet(arrayList2)).size() != arrayList2.size()) {
            z2 = true;
        } else {
            if (!arrayList2.isEmpty()) {
                Iterator it3 = arrayList2.iterator();
                while (true) {
                    if (it3.hasNext()) {
                        if (set.contains((String) it3.next())) {
                            z2 = true;
                        }
                    }
                }
            }
            z2 = false;
        }
        boolean zB = a1.b(p4Var.a, str);
        textView.setVisibility(zB ? 8 : 0);
        if (!zB) {
            o.a aVar = o.a.a;
            textView.setText(o.a.g("imp_srv_mismatch_msg", str2, str));
            textView2.setText(o.a.g("imp_srv_must_match", str2, str));
        } else if (z2) {
            o.a aVar2 = o.a.a;
            textView2.setText(o.a.f("imp_dup_uid", "A UID is repeated or already belongs to a team."));
        } else {
            o.a aVar3 = o.a.a;
            textView2.setText(o.a.g("imp_filled_status", Integer.valueOf(i), Integer.valueOf(list.size()), p4Var.a));
        }
        int iX = mainActivity.x();
        boolean z3 = i == list.size() && !z2 && zB && !z && iX == 0;
        Object obj2 = p4Var2.a;
        if (obj2 == null) {
            a1.m("verifyCreateBtn");
            throw null;
        }
        ((Button) obj2).setEnabled(z3);
        Object obj3 = p4Var2.a;
        if (obj3 == null) {
            a1.m("verifyCreateBtn");
            throw null;
        }
        ((Button) obj3).setAlpha(z3 ? 1.0f : 0.4f);
        if (z) {
            o.a aVar4 = o.a.a;
            textView2.setText(o.a.f("guild_invalid_locked_btn", "Invalid Guild ID — Fix Required"));
        } else if (iX > 0) {
            textView2.setText("Wait " + E(iX) + " before creating another new team");
        }
        return z3;
    }

    public static int j1(int i) {
        if (i <= 0) {
            return i;
        }
        JSONArray jSONArrayD = d();
        int length = jSONArrayD.length();
        for (int i2 = 0; i2 < length; i2++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayD.optJSONObject(i2);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optInt("id", -1) == i) {
                return i1(jSONObjectOptJSONObject);
            }
        }
        return i;
    }

    public static void k(View view) {
        view.setOnTouchListener(new s0(1));
    }

    public static final void k0(p4 p4Var, String str, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, p4 p4Var2, Button button, MainActivity mainActivity, Button button2) {
        if (!a1.b(p4Var.a, str)) {
            linearLayout.setVisibility(8);
            linearLayout2.setVisibility(8);
            linearLayout3.setVisibility(8);
            return;
        }
        linearLayout.setVisibility(0);
        boolean zB = a1.b(p4Var2.a, "manual");
        button.setBackground(mainActivity.p(zB ? mainActivity.c : 0, 10));
        int i = mainActivity.e;
        int i2 = mainActivity.a;
        button.setTextColor(zB ? i2 : i);
        button2.setBackground(mainActivity.p(!zB ? mainActivity.c : 0, 10));
        if (!zB) {
            i = i2;
        }
        button2.setTextColor(i);
        linearLayout2.setVisibility(zB ? 0 : 8);
        linearLayout3.setVisibility(zB ? 8 : 0);
    }

    public static List k1() throws JSONException {
        JSONObject jSONObjectC = c();
        if (jSONObjectC == null) {
            return v.a;
        }
        String strOptString = jSONObjectC.optString("guild_id");
        JSONArray jSONArrayD = d();
        ArrayList arrayList = new ArrayList();
        int length = jSONArrayD.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObject = jSONArrayD.getJSONObject(i);
            if (a1.b(jSONObject.optString("guild_id"), strOptString)) {
                arrayList.add(jSONObject);
            }
        }
        g4 g4Var = new g4();
        if (arrayList.size() <= 1) {
            return l.x(arrayList);
        }
        Object[] array = arrayList.toArray(new Object[0]);
        a1.g("<this>", array);
        if (array.length > 1) {
            Arrays.sort(array, g4Var);
        }
        List listAsList = Arrays.asList(array);
        a1.f("asList(...)", listAsList);
        return listAsList;
    }

    public static final void l0(Button button, Button button2, Button button3, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, TextView textView, TextView textView2, TextView textView3, TextView textView4, String str, String str2, ArrayList arrayList, LinkedHashSet linkedHashSet, p4 p4Var, p4 p4Var2, p4 p4Var3, p4 p4Var4, p4 p4Var5, MainActivity mainActivity, boolean z) {
        boolean zB = a1.b(p4Var.a, str);
        Object obj = p4Var.a;
        a1.f("element", obj);
        textView.setText(mainActivity.K0((String) obj));
        textView2.setText((CharSequence) p4Var.a);
        Object obj2 = p4Var.a;
        a1.f("element", obj2);
        textView2.setBackground(mainActivity.p(mainActivity.J0((String) obj2), 8));
        JSONObject jSONObjectC = c();
        if (jSONObjectC == null || !jSONObjectC.optBoolean("invalid", false)) {
            Object obj3 = p4Var2.a;
            if (obj3 == null) {
                a1.m("autoCreateBtn");
                throw null;
            }
            o.a aVar = o.a.a;
            ((Button) obj3).setText(o.a.g("home_auto_create", p4Var.a));
        } else {
            Object obj4 = p4Var2.a;
            if (obj4 == null) {
                a1.m("autoCreateBtn");
                throw null;
            }
            o.a aVar2 = o.a.a;
            ((Button) obj4).setText(o.a.f("guild_invalid_locked_btn", "Invalid Guild ID — Delete Required"));
        }
        button.setVisibility(zB ? 8 : 0);
        k0(p4Var, str, linearLayout, linearLayout2, linearLayout3, p4Var4, button2, mainActivity, button3);
        j0(arrayList, p4Var, str, textView3, str2, textView4, mainActivity, z, p4Var5, linkedHashSet);
        ((Function0) p4Var3.a).invoke();
    }

    public static boolean l1() {
        return (!z0 || C0 || A0) ? false : true;
    }

    public static int m(int i, int i2, float f) {
        float f2 = 1.0f - f;
        return Color.rgb(a1.i((int) ((Color.red(i2) * f) + (Color.red(i) * f2)), 0, 255), a1.i((int) ((Color.green(i2) * f) + (Color.green(i) * f2)), 0, 255), a1.i((int) ((Color.blue(i2) * f) + (Color.blue(i) * f2)), 0, 255));
    }

    public static void y(MainActivity mainActivity) {
        String strQ0 = mainActivity.q0();
        mainActivity.getClass();
        mainActivity.q1(new k1(mainActivity, strQ0, 0));
    }

    public static int z() {
        n0 n0Var = n0.a;
        int iOptInt = n0.m.isNull("running_team_id") ? -1 : n0.m.optInt("running_team_id", -1);
        int i = n0.i;
        boolean z = i > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7);
        if (iOptInt > 0) {
            return iOptInt;
        }
        if (z) {
            return i;
        }
        return -1;
    }

    public final int B(int i) {
        return (int) ((i * getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x08a3  */
    /* JADX WARN: Code duplicated, block: B:111:0x08bc  */
    /* JADX WARN: Code duplicated, block: B:114:0x08e3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:115:0x08e5  */
    /* JADX WARN: Code duplicated, block: B:117:0x0966  */
    /* JADX WARN: Code duplicated, block: B:118:0x0976  */
    /* JADX WARN: Code duplicated, block: B:120:0x09db  */
    /* JADX WARN: Code duplicated, block: B:127:0x0a46  */
    /* JADX WARN: Code duplicated, block: B:129:0x0a53  */
    /* JADX WARN: Code duplicated, block: B:188:0x11a2  */
    /* JADX WARN: Code duplicated, block: B:189:0x11b1  */
    /* JADX WARN: Code duplicated, block: B:192:0x1201  */
    /* JADX WARN: Code duplicated, block: B:195:0x1209  */
    /* JADX WARN: Code duplicated, block: B:197:0x120c  */
    /* JADX WARN: Code duplicated, block: B:198:0x1215  */
    /* JADX WARN: Code duplicated, block: B:201:0x1233  */
    /* JADX WARN: Code duplicated, block: B:203:0x123d  */
    /* JADX WARN: Code duplicated, block: B:205:0x1244  */
    /* JADX WARN: Code duplicated, block: B:206:0x124e  */
    /* JADX WARN: Code duplicated, block: B:209:0x127b  */
    /* JADX WARN: Code duplicated, block: B:213:0x1294  */
    /* JADX WARN: Code duplicated, block: B:216:0x1382  */
    /* JADX WARN: Code duplicated, block: B:218:0x1389  */
    /* JADX WARN: Code duplicated, block: B:219:0x138c  */
    /* JADX WARN: Code duplicated, block: B:221:0x1392  */
    /* JADX WARN: Code duplicated, block: B:222:0x1395  */
    /* JADX WARN: Code duplicated, block: B:226:0x13c4  */
    /* JADX WARN: Code duplicated, block: B:229:0x13d2  */
    /* JADX WARN: Code duplicated, block: B:231:0x13da  */
    /* JADX WARN: Code duplicated, block: B:233:0x13e7  */
    /* JADX WARN: Code duplicated, block: B:237:0x1411  */
    /* JADX WARN: Code duplicated, block: B:240:0x1482  */
    /* JADX WARN: Code duplicated, block: B:241:0x148b  */
    /* JADX WARN: Code duplicated, block: B:244:0x14ad  */
    /* JADX WARN: Code duplicated, block: B:246:0x14b1  */
    /* JADX WARN: Code duplicated, block: B:249:0x14c0  */
    /* JADX WARN: Code duplicated, block: B:251:0x14cc  */
    /* JADX WARN: Code duplicated, block: B:80:0x0859 A[PHI: r4 r6 r8 r14
      0x0859: PHI (r4v50 java.lang.String) = (r4v37 java.lang.String), (r4v51 java.lang.String) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x0859: PHI (r6v65 java.lang.String) = (r6v59 java.lang.String), (r6v66 java.lang.String) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x0859: PHI (r8v22 int) = (r8v18 int), (r8v23 int) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x0859: PHI (r14v24 java.lang.String) = (r14v18 java.lang.String), (r14v25 java.lang.String) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:85:0x087d A[PHI: r4 r6 r8 r13 r14
      0x087d: PHI (r4v38 java.lang.String) = (r4v37 java.lang.String), (r4v51 java.lang.String) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x087d: PHI (r6v60 java.lang.String) = (r6v59 java.lang.String), (r6v66 java.lang.String) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x087d: PHI (r8v19 int) = (r8v18 int), (r8v23 int) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x087d: PHI (r13v27 int) = (r13v26 int), (r13v30 int) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]
      0x087d: PHI (r14v19 java.lang.String) = (r14v18 java.lang.String), (r14v25 java.lang.String) binds: [B:83:0x087a, B:79:0x0857] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:90:0x0888  */
    /* JADX WARN: Code duplicated, block: B:95:0x0895  */
    public final void B0() {
        int i;
        String str;
        String str2;
        String str3;
        final String str4;
        String str5;
        int i2;
        int i3;
        String upperCase;
        String str6;
        String str7;
        String string;
        int i4;
        String str8;
        final boolean z;
        final String str9;
        boolean z2;
        Button buttonB;
        LinearLayout linearLayout;
        Button button;
        Typeface typeface;
        String strOptString;
        String strOptString2;
        String strOptString3;
        String str10;
        String str11;
        int i5;
        int i6;
        String str12;
        Object next;
        Object next2;
        int iOptInt;
        int i7;
        String str13;
        c1 c1VarB;
        String strG;
        String str14;
        boolean z3;
        String strF;
        String str15;
        String str16;
        int iRgb;
        int iRgb2;
        LinearLayout linearLayoutB;
        String str17;
        String str18;
        String str19;
        String strF2;
        int i8;
        int iRgb3;
        String strF3;
        String strF4;
        int iRgb4;
        String str20;
        int i9 = 0;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (!l1()) {
            G();
            return;
        }
        if (!e0()) {
            T();
            return;
        }
        this.i0 = null;
        if (K().getBoolean("sched_enabled", false)) {
            K().edit().putBoolean("sched_enabled", false).apply();
            try {
                Object systemService = getSystemService("alarm");
                a1.e("null cannot be cast to non-null type android.app.AlarmManager", systemService);
                ((AlarmManager) systemService).cancel(PendingIntent.getBroadcast(this, 1001, new Intent(this, (Class<?>) ScheduleReceiver.class), 201326592));
            } catch (Throwable unused) {
            }
        }
        this.l = false;
        p0();
        l(SecureRuntime.appTitle(this), "VIP Guild & Match Automation Engine", true);
        o();
        n0 n0Var = n0.a;
        String strB = n0.b();
        boolean zD = n0.d();
        int i10 = n0.j;
        int i11 = this.a;
        if (i10 != 10 || strB == null) {
            i = i11;
            str = "id";
            str2 = "name";
            if (!zD) {
                LinearLayout linearLayoutR = r();
                a0(linearLayoutR, m0.d(n0.j), 12, this.c, true);
                o.a aVar = o.a.a;
                a0(linearLayoutR, o.a.f("engine_starting_title", "Starting Python runtime in memory..."), 15, this.d, true);
                a0(linearLayoutR, o.a.f("engine_starting_sub", "Your guilds and teams will appear in a moment."), 13, this.e, false);
            }
        } else {
            LinearLayout linearLayoutR2 = r();
            GradientDrawable gradientDrawableP = p(this.b, 20);
            gradientDrawableP.setStroke(B(1), Color.rgb(185, 85, 85));
            linearLayoutR2.setBackground(gradientDrawableP);
            o.a aVar2 = o.a.a;
            i = i11;
            str = "id";
            str2 = "name";
            a0(linearLayoutR2, o.a.f("engine_err_kicker", "PYTHON ENGINE ERROR"), 12, Color.rgb(255, 110, 110), true);
            a0(linearLayoutR2, strB, 13, this.e, false);
            a(linearLayoutR2, o.a.f("engine_retry_btn", "Retry Runtime"), true, new l1(this, i9));
            Button buttonB2 = b(this, linearLayoutR2, o.a.f("engine_setup_modules_btn", "Install / Verify Modules"), new l1(this, 7));
            GradientDrawable gradientDrawableP2 = p(i, 12);
            gradientDrawableP2.setStroke(B(1), -10859926);
            buttonB2.setBackground(gradientDrawableP2);
        }
        JSONObject jSONObjectC = c();
        List listK1 = k1();
        int size = listK1.size();
        String str21 = this.k;
        int iHashCode = str21.hashCode();
        int i12 = this.c;
        int i13 = this.d;
        switch (iHashCode) {
            case 2255103:
                i12 = i12;
                str3 = "region";
                str4 = "";
                str5 = "IND";
                i2 = i13;
                if (str21.equals("Home")) {
                    String strQ0 = q0();
                    String string2 = K().getString("detected_server", str4);
                    if (string2 == null || (string = e6.F(string2).toString()) == null) {
                        upperCase = null;
                    } else {
                        upperCase = string.toUpperCase(Locale.ROOT);
                        a1.f("toUpperCase(...)", upperCase);
                    }
                    if (upperCase == null) {
                        upperCase = str4;
                    }
                    boolean z4 = !K().getBoolean("manual_server_selected", false) && upperCase.length() > 0;
                    LinearLayout linearLayoutB2 = m0.b(this, 0, 16);
                    linearLayoutB2.setBackground(I0(-8888676, 12));
                    linearLayoutB2.setElevation(B(2));
                    int i14 = i;
                    linearLayoutB2.setPadding(B(12), B(8), B(12), B(8));
                    linearLayoutB2.setOnClickListener(new c2(this, strQ0, 3));
                    if (z4) {
                        o.a aVar3 = o.a.a;
                        str6 = "srv_select_auto";
                        str7 = "Select Your Server · Auto IP";
                    } else {
                        o.a aVar4 = o.a.a;
                        str6 = "srv_select";
                        str7 = "Select Your Server";
                    }
                    TextView textViewY = Y(o.a.f(str6, str7), 12, this.e, true);
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams.setMarginEnd(B(8));
                    linearLayoutB2.addView(textViewY, layoutParams);
                    linearLayoutB2.addView(Y(K0(strQ0), 12, J0(strQ0), true));
                    z3 z3Var = new z3(this, J0(strQ0), 0);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(B(13), B(13));
                    layoutParams2.setMarginStart(B(5));
                    linearLayoutB2.addView(z3Var, layoutParams2);
                    LinearLayout linearLayoutJ = J();
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams3.bottomMargin = B(10);
                    linearLayoutJ.addView(linearLayoutB2, layoutParams3);
                    LinearLayout linearLayoutJ2 = J();
                    o.a aVar5 = o.a.a;
                    a0(linearLayoutJ2, o.a.f("home_overview", "Overview"), 24, this.d, true);
                    if (zD || n0.j == 10) {
                        if (jSONObjectC == null) {
                            LinearLayout linearLayoutR3 = r();
                            a0(linearLayoutR3, o.a.f("home_no_guild_kicker", "NO GUILD CONFIGURED"), 12, this.c, true);
                            a0(linearLayoutR3, o.a.f("home_create_first", "Create your first guild"), 20, this.d, true);
                            a0(linearLayoutR3, o.a.g("home_create_first_desc", K0(strQ0)), 14, this.e, false);
                            a(J(), o.a.g("home_create_guild_btn", strQ0), true, new k1(this, strQ0, 3));
                        } else {
                            String strOptString4 = jSONObjectC.optString(str2, "Guild");
                            final String strOptString5 = jSONObjectC.optString("guild_id");
                            String strOptString6 = jSONObjectC.optString("server", jSONObjectC.optString(str3, str5));
                            final boolean zOptBoolean = jSONObjectC.optBoolean("invalid", false);
                            final String strOptString7 = jSONObjectC.optString("invalid_reason", str4);
                            boolean zOptBoolean2 = jSONObjectC.optBoolean("rejoin_pending", false);
                            g1(n0.m);
                            if (!a1.b(strOptString6, strQ0)) {
                                LinearLayout linearLayoutB3 = m0.b(this, 0, 16);
                                GradientDrawable gradientDrawableP3 = p(this.b, 12);
                                gradientDrawableP3.setStroke(B(1), J0(strQ0));
                                linearLayoutB3.setBackground(gradientDrawableP3);
                                linearLayoutB3.setPadding(B(12), B(8), B(12), B(8));
                                linearLayoutB3.setOnClickListener(new c2(this, strQ0, 4));
                                linearLayoutB3.addView(Y(o.a.g("home_no_guild_on", strQ0), 12, i2, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                                linearLayoutB3.addView(Y(o.a.g("home_create_srv_guild", strQ0), 12, J0(strQ0), true));
                                LinearLayout linearLayoutJ3 = J();
                                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                                layoutParams4.bottomMargin = B(10);
                                linearLayoutJ3.addView(linearLayoutB3, layoutParams4);
                            }
                            LinearLayout linearLayoutR4 = r();
                            linearLayoutR4.setBackground(M(-7442762, 20));
                            LinearLayout linearLayout2 = new LinearLayout(this);
                            linearLayout2.setOrientation(0);
                            linearLayout2.setGravity(16);
                            LinearLayout linearLayoutW = w();
                            linearLayoutW.addView(Y(o.a.g("home_active_guild", strOptString6), 12, i12, true));
                            a1.d(strOptString4);
                            TextView textViewY2 = Y(strOptString4, 21, i2, true);
                            textViewY2.setMaxLines(2);
                            textViewY2.setEllipsize(TextUtils.TruncateAt.END);
                            linearLayoutW.addView(textViewY2);
                            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams5.setMarginEnd(B(10));
                            linearLayout2.addView(linearLayoutW, layoutParams5);
                            Button button2 = new Button(this);
                            m0.c("btn_switch", "Switch", button2, false, 13.0f);
                            button2.setTextColor(i12);
                            Typeface typeface2 = Typeface.DEFAULT_BOLD;
                            button2.setTypeface(typeface2);
                            GradientDrawable gradientDrawableP4 = p(i14, 10);
                            gradientDrawableP4.setStroke(B(1), -10135693);
                            button2.setBackground(gradientDrawableP4);
                            button2.setPadding(B(14), 0, B(14), 0);
                            button2.setOnClickListener(new w1(this, 9));
                            linearLayout2.addView(button2, new LinearLayout.LayoutParams(-2, B(42)));
                            linearLayoutR4.addView(linearLayout2);
                            F(linearLayoutR4, 6);
                            a0(linearLayoutR4, o.a.g("home_guild_uid", strOptString5), 14, this.e, false);
                            a0(linearLayoutR4, o.a.g("home_active_counts", Integer.valueOf(size), Integer.valueOf(size * 4)), 14, this.e, false);
                            if (zOptBoolean) {
                                final int i15 = 1;
                                Button buttonB3 = b(this, J(), o.a.f("guild_invalid_locked_btn", "Invalid Guild ID — Fix Required"), new Function0(this) { // from class: o.n2
                                    public final /* synthetic */ MainActivity b;

                                    {
                                        this.b = this;
                                    }

                                    @Override // kotlin.jvm.functions.Function0
                                    public final Object invoke() {
                                        switch (i15) {
                                            case 0:
                                                boolean z5 = MainActivity.z0;
                                                this.b.S0(strOptString5, strOptString7);
                                                break;
                                            default:
                                                boolean z6 = MainActivity.z0;
                                                String str22 = strOptString5;
                                                a1.d(str22);
                                                String str23 = strOptString7;
                                                a1.d(str23);
                                                this.b.S0(str22, str23);
                                                break;
                                        }
                                        return q6.c;
                                    }
                                });
                                buttonB3.setEnabled(false);
                                buttonB3.setAlpha(0.55f);
                                buttonB3.setTextColor(Color.rgb(255, 130, 145));
                                GradientDrawable gradientDrawableP5 = p(this.b, 12);
                                gradientDrawableP5.setStroke(B(1), Color.rgb(200, 75, 95));
                                buttonB3.setBackground(gradientDrawableP5);
                                LinearLayout linearLayout3 = new LinearLayout(this);
                                linearLayout3.setOrientation(0);
                                Button button3 = new Button(this);
                                m0.c("guild_change_id_btn", "Change Guild ID", button3, false, 13.5f);
                                button3.setTextColor(i14);
                                button3.setTypeface(typeface2);
                                button3.setBackground(N(12));
                                button3.setOnClickListener(new l2(2, jSONObjectC, this));
                                k(button3);
                                if (listK1.isEmpty()) {
                                    Button button4 = new Button(this);
                                    m0.c("guild_invalid_delete_short", "Delete Guild", button4, false, 13.5f);
                                    button4.setTextColor(i2);
                                    button4.setTypeface(typeface2);
                                    button4.setBackground(O());
                                    final int i16 = 1;
                                    button4.setOnClickListener(new View.OnClickListener(this) { // from class: o.t2
                                        public final /* synthetic */ MainActivity b;

                                        {
                                            this.b = this;
                                        }

                                        @Override // android.view.View.OnClickListener
                                        public final void onClick(View view) {
                                            switch (i16) {
                                                case 0:
                                                    boolean z5 = MainActivity.z0;
                                                    this.b.S0(strOptString5, strOptString7);
                                                    break;
                                                default:
                                                    boolean z6 = MainActivity.z0;
                                                    String str22 = strOptString5;
                                                    a1.d(str22);
                                                    String str23 = strOptString7;
                                                    a1.d(str23);
                                                    this.b.S0(str22, str23);
                                                    break;
                                            }
                                        }
                                    });
                                    k(button4);
                                    LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, B(48), 1.25f);
                                    layoutParams6.setMarginEnd(B(8));
                                    linearLayout3.addView(button3, layoutParams6);
                                    linearLayout3.addView(button4, new LinearLayout.LayoutParams(0, B(48), 1.0f));
                                } else {
                                    linearLayout3.addView(button3, new LinearLayout.LayoutParams(-1, B(48)));
                                }
                                LinearLayout linearLayoutJ4 = J();
                                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                                layoutParams7.bottomMargin = B(10);
                                linearLayoutJ4.addView(linearLayout3, layoutParams7);
                            } else {
                                if (zOptBoolean2 && !listK1.isEmpty()) {
                                    Button buttonB4 = b(this, J(), o.a.f("guild_rejoin_resend_btn", "Re-join Team · Re-send Request"), new k1(this, strOptString5, 4));
                                    buttonB4.setTextColor(i2);
                                    buttonB4.setBackground(N0(Color.rgb(52, 227, 154), 12));
                                }
                                this.S = strOptString6;
                                this.R = a(J(), o.a.g("home_auto_create", strOptString6), true, new l1(this, 2));
                                m1();
                            }
                            LinearLayout linearLayout4 = new LinearLayout(this);
                            linearLayout4.setOrientation(0);
                            Button button5 = new Button(this);
                            m0.c("home_build_team", "Build Team", button5, false, 14.0f);
                            button5.setTextColor(zOptBoolean ? this.e : i12);
                            button5.setTypeface(typeface2);
                            button5.setMaxLines(2);
                            button5.setSingleLine(false);
                            button5.setGravity(17);
                            button5.setPadding(B(8), B(6), B(8), B(6));
                            button5.setAutoSizeTextTypeUniformWithConfiguration(10, 14, 1, 2);
                            button5.setBackground(I0(-8099669, 12));
                            button5.setElevation(B(2));
                            button5.setEnabled(!zOptBoolean);
                            button5.setAlpha(zOptBoolean ? 0.42f : 1.0f);
                            button5.setOnClickListener(new View.OnClickListener() { // from class: o.x1
                                @Override // android.view.View.OnClickListener
                                public final void onClick(View view) {
                                    boolean z5 = MainActivity.z0;
                                    boolean z6 = zOptBoolean;
                                    MainActivity mainActivity = this;
                                    if (!z6) {
                                        mainActivity.getClass();
                                        mainActivity.q1(new l1(mainActivity, 25));
                                        return;
                                    }
                                    String str22 = strOptString5;
                                    a1.d(str22);
                                    String str23 = strOptString7;
                                    a1.d(str23);
                                    mainActivity.S0(str22, str23);
                                }
                            });
                            k(button5);
                            LinearLayout linearLayout5 = new LinearLayout(this);
                            linearLayout5.setOrientation(0);
                            linearLayout5.setGravity(17);
                            linearLayout5.setPadding(B(8), B(6), B(8), B(6));
                            GradientDrawable gradientDrawableP6 = p(-2010899405, 12);
                            gradientDrawableP6.setStroke(B(1), 1148543374);
                            linearLayout5.setBackground(gradientDrawableP6);
                            linearLayout5.setAlpha(0.78f);
                            linearLayout5.setClickable(true);
                            linearLayout5.setFocusable(true);
                            linearLayout5.setOnClickListener(new w1(this, 1));
                            k(linearLayout5);
                            b4 b4VarC0 = c0();
                            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(B(15), B(15));
                            layoutParams8.setMarginEnd(B(6));
                            linearLayout5.addView(b4VarC0, layoutParams8);
                            TextView textViewY3 = Y(o.a.f("home_auto_timer", "Auto Timer"), 13, -6583128, true);
                            textViewY3.setMaxLines(2);
                            textViewY3.setGravity(17);
                            linearLayout5.addView(textViewY3);
                            LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, B(50), 1.0f);
                            layoutParams9.setMarginEnd(B(8));
                            linearLayout4.addView(button5, layoutParams9);
                            linearLayout4.addView(linearLayout5, new LinearLayout.LayoutParams(0, B(50), 1.0f));
                            J().addView(linearLayout4, new LinearLayout.LayoutParams(-1, -2));
                            F(J(), 10);
                            LinearLayout linearLayout6 = new LinearLayout(this);
                            linearLayout6.setOrientation(0);
                            linearLayout6.setGravity(16);
                            linearLayout6.setVisibility(8);
                            GradientDrawable gradientDrawableP7 = p(this.b, 16);
                            gradientDrawableP7.setStroke(B(1), i12);
                            linearLayout6.setBackground(gradientDrawableP7);
                            linearLayout6.setPadding(B(14), B(12), B(14), B(12));
                            ProgressBar progressBar = new ProgressBar(this);
                            progressBar.setIndeterminate(true);
                            progressBar.setIndeterminateTintList(ColorStateList.valueOf(i12));
                            LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(B(26), B(26));
                            layoutParams10.setMarginEnd(B(12));
                            linearLayout6.addView(progressBar, layoutParams10);
                            LinearLayout linearLayoutW2 = w();
                            TextView textViewY4 = Y(str4, 14, i12, true);
                            textViewY4.setSingleLine(false);
                            TextView textViewZ = Z(this, str4, 12, this.e);
                            textViewZ.setSingleLine(false);
                            linearLayoutW2.addView(textViewY4);
                            linearLayoutW2.addView(textViewZ);
                            linearLayout6.addView(linearLayoutW2, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ5 = J();
                            LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11.topMargin = B(6);
                            layoutParams11.bottomMargin = B(10);
                            linearLayoutJ5.addView(linearLayout6, layoutParams11);
                            this.N = linearLayout6;
                            this.O = progressBar;
                            this.P = textViewY4;
                            this.Q = textViewZ;
                            u();
                        }
                    }
                } else {
                    i3 = 52;
                    str10 = str5;
                    str11 = str4;
                    i5 = i12;
                    LinearLayout linearLayoutJ6 = J();
                    o.a aVar6 = o.a.a;
                    i7 = i;
                    str13 = str11;
                    int i17 = i5;
                    a0(linearLayoutJ6, o.a.f("settings_title", "Settings"), 24, this.d, true);
                    LinearLayout linearLayoutR5 = r();
                    linearLayoutR5.setBackground(M(-8099670, 20));
                    linearLayoutR5.setPadding(B(16), B(12), B(16), B(12));
                    G0(this, linearLayoutR5, o.a.f("settings_license", "License Access"), Y(o.a.f("settings_authorized", "Authorized · Active"), 13, i17, true), o.a.f("settings_active", "Active"), Color.rgb(i3, 227, 154), null);
                    C0(linearLayoutR5, this);
                    aVar6.a(this);
                    c1VarB = o.a.b(o.a.c);
                    if (getSharedPreferences("preview", 0).getBoolean("manual_lang_selected", false)) {
                        strG = o.a.g("settings_lang_sub_manual", c1VarB.b, c1VarB.c);
                    } else {
                        strG = o.a.g("settings_lang_sub_auto", c1VarB.b, c1VarB.c);
                    }
                    TextView textViewZ2 = Z(this, strG, 12, this.e);
                    textViewZ2.setSingleLine(false);
                    str14 = str3;
                    G0(this, linearLayoutR5, o.a.f("settings_language", "Language"), textViewZ2, c1VarB.a(), this.c, new l1(this, 10));
                    C0(linearLayoutR5, this);
                    if (W() || !R()) {
                        z3 = false;
                    } else {
                        z3 = true;
                    }
                    if (z3) {
                        strF = o.a.f("settings_bg_ok", "Notifications & unrestricted battery enabled");
                    } else {
                        strF = o.a.f("settings_bg_need", "Tap to allow background execution");
                    }
                    TextView textViewZ3 = Z(this, strF, 12, this.e);
                    textViewZ3.setSingleLine(false);
                    String strF5 = o.a.f("settings_bg_running", "Background Running");
                    if (z3) {
                        str15 = "settings_allowed";
                        str16 = "Allowed";
                    } else {
                        str15 = "settings_required";
                        str16 = "Required";
                    }
                    String strF6 = o.a.f(str15, str16);
                    if (z3) {
                        iRgb = Color.rgb(52, 227, 154);
                    } else {
                        iRgb = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR5, strF5, textViewZ3, strF6, iRgb, new l1(this, 11));
                    C0(linearLayoutR5, this);
                    int length = P().length();
                    if (jSONObjectC == null && jSONObjectC.optBoolean("invalid", false)) {
                        iRgb2 = Color.rgb(255, 107, 134);
                    } else {
                        iRgb2 = Color.rgb(56, 217, 255);
                    }
                    linearLayoutB = m0.b(this, 0, 16);
                    linearLayoutB.setPadding(B(12), B(11), B(10), B(11));
                    str17 = str10;
                    GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.argb(44, 56, 217, 255), Color.argb(32, 132, 104, 170)});
                    gradientDrawable.setCornerRadius(B(14));
                    gradientDrawable.setStroke(B(1), Color.argb(120, Color.red(iRgb2), Color.green(iRgb2), Color.blue(iRgb2)));
                    linearLayoutB.setBackground(gradientDrawable);
                    linearLayoutB.setClickable(true);
                    linearLayoutB.setFocusable(true);
                    linearLayoutB.setOnClickListener(new w1(this, 7));
                    k(linearLayoutB);
                    TextView textViewY5 = Y(String.valueOf(length), 13, i7, true);
                    textViewY5.setGravity(17);
                    GradientDrawable gradientDrawable2 = new GradientDrawable();
                    gradientDrawable2.setCornerRadius(B(10));
                    gradientDrawable2.setColor(iRgb2);
                    textViewY5.setBackground(gradientDrawable2);
                    textViewY5.setPadding(B(9), B(5), B(9), B(5));
                    LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams12.setMarginEnd(B(10));
                    linearLayoutB.addView(textViewY5, layoutParams12);
                    LinearLayout linearLayoutW3 = w();
                    linearLayoutW3.addView(Y(o.a.f("settings_manage_guilds", "Manage Guilds"), 16, i2, true));
                    if (jSONObjectC != null) {
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            str20 = " · INVALID";
                        } else if (jSONObjectC.optBoolean("rejoin_pending", false)) {
                            str20 = " · RE-JOIN NEEDED";
                        } else {
                            str20 = str13;
                        }
                        str18 = str17;
                        str19 = str14;
                        strF2 = jSONObjectC.optString(str2, "Guild") + " (" + jSONObjectC.optString(str19, str18) + ")" + str20;
                        if (strF2 == null) {
                        }
                        if (jSONObjectC != null) {
                            i8 = 1;
                            if (jSONObjectC.optBoolean("invalid", false)) {
                                iRgb3 = Color.rgb(255, 140, 155);
                            }
                            TextView textViewZ4 = Z(this, strF2, 12, iRgb3);
                            textViewZ4.setMaxLines(i8);
                            textViewZ4.setEllipsize(TextUtils.TruncateAt.END);
                            linearLayoutW3.addView(textViewZ4);
                            LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams13.setMarginEnd(B(8));
                            linearLayoutB.addView(linearLayoutW3, layoutParams13);
                            if (jSONObjectC != null) {
                                String strOptString8 = jSONObjectC.optString(str19, str18);
                                a1.d(strOptString8);
                                TextView textViewY6 = Y(strOptString8, 11, i7, true);
                                textViewY6.setBackground(p(J0(strOptString8), 7));
                                textViewY6.setPadding(B(7), B(3), B(7), B(3));
                                LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-2, -2);
                                layoutParams14.setMarginEnd(B(8));
                                linearLayoutB.addView(textViewY6, layoutParams14);
                            }
                            linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                            LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams15.topMargin = B(8);
                            layoutParams15.bottomMargin = B(8);
                            linearLayoutR5.addView(linearLayoutB, layoutParams15);
                            C0(linearLayoutR5, this);
                            if (e0()) {
                                strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                            } else {
                                strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                            }
                            TextView textViewZ5 = Z(this, strF3, 12, this.e);
                            textViewZ5.setSingleLine(false);
                            String strF7 = o.a.f("settings_modules", "Modules & RAM Engine");
                            if (e0()) {
                                strF4 = "100% RAM";
                            } else {
                                strF4 = o.a.f("settings_setup", "Setup");
                            }
                            String str22 = strF4;
                            if (e0()) {
                                iRgb4 = Color.rgb(52, 227, 154);
                            } else {
                                iRgb4 = Color.rgb(255, 180, 90);
                            }
                            G0(this, linearLayoutR5, strF7, textViewZ5, str22, iRgb4, new l1(this, 12));
                            F(J(), 6);
                            LinearLayout linearLayout7 = new LinearLayout(this);
                            linearLayout7.setOrientation(0);
                            Button buttonR0 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                            Button buttonR1 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                            LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams16.setMarginEnd(B(8));
                            linearLayout7.addView(buttonR0, layoutParams16);
                            linearLayout7.addView(buttonR1, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ7 = J();
                            LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams17.bottomMargin = B(10);
                            linearLayoutJ7.addView(linearLayout7, layoutParams17);
                            LinearLayout linearLayout8 = new LinearLayout(this);
                            linearLayout8.setOrientation(0);
                            linearLayout8.setGravity(17);
                            linearLayout8.setBackground(M(Color.rgb(56, 217, 255), 12));
                            linearLayout8.setPadding(B(14), B(12), B(14), B(12));
                            linearLayout8.setClickable(true);
                            linearLayout8.setFocusable(true);
                            linearLayout8.setOnClickListener(new w1(this, 8));
                            k(linearLayout8);
                            ImageView imageView = new ImageView(this);
                            imageView.setImageResource(R.drawable.ic_telegram);
                            LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(B(20), B(20));
                            layoutParams18.setMarginEnd(B(10));
                            linearLayout8.addView(imageView, layoutParams18);
                            linearLayout8.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                            LinearLayout linearLayoutJ8 = J();
                            LinearLayout.LayoutParams layoutParams19 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams19.bottomMargin = B(10);
                            linearLayoutJ8.addView(linearLayout8, layoutParams19);
                            LinearLayout linearLayout9 = new LinearLayout(this);
                            linearLayout9.setOrientation(0);
                            LinearLayout linearLayoutF0 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                            LinearLayout linearLayoutF1 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                            LinearLayout.LayoutParams layoutParams20 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams20.setMarginEnd(B(10));
                            linearLayout9.addView(linearLayoutF0, layoutParams20);
                            linearLayout9.addView(linearLayoutF1, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ9 = J();
                            LinearLayout.LayoutParams layoutParams21 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams21.bottomMargin = B(12);
                            linearLayoutJ9.addView(linearLayout9, layoutParams21);
                            Button buttonB5 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                            buttonB5.setTextColor(Color.rgb(255, 130, 130));
                            buttonB5.setBackground(N0(Color.rgb(215, 70, 95), 12));
                        } else {
                            i8 = 1;
                        }
                        iRgb3 = i17;
                        TextView textViewZ6 = Z(this, strF2, 12, iRgb3);
                        textViewZ6.setMaxLines(i8);
                        textViewZ6.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW3.addView(textViewZ6);
                        LinearLayout.LayoutParams layoutParams110 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams110.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW3, layoutParams110);
                        if (jSONObjectC != null) {
                            String strOptString9 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString9);
                            TextView textViewY7 = Y(strOptString9, 11, i7, true);
                            textViewY7.setBackground(p(J0(strOptString9), 7));
                            textViewY7.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams111 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams111.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY7, layoutParams111);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams112 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams112.topMargin = B(8);
                        layoutParams112.bottomMargin = B(8);
                        linearLayoutR5.addView(linearLayoutB, layoutParams112);
                        C0(linearLayoutR5, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ7 = Z(this, strF3, 12, this.e);
                        textViewZ7.setSingleLine(false);
                        String strF8 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str23 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR5, strF8, textViewZ7, str23, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout10 = new LinearLayout(this);
                        linearLayout10.setOrientation(0);
                        Button buttonR2 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR3 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams113 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams113.setMarginEnd(B(8));
                        linearLayout10.addView(buttonR2, layoutParams113);
                        linearLayout10.addView(buttonR3, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ10 = J();
                        LinearLayout.LayoutParams layoutParams114 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams114.bottomMargin = B(10);
                        linearLayoutJ10.addView(linearLayout10, layoutParams114);
                        LinearLayout linearLayout11 = new LinearLayout(this);
                        linearLayout11.setOrientation(0);
                        linearLayout11.setGravity(17);
                        linearLayout11.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout11.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout11.setClickable(true);
                        linearLayout11.setFocusable(true);
                        linearLayout11.setOnClickListener(new w1(this, 8));
                        k(linearLayout11);
                        ImageView imageView2 = new ImageView(this);
                        imageView2.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams115 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams115.setMarginEnd(B(10));
                        linearLayout11.addView(imageView2, layoutParams115);
                        linearLayout11.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ11 = J();
                        LinearLayout.LayoutParams layoutParams116 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams116.bottomMargin = B(10);
                        linearLayoutJ11.addView(linearLayout11, layoutParams116);
                        LinearLayout linearLayout12 = new LinearLayout(this);
                        linearLayout12.setOrientation(0);
                        LinearLayout linearLayoutF2 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF3 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams22 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams22.setMarginEnd(B(10));
                        linearLayout12.addView(linearLayoutF2, layoutParams22);
                        linearLayout12.addView(linearLayoutF3, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ12 = J();
                        LinearLayout.LayoutParams layoutParams23 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams23.bottomMargin = B(12);
                        linearLayoutJ12.addView(linearLayout12, layoutParams23);
                        Button buttonB6 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB6.setTextColor(Color.rgb(255, 130, 130));
                        buttonB6.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    } else {
                        str18 = str17;
                        str19 = str14;
                    }
                    strF2 = o.a.f("settings_no_guild", "No guild selected");
                    if (jSONObjectC != null) {
                        i8 = 1;
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            iRgb3 = Color.rgb(255, 140, 155);
                        }
                        TextView textViewZ8 = Z(this, strF2, 12, iRgb3);
                        textViewZ8.setMaxLines(i8);
                        textViewZ8.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW3.addView(textViewZ8);
                        LinearLayout.LayoutParams layoutParams117 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams117.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW3, layoutParams117);
                        if (jSONObjectC != null) {
                            String strOptString10 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString10);
                            TextView textViewY8 = Y(strOptString10, 11, i7, true);
                            textViewY8.setBackground(p(J0(strOptString10), 7));
                            textViewY8.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams118 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams118.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY8, layoutParams118);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams119 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams119.topMargin = B(8);
                        layoutParams119.bottomMargin = B(8);
                        linearLayoutR5.addView(linearLayoutB, layoutParams119);
                        C0(linearLayoutR5, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ9 = Z(this, strF3, 12, this.e);
                        textViewZ9.setSingleLine(false);
                        String strF9 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str24 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR5, strF9, textViewZ9, str24, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout13 = new LinearLayout(this);
                        linearLayout13.setOrientation(0);
                        Button buttonR4 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR5 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams1110 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams1110.setMarginEnd(B(8));
                        linearLayout13.addView(buttonR4, layoutParams1110);
                        linearLayout13.addView(buttonR5, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ13 = J();
                        LinearLayout.LayoutParams layoutParams1111 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams1111.bottomMargin = B(10);
                        linearLayoutJ13.addView(linearLayout13, layoutParams1111);
                        LinearLayout linearLayout14 = new LinearLayout(this);
                        linearLayout14.setOrientation(0);
                        linearLayout14.setGravity(17);
                        linearLayout14.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout14.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout14.setClickable(true);
                        linearLayout14.setFocusable(true);
                        linearLayout14.setOnClickListener(new w1(this, 8));
                        k(linearLayout14);
                        ImageView imageView3 = new ImageView(this);
                        imageView3.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams1112 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams1112.setMarginEnd(B(10));
                        linearLayout14.addView(imageView3, layoutParams1112);
                        linearLayout14.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ14 = J();
                        LinearLayout.LayoutParams layoutParams1113 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams1113.bottomMargin = B(10);
                        linearLayoutJ14.addView(linearLayout14, layoutParams1113);
                        LinearLayout linearLayout15 = new LinearLayout(this);
                        linearLayout15.setOrientation(0);
                        LinearLayout linearLayoutF4 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF5 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams24 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams24.setMarginEnd(B(10));
                        linearLayout15.addView(linearLayoutF4, layoutParams24);
                        linearLayout15.addView(linearLayoutF5, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ15 = J();
                        LinearLayout.LayoutParams layoutParams25 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams25.bottomMargin = B(12);
                        linearLayoutJ15.addView(linearLayout15, layoutParams25);
                        Button buttonB7 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB7.setTextColor(Color.rgb(255, 130, 130));
                        buttonB7.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    } else {
                        i8 = 1;
                    }
                    iRgb3 = i17;
                    TextView textViewZ10 = Z(this, strF2, 12, iRgb3);
                    textViewZ10.setMaxLines(i8);
                    textViewZ10.setEllipsize(TextUtils.TruncateAt.END);
                    linearLayoutW3.addView(textViewZ10);
                    LinearLayout.LayoutParams layoutParams1114 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams1114.setMarginEnd(B(8));
                    linearLayoutB.addView(linearLayoutW3, layoutParams1114);
                    if (jSONObjectC != null) {
                        String strOptString11 = jSONObjectC.optString(str19, str18);
                        a1.d(strOptString11);
                        TextView textViewY9 = Y(strOptString11, 11, i7, true);
                        textViewY9.setBackground(p(J0(strOptString11), 7));
                        textViewY9.setPadding(B(7), B(3), B(7), B(3));
                        LinearLayout.LayoutParams layoutParams1115 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams1115.setMarginEnd(B(8));
                        linearLayoutB.addView(textViewY9, layoutParams1115);
                    }
                    linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                    LinearLayout.LayoutParams layoutParams1116 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1116.topMargin = B(8);
                    layoutParams1116.bottomMargin = B(8);
                    linearLayoutR5.addView(linearLayoutB, layoutParams1116);
                    C0(linearLayoutR5, this);
                    if (e0()) {
                        strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                    } else {
                        strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                    }
                    TextView textViewZ11 = Z(this, strF3, 12, this.e);
                    textViewZ11.setSingleLine(false);
                    String strF10 = o.a.f("settings_modules", "Modules & RAM Engine");
                    if (e0()) {
                        strF4 = "100% RAM";
                    } else {
                        strF4 = o.a.f("settings_setup", "Setup");
                    }
                    String str25 = strF4;
                    if (e0()) {
                        iRgb4 = Color.rgb(52, 227, 154);
                    } else {
                        iRgb4 = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR5, strF10, textViewZ11, str25, iRgb4, new l1(this, 12));
                    F(J(), 6);
                    LinearLayout linearLayout16 = new LinearLayout(this);
                    linearLayout16.setOrientation(0);
                    Button buttonR6 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                    Button buttonR7 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                    LinearLayout.LayoutParams layoutParams1117 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams1117.setMarginEnd(B(8));
                    linearLayout16.addView(buttonR6, layoutParams1117);
                    linearLayout16.addView(buttonR7, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ16 = J();
                    LinearLayout.LayoutParams layoutParams1118 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1118.bottomMargin = B(10);
                    linearLayoutJ16.addView(linearLayout16, layoutParams1118);
                    LinearLayout linearLayout17 = new LinearLayout(this);
                    linearLayout17.setOrientation(0);
                    linearLayout17.setGravity(17);
                    linearLayout17.setBackground(M(Color.rgb(56, 217, 255), 12));
                    linearLayout17.setPadding(B(14), B(12), B(14), B(12));
                    linearLayout17.setClickable(true);
                    linearLayout17.setFocusable(true);
                    linearLayout17.setOnClickListener(new w1(this, 8));
                    k(linearLayout17);
                    ImageView imageView4 = new ImageView(this);
                    imageView4.setImageResource(R.drawable.ic_telegram);
                    LinearLayout.LayoutParams layoutParams1119 = new LinearLayout.LayoutParams(B(20), B(20));
                    layoutParams1119.setMarginEnd(B(10));
                    linearLayout17.addView(imageView4, layoutParams1119);
                    linearLayout17.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                    LinearLayout linearLayoutJ17 = J();
                    LinearLayout.LayoutParams layoutParams11110 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams11110.bottomMargin = B(10);
                    linearLayoutJ17.addView(linearLayout17, layoutParams11110);
                    LinearLayout linearLayout18 = new LinearLayout(this);
                    linearLayout18.setOrientation(0);
                    LinearLayout linearLayoutF6 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                    LinearLayout linearLayoutF7 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                    LinearLayout.LayoutParams layoutParams26 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams26.setMarginEnd(B(10));
                    linearLayout18.addView(linearLayoutF6, layoutParams26);
                    linearLayout18.addView(linearLayoutF7, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ18 = J();
                    LinearLayout.LayoutParams layoutParams27 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams27.bottomMargin = B(12);
                    linearLayoutJ18.addView(linearLayout18, layoutParams27);
                    Button buttonB8 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                    buttonB8.setTextColor(Color.rgb(255, 130, 130));
                    buttonB8.setBackground(N0(Color.rgb(215, 70, 95), 12));
                }
                u();
                t(false);
                e(J());
                return;
            case 2602621:
                str3 = "region";
                str4 = "";
                str5 = "IND";
                i4 = 200;
                i2 = i13;
                if (str21.equals("Team")) {
                    if (jSONObjectC != null || (strOptString3 = jSONObjectC.optString(str3, str5)) == null) {
                        str8 = str5;
                    } else {
                        str8 = strOptString3;
                    }
                    if (jSONObjectC == null && jSONObjectC.optBoolean("invalid", false)) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (jSONObjectC != null || (strOptString2 = jSONObjectC.optString("guild_id", str4)) == null) {
                        str9 = str4;
                    } else {
                        str9 = strOptString2;
                    }
                    if (jSONObjectC != null && (strOptString = jSONObjectC.optString("invalid_reason", str4)) != null) {
                        str4 = strOptString;
                    }
                    if (jSONObjectC == null && jSONObjectC.optBoolean("rejoin_pending", false)) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    g1(n0.m);
                    LinearLayout linearLayoutJ19 = J();
                    o.a aVar7 = o.a.a;
                    a0(linearLayoutJ19, o.a.g("team_roster_title", str8), 24, this.d, true);
                    if (jSONObjectC != null) {
                        if (z) {
                            final int i18 = 0;
                            Button buttonB9 = b(this, J(), o.a.f("guild_invalid_locked_btn", "Invalid Guild ID — Fix Required"), new Function0(this) { // from class: o.n2
                                public final /* synthetic */ MainActivity b;

                                {
                                    this.b = this;
                                }

                                @Override // kotlin.jvm.functions.Function0
                                public final Object invoke() {
                                    switch (i18) {
                                        case 0:
                                            boolean z5 = MainActivity.z0;
                                            this.b.S0(str9, str4);
                                            break;
                                        default:
                                            boolean z6 = MainActivity.z0;
                                            String str26 = str9;
                                            a1.d(str26);
                                            String str27 = str4;
                                            a1.d(str27);
                                            this.b.S0(str26, str27);
                                            break;
                                    }
                                    return q6.c;
                                }
                            });
                            buttonB9.setEnabled(false);
                            buttonB9.setAlpha(0.55f);
                            buttonB9.setTextColor(Color.rgb(255, 130, 145));
                            GradientDrawable gradientDrawableP8 = p(this.b, 12);
                            gradientDrawableP8.setStroke(B(1), Color.rgb(i4, 75, 95));
                            buttonB9.setBackground(gradientDrawableP8);
                            linearLayout = new LinearLayout(this);
                            linearLayout.setOrientation(0);
                            button = new Button(this);
                            m0.c("guild_change_id_btn", "Change Guild ID", button, false, 13.5f);
                            button.setTextColor(i);
                            typeface = Typeface.DEFAULT_BOLD;
                            button.setTypeface(typeface);
                            button.setBackground(N(12));
                            button.setOnClickListener(new l2(1, jSONObjectC, this));
                            k(button);
                            if (listK1.isEmpty()) {
                                Button button6 = new Button(this);
                                final int i19 = 0;
                                m0.c("guild_invalid_delete_short", "Delete Guild", button6, false, 13.5f);
                                button6.setTextColor(i2);
                                button6.setTypeface(typeface);
                                button6.setBackground(O());
                                button6.setOnClickListener(new View.OnClickListener(this) { // from class: o.t2
                                    public final /* synthetic */ MainActivity b;

                                    {
                                        this.b = this;
                                    }

                                    @Override // android.view.View.OnClickListener
                                    public final void onClick(View view) {
                                        switch (i19) {
                                            case 0:
                                                boolean z5 = MainActivity.z0;
                                                this.b.S0(str9, str4);
                                                break;
                                            default:
                                                boolean z6 = MainActivity.z0;
                                                String str26 = str9;
                                                a1.d(str26);
                                                String str27 = str4;
                                                a1.d(str27);
                                                this.b.S0(str26, str27);
                                                break;
                                        }
                                    }
                                });
                                k(button6);
                                LinearLayout.LayoutParams layoutParams28 = new LinearLayout.LayoutParams(0, B(48), 1.25f);
                                layoutParams28.setMarginEnd(B(8));
                                linearLayout.addView(button, layoutParams28);
                                linearLayout.addView(button6, new LinearLayout.LayoutParams(0, B(48), 1.0f));
                            } else {
                                linearLayout.addView(button, new LinearLayout.LayoutParams(-1, B(48)));
                            }
                            LinearLayout linearLayoutJ20 = J();
                            LinearLayout.LayoutParams layoutParams29 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams29.bottomMargin = B(10);
                            linearLayoutJ20.addView(linearLayout, layoutParams29);
                        } else {
                            if (z2 && !listK1.isEmpty()) {
                                Button buttonB10 = b(this, J(), o.a.f("guild_rejoin_resend_btn", "Re-join Team · Re-send Request"), new k1(this, str9, 2));
                                buttonB10.setTextColor(i2);
                                buttonB10.setBackground(N0(Color.rgb(52, 227, 154), 12));
                            }
                            this.S = str8;
                            this.R = a(J(), o.a.g("home_auto_create", str8), true, new l1(this, 6));
                            m1();
                        }
                        buttonB = b(this, J(), o.a.f("team_build_import", "+   Build / Import Team"), new Function0() { // from class: o.z2
                            @Override // kotlin.jvm.functions.Function0
                            public final Object invoke() {
                                boolean z5 = MainActivity.z0;
                                boolean z6 = z;
                                MainActivity mainActivity = this;
                                if (z6) {
                                    mainActivity.S0(str9, str4);
                                } else {
                                    mainActivity.getClass();
                                    mainActivity.q1(new l1(mainActivity, 25));
                                }
                                return q6.c;
                            }
                        });
                        if (z) {
                            buttonB.setEnabled(false);
                            buttonB.setAlpha(0.42f);
                        }
                    } else {
                        a(J(), o.a.f("team_create_guild_first", "+   Create Guild First"), true, new l1(this, 9));
                    }
                    h1(listK1);
                    o1();
                } else {
                    i3 = 52;
                    str10 = str5;
                    str11 = str4;
                    i5 = i12;
                    LinearLayout linearLayoutJ21 = J();
                    o.a aVar8 = o.a.a;
                    i7 = i;
                    str13 = str11;
                    int i110 = i5;
                    a0(linearLayoutJ21, o.a.f("settings_title", "Settings"), 24, this.d, true);
                    LinearLayout linearLayoutR6 = r();
                    linearLayoutR6.setBackground(M(-8099670, 20));
                    linearLayoutR6.setPadding(B(16), B(12), B(16), B(12));
                    G0(this, linearLayoutR6, o.a.f("settings_license", "License Access"), Y(o.a.f("settings_authorized", "Authorized · Active"), 13, i110, true), o.a.f("settings_active", "Active"), Color.rgb(i3, 227, 154), null);
                    C0(linearLayoutR6, this);
                    aVar8.a(this);
                    c1VarB = o.a.b(o.a.c);
                    if (getSharedPreferences("preview", 0).getBoolean("manual_lang_selected", false)) {
                        strG = o.a.g("settings_lang_sub_auto", c1VarB.b, c1VarB.c);
                    } else {
                        strG = o.a.g("settings_lang_sub_manual", c1VarB.b, c1VarB.c);
                    }
                    TextView textViewZ12 = Z(this, strG, 12, this.e);
                    textViewZ12.setSingleLine(false);
                    str14 = str3;
                    G0(this, linearLayoutR6, o.a.f("settings_language", "Language"), textViewZ12, c1VarB.a(), this.c, new l1(this, 10));
                    C0(linearLayoutR6, this);
                    if (W()) {
                        z3 = false;
                    } else {
                        z3 = false;
                    }
                    if (z3) {
                        strF = o.a.f("settings_bg_ok", "Notifications & unrestricted battery enabled");
                    } else {
                        strF = o.a.f("settings_bg_need", "Tap to allow background execution");
                    }
                    TextView textViewZ13 = Z(this, strF, 12, this.e);
                    textViewZ13.setSingleLine(false);
                    String strF11 = o.a.f("settings_bg_running", "Background Running");
                    if (z3) {
                        str15 = "settings_allowed";
                        str16 = "Allowed";
                    } else {
                        str15 = "settings_required";
                        str16 = "Required";
                    }
                    String strF12 = o.a.f(str15, str16);
                    if (z3) {
                        iRgb = Color.rgb(52, 227, 154);
                    } else {
                        iRgb = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR6, strF11, textViewZ13, strF12, iRgb, new l1(this, 11));
                    C0(linearLayoutR6, this);
                    int length2 = P().length();
                    if (jSONObjectC == null) {
                        iRgb2 = Color.rgb(56, 217, 255);
                    } else {
                        iRgb2 = Color.rgb(56, 217, 255);
                    }
                    linearLayoutB = m0.b(this, 0, 16);
                    linearLayoutB.setPadding(B(12), B(11), B(10), B(11));
                    str17 = str10;
                    GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.argb(44, 56, 217, 255), Color.argb(32, 132, 104, 170)});
                    gradientDrawable3.setCornerRadius(B(14));
                    gradientDrawable3.setStroke(B(1), Color.argb(120, Color.red(iRgb2), Color.green(iRgb2), Color.blue(iRgb2)));
                    linearLayoutB.setBackground(gradientDrawable3);
                    linearLayoutB.setClickable(true);
                    linearLayoutB.setFocusable(true);
                    linearLayoutB.setOnClickListener(new w1(this, 7));
                    k(linearLayoutB);
                    TextView textViewY10 = Y(String.valueOf(length2), 13, i7, true);
                    textViewY10.setGravity(17);
                    GradientDrawable gradientDrawable4 = new GradientDrawable();
                    gradientDrawable4.setCornerRadius(B(10));
                    gradientDrawable4.setColor(iRgb2);
                    textViewY10.setBackground(gradientDrawable4);
                    textViewY10.setPadding(B(9), B(5), B(9), B(5));
                    LinearLayout.LayoutParams layoutParams120 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams120.setMarginEnd(B(10));
                    linearLayoutB.addView(textViewY10, layoutParams120);
                    LinearLayout linearLayoutW4 = w();
                    linearLayoutW4.addView(Y(o.a.f("settings_manage_guilds", "Manage Guilds"), 16, i2, true));
                    if (jSONObjectC != null) {
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            str20 = " · INVALID";
                        } else if (jSONObjectC.optBoolean("rejoin_pending", false)) {
                            str20 = " · RE-JOIN NEEDED";
                        } else {
                            str20 = str13;
                        }
                        str18 = str17;
                        str19 = str14;
                        strF2 = jSONObjectC.optString(str2, "Guild") + " (" + jSONObjectC.optString(str19, str18) + ")" + str20;
                        if (strF2 == null) {
                        }
                        if (jSONObjectC != null) {
                            i8 = 1;
                            if (jSONObjectC.optBoolean("invalid", false)) {
                                iRgb3 = Color.rgb(255, 140, 155);
                            }
                            TextView textViewZ14 = Z(this, strF2, 12, iRgb3);
                            textViewZ14.setMaxLines(i8);
                            textViewZ14.setEllipsize(TextUtils.TruncateAt.END);
                            linearLayoutW4.addView(textViewZ14);
                            LinearLayout.LayoutParams layoutParams11111 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams11111.setMarginEnd(B(8));
                            linearLayoutB.addView(linearLayoutW4, layoutParams11111);
                            if (jSONObjectC != null) {
                                String strOptString12 = jSONObjectC.optString(str19, str18);
                                a1.d(strOptString12);
                                TextView textViewY11 = Y(strOptString12, 11, i7, true);
                                textViewY11.setBackground(p(J0(strOptString12), 7));
                                textViewY11.setPadding(B(7), B(3), B(7), B(3));
                                LinearLayout.LayoutParams layoutParams11112 = new LinearLayout.LayoutParams(-2, -2);
                                layoutParams11112.setMarginEnd(B(8));
                                linearLayoutB.addView(textViewY11, layoutParams11112);
                            }
                            linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                            LinearLayout.LayoutParams layoutParams11113 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11113.topMargin = B(8);
                            layoutParams11113.bottomMargin = B(8);
                            linearLayoutR6.addView(linearLayoutB, layoutParams11113);
                            C0(linearLayoutR6, this);
                            if (e0()) {
                                strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                            } else {
                                strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                            }
                            TextView textViewZ15 = Z(this, strF3, 12, this.e);
                            textViewZ15.setSingleLine(false);
                            String strF13 = o.a.f("settings_modules", "Modules & RAM Engine");
                            if (e0()) {
                                strF4 = "100% RAM";
                            } else {
                                strF4 = o.a.f("settings_setup", "Setup");
                            }
                            String str26 = strF4;
                            if (e0()) {
                                iRgb4 = Color.rgb(52, 227, 154);
                            } else {
                                iRgb4 = Color.rgb(255, 180, 90);
                            }
                            G0(this, linearLayoutR6, strF13, textViewZ15, str26, iRgb4, new l1(this, 12));
                            F(J(), 6);
                            LinearLayout linearLayout19 = new LinearLayout(this);
                            linearLayout19.setOrientation(0);
                            Button buttonR8 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                            Button buttonR9 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                            LinearLayout.LayoutParams layoutParams11114 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams11114.setMarginEnd(B(8));
                            linearLayout19.addView(buttonR8, layoutParams11114);
                            linearLayout19.addView(buttonR9, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ110 = J();
                            LinearLayout.LayoutParams layoutParams11115 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11115.bottomMargin = B(10);
                            linearLayoutJ110.addView(linearLayout19, layoutParams11115);
                            LinearLayout linearLayout110 = new LinearLayout(this);
                            linearLayout110.setOrientation(0);
                            linearLayout110.setGravity(17);
                            linearLayout110.setBackground(M(Color.rgb(56, 217, 255), 12));
                            linearLayout110.setPadding(B(14), B(12), B(14), B(12));
                            linearLayout110.setClickable(true);
                            linearLayout110.setFocusable(true);
                            linearLayout110.setOnClickListener(new w1(this, 8));
                            k(linearLayout110);
                            ImageView imageView5 = new ImageView(this);
                            imageView5.setImageResource(R.drawable.ic_telegram);
                            LinearLayout.LayoutParams layoutParams11116 = new LinearLayout.LayoutParams(B(20), B(20));
                            layoutParams11116.setMarginEnd(B(10));
                            linearLayout110.addView(imageView5, layoutParams11116);
                            linearLayout110.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                            LinearLayout linearLayoutJ111 = J();
                            LinearLayout.LayoutParams layoutParams11117 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11117.bottomMargin = B(10);
                            linearLayoutJ111.addView(linearLayout110, layoutParams11117);
                            LinearLayout linearLayout111 = new LinearLayout(this);
                            linearLayout111.setOrientation(0);
                            LinearLayout linearLayoutF8 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                            LinearLayout linearLayoutF9 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                            LinearLayout.LayoutParams layoutParams210 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams210.setMarginEnd(B(10));
                            linearLayout111.addView(linearLayoutF8, layoutParams210);
                            linearLayout111.addView(linearLayoutF9, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ112 = J();
                            LinearLayout.LayoutParams layoutParams211 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams211.bottomMargin = B(12);
                            linearLayoutJ112.addView(linearLayout111, layoutParams211);
                            Button buttonB11 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                            buttonB11.setTextColor(Color.rgb(255, 130, 130));
                            buttonB11.setBackground(N0(Color.rgb(215, 70, 95), 12));
                        } else {
                            i8 = 1;
                        }
                        iRgb3 = i110;
                        TextView textViewZ16 = Z(this, strF2, 12, iRgb3);
                        textViewZ16.setMaxLines(i8);
                        textViewZ16.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW4.addView(textViewZ16);
                        LinearLayout.LayoutParams layoutParams11118 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams11118.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW4, layoutParams11118);
                        if (jSONObjectC != null) {
                            String strOptString13 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString13);
                            TextView textViewY12 = Y(strOptString13, 11, i7, true);
                            textViewY12.setBackground(p(J0(strOptString13), 7));
                            textViewY12.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams11119 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams11119.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY12, layoutParams11119);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams111110 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111110.topMargin = B(8);
                        layoutParams111110.bottomMargin = B(8);
                        linearLayoutR6.addView(linearLayoutB, layoutParams111110);
                        C0(linearLayoutR6, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ17 = Z(this, strF3, 12, this.e);
                        textViewZ17.setSingleLine(false);
                        String strF14 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str27 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR6, strF14, textViewZ17, str27, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout112 = new LinearLayout(this);
                        linearLayout112.setOrientation(0);
                        Button buttonR10 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR11 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams111111 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams111111.setMarginEnd(B(8));
                        linearLayout112.addView(buttonR10, layoutParams111111);
                        linearLayout112.addView(buttonR11, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ113 = J();
                        LinearLayout.LayoutParams layoutParams111112 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111112.bottomMargin = B(10);
                        linearLayoutJ113.addView(linearLayout112, layoutParams111112);
                        LinearLayout linearLayout113 = new LinearLayout(this);
                        linearLayout113.setOrientation(0);
                        linearLayout113.setGravity(17);
                        linearLayout113.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout113.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout113.setClickable(true);
                        linearLayout113.setFocusable(true);
                        linearLayout113.setOnClickListener(new w1(this, 8));
                        k(linearLayout113);
                        ImageView imageView6 = new ImageView(this);
                        imageView6.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams111113 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams111113.setMarginEnd(B(10));
                        linearLayout113.addView(imageView6, layoutParams111113);
                        linearLayout113.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ114 = J();
                        LinearLayout.LayoutParams layoutParams111114 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111114.bottomMargin = B(10);
                        linearLayoutJ114.addView(linearLayout113, layoutParams111114);
                        LinearLayout linearLayout114 = new LinearLayout(this);
                        linearLayout114.setOrientation(0);
                        LinearLayout linearLayoutF10 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF11 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams212 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams212.setMarginEnd(B(10));
                        linearLayout114.addView(linearLayoutF10, layoutParams212);
                        linearLayout114.addView(linearLayoutF11, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ115 = J();
                        LinearLayout.LayoutParams layoutParams213 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams213.bottomMargin = B(12);
                        linearLayoutJ115.addView(linearLayout114, layoutParams213);
                        Button buttonB12 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB12.setTextColor(Color.rgb(255, 130, 130));
                        buttonB12.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    } else {
                        str18 = str17;
                        str19 = str14;
                    }
                    strF2 = o.a.f("settings_no_guild", "No guild selected");
                    if (jSONObjectC != null) {
                        i8 = 1;
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            iRgb3 = Color.rgb(255, 140, 155);
                        }
                        TextView textViewZ18 = Z(this, strF2, 12, iRgb3);
                        textViewZ18.setMaxLines(i8);
                        textViewZ18.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW4.addView(textViewZ18);
                        LinearLayout.LayoutParams layoutParams111115 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams111115.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW4, layoutParams111115);
                        if (jSONObjectC != null) {
                            String strOptString14 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString14);
                            TextView textViewY13 = Y(strOptString14, 11, i7, true);
                            textViewY13.setBackground(p(J0(strOptString14), 7));
                            textViewY13.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams111116 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams111116.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY13, layoutParams111116);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams111117 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111117.topMargin = B(8);
                        layoutParams111117.bottomMargin = B(8);
                        linearLayoutR6.addView(linearLayoutB, layoutParams111117);
                        C0(linearLayoutR6, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ19 = Z(this, strF3, 12, this.e);
                        textViewZ19.setSingleLine(false);
                        String strF15 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str28 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR6, strF15, textViewZ19, str28, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout115 = new LinearLayout(this);
                        linearLayout115.setOrientation(0);
                        Button buttonR12 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR13 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams111118 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams111118.setMarginEnd(B(8));
                        linearLayout115.addView(buttonR12, layoutParams111118);
                        linearLayout115.addView(buttonR13, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ116 = J();
                        LinearLayout.LayoutParams layoutParams111119 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111119.bottomMargin = B(10);
                        linearLayoutJ116.addView(linearLayout115, layoutParams111119);
                        LinearLayout linearLayout116 = new LinearLayout(this);
                        linearLayout116.setOrientation(0);
                        linearLayout116.setGravity(17);
                        linearLayout116.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout116.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout116.setClickable(true);
                        linearLayout116.setFocusable(true);
                        linearLayout116.setOnClickListener(new w1(this, 8));
                        k(linearLayout116);
                        ImageView imageView7 = new ImageView(this);
                        imageView7.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams1111110 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams1111110.setMarginEnd(B(10));
                        linearLayout116.addView(imageView7, layoutParams1111110);
                        linearLayout116.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ117 = J();
                        LinearLayout.LayoutParams layoutParams1111111 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams1111111.bottomMargin = B(10);
                        linearLayoutJ117.addView(linearLayout116, layoutParams1111111);
                        LinearLayout linearLayout117 = new LinearLayout(this);
                        linearLayout117.setOrientation(0);
                        LinearLayout linearLayoutF12 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF13 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams214 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams214.setMarginEnd(B(10));
                        linearLayout117.addView(linearLayoutF12, layoutParams214);
                        linearLayout117.addView(linearLayoutF13, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ118 = J();
                        LinearLayout.LayoutParams layoutParams215 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams215.bottomMargin = B(12);
                        linearLayoutJ118.addView(linearLayout117, layoutParams215);
                        Button buttonB13 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB13.setTextColor(Color.rgb(255, 130, 130));
                        buttonB13.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    } else {
                        i8 = 1;
                    }
                    iRgb3 = i110;
                    TextView textViewZ110 = Z(this, strF2, 12, iRgb3);
                    textViewZ110.setMaxLines(i8);
                    textViewZ110.setEllipsize(TextUtils.TruncateAt.END);
                    linearLayoutW4.addView(textViewZ110);
                    LinearLayout.LayoutParams layoutParams1111112 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams1111112.setMarginEnd(B(8));
                    linearLayoutB.addView(linearLayoutW4, layoutParams1111112);
                    if (jSONObjectC != null) {
                        String strOptString15 = jSONObjectC.optString(str19, str18);
                        a1.d(strOptString15);
                        TextView textViewY14 = Y(strOptString15, 11, i7, true);
                        textViewY14.setBackground(p(J0(strOptString15), 7));
                        textViewY14.setPadding(B(7), B(3), B(7), B(3));
                        LinearLayout.LayoutParams layoutParams1111113 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams1111113.setMarginEnd(B(8));
                        linearLayoutB.addView(textViewY14, layoutParams1111113);
                    }
                    linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                    LinearLayout.LayoutParams layoutParams1111114 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1111114.topMargin = B(8);
                    layoutParams1111114.bottomMargin = B(8);
                    linearLayoutR6.addView(linearLayoutB, layoutParams1111114);
                    C0(linearLayoutR6, this);
                    if (e0()) {
                        strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                    } else {
                        strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                    }
                    TextView textViewZ111 = Z(this, strF3, 12, this.e);
                    textViewZ111.setSingleLine(false);
                    String strF16 = o.a.f("settings_modules", "Modules & RAM Engine");
                    if (e0()) {
                        strF4 = "100% RAM";
                    } else {
                        strF4 = o.a.f("settings_setup", "Setup");
                    }
                    String str29 = strF4;
                    if (e0()) {
                        iRgb4 = Color.rgb(52, 227, 154);
                    } else {
                        iRgb4 = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR6, strF16, textViewZ111, str29, iRgb4, new l1(this, 12));
                    F(J(), 6);
                    LinearLayout linearLayout118 = new LinearLayout(this);
                    linearLayout118.setOrientation(0);
                    Button buttonR14 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                    Button buttonR15 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                    LinearLayout.LayoutParams layoutParams1111115 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams1111115.setMarginEnd(B(8));
                    linearLayout118.addView(buttonR14, layoutParams1111115);
                    linearLayout118.addView(buttonR15, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ119 = J();
                    LinearLayout.LayoutParams layoutParams1111116 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1111116.bottomMargin = B(10);
                    linearLayoutJ119.addView(linearLayout118, layoutParams1111116);
                    LinearLayout linearLayout119 = new LinearLayout(this);
                    linearLayout119.setOrientation(0);
                    linearLayout119.setGravity(17);
                    linearLayout119.setBackground(M(Color.rgb(56, 217, 255), 12));
                    linearLayout119.setPadding(B(14), B(12), B(14), B(12));
                    linearLayout119.setClickable(true);
                    linearLayout119.setFocusable(true);
                    linearLayout119.setOnClickListener(new w1(this, 8));
                    k(linearLayout119);
                    ImageView imageView8 = new ImageView(this);
                    imageView8.setImageResource(R.drawable.ic_telegram);
                    LinearLayout.LayoutParams layoutParams1111117 = new LinearLayout.LayoutParams(B(20), B(20));
                    layoutParams1111117.setMarginEnd(B(10));
                    linearLayout119.addView(imageView8, layoutParams1111117);
                    linearLayout119.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                    LinearLayout linearLayoutJ1110 = J();
                    LinearLayout.LayoutParams layoutParams1111118 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1111118.bottomMargin = B(10);
                    linearLayoutJ1110.addView(linearLayout119, layoutParams1111118);
                    LinearLayout linearLayout1110 = new LinearLayout(this);
                    linearLayout1110.setOrientation(0);
                    LinearLayout linearLayoutF14 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                    LinearLayout linearLayoutF15 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                    LinearLayout.LayoutParams layoutParams216 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams216.setMarginEnd(B(10));
                    linearLayout1110.addView(linearLayoutF14, layoutParams216);
                    linearLayout1110.addView(linearLayoutF15, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ1111 = J();
                    LinearLayout.LayoutParams layoutParams217 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams217.bottomMargin = B(12);
                    linearLayoutJ1111.addView(linearLayout1110, layoutParams217);
                    Button buttonB14 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                    buttonB14.setTextColor(Color.rgb(255, 130, 130));
                    buttonB14.setBackground(N0(Color.rgb(215, 70, 95), 12));
                }
                u();
                t(false);
                e(J());
                return;
            case 80681366:
                str3 = "region";
                str4 = "";
                str5 = "IND";
                i4 = 200;
                i2 = i13;
                if (str21.equals("Teams")) {
                    if (jSONObjectC != null) {
                        str8 = str5;
                    } else {
                        str8 = str5;
                    }
                    if (jSONObjectC == null) {
                        z = false;
                    } else {
                        z = false;
                    }
                    if (jSONObjectC != null) {
                        str9 = str4;
                    } else {
                        str9 = str4;
                    }
                    if (jSONObjectC != null) {
                        str4 = strOptString;
                    }
                    if (jSONObjectC == null) {
                        z2 = false;
                    } else {
                        z2 = false;
                    }
                    g1(n0.m);
                    LinearLayout linearLayoutJ120 = J();
                    o.a aVar9 = o.a.a;
                    a0(linearLayoutJ120, o.a.g("team_roster_title", str8), 24, this.d, true);
                    if (jSONObjectC != null) {
                        if (z) {
                            final int i111 = 0;
                            Button buttonB15 = b(this, J(), o.a.f("guild_invalid_locked_btn", "Invalid Guild ID — Fix Required"), new Function0(this) { // from class: o.n2
                                public final /* synthetic */ MainActivity b;

                                {
                                    this.b = this;
                                }

                                @Override // kotlin.jvm.functions.Function0
                                public final Object invoke() {
                                    switch (i111) {
                                        case 0:
                                            boolean z5 = MainActivity.z0;
                                            this.b.S0(str9, str4);
                                            break;
                                        default:
                                            boolean z6 = MainActivity.z0;
                                            String str210 = str9;
                                            a1.d(str210);
                                            String str211 = str4;
                                            a1.d(str211);
                                            this.b.S0(str210, str211);
                                            break;
                                    }
                                    return q6.c;
                                }
                            });
                            buttonB15.setEnabled(false);
                            buttonB15.setAlpha(0.55f);
                            buttonB15.setTextColor(Color.rgb(255, 130, 145));
                            GradientDrawable gradientDrawableP9 = p(this.b, 12);
                            gradientDrawableP9.setStroke(B(1), Color.rgb(i4, 75, 95));
                            buttonB15.setBackground(gradientDrawableP9);
                            linearLayout = new LinearLayout(this);
                            linearLayout.setOrientation(0);
                            button = new Button(this);
                            m0.c("guild_change_id_btn", "Change Guild ID", button, false, 13.5f);
                            button.setTextColor(i);
                            typeface = Typeface.DEFAULT_BOLD;
                            button.setTypeface(typeface);
                            button.setBackground(N(12));
                            button.setOnClickListener(new l2(1, jSONObjectC, this));
                            k(button);
                            if (listK1.isEmpty()) {
                                linearLayout.addView(button, new LinearLayout.LayoutParams(-1, B(48)));
                            } else {
                                Button button7 = new Button(this);
                                final int i112 = 0;
                                m0.c("guild_invalid_delete_short", "Delete Guild", button7, false, 13.5f);
                                button7.setTextColor(i2);
                                button7.setTypeface(typeface);
                                button7.setBackground(O());
                                button7.setOnClickListener(new View.OnClickListener(this) { // from class: o.t2
                                    public final /* synthetic */ MainActivity b;

                                    {
                                        this.b = this;
                                    }

                                    @Override // android.view.View.OnClickListener
                                    public final void onClick(View view) {
                                        switch (i112) {
                                            case 0:
                                                boolean z5 = MainActivity.z0;
                                                this.b.S0(str9, str4);
                                                break;
                                            default:
                                                boolean z6 = MainActivity.z0;
                                                String str210 = str9;
                                                a1.d(str210);
                                                String str211 = str4;
                                                a1.d(str211);
                                                this.b.S0(str210, str211);
                                                break;
                                        }
                                    }
                                });
                                k(button7);
                                LinearLayout.LayoutParams layoutParams218 = new LinearLayout.LayoutParams(0, B(48), 1.25f);
                                layoutParams218.setMarginEnd(B(8));
                                linearLayout.addView(button, layoutParams218);
                                linearLayout.addView(button7, new LinearLayout.LayoutParams(0, B(48), 1.0f));
                            }
                            LinearLayout linearLayoutJ22 = J();
                            LinearLayout.LayoutParams layoutParams219 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams219.bottomMargin = B(10);
                            linearLayoutJ22.addView(linearLayout, layoutParams219);
                        } else {
                            if (z2) {
                                Button buttonB16 = b(this, J(), o.a.f("guild_rejoin_resend_btn", "Re-join Team · Re-send Request"), new k1(this, str9, 2));
                                buttonB16.setTextColor(i2);
                                buttonB16.setBackground(N0(Color.rgb(52, 227, 154), 12));
                            }
                            this.S = str8;
                            this.R = a(J(), o.a.g("home_auto_create", str8), true, new l1(this, 6));
                            m1();
                        }
                        buttonB = b(this, J(), o.a.f("team_build_import", "+   Build / Import Team"), new Function0() { // from class: o.z2
                            @Override // kotlin.jvm.functions.Function0
                            public final Object invoke() {
                                boolean z5 = MainActivity.z0;
                                boolean z6 = z;
                                MainActivity mainActivity = this;
                                if (z6) {
                                    mainActivity.S0(str9, str4);
                                } else {
                                    mainActivity.getClass();
                                    mainActivity.q1(new l1(mainActivity, 25));
                                }
                                return q6.c;
                            }
                        });
                        if (z) {
                            buttonB.setEnabled(false);
                            buttonB.setAlpha(0.42f);
                        }
                    } else {
                        a(J(), o.a.f("team_create_guild_first", "+   Create Guild First"), true, new l1(this, 9));
                    }
                    h1(listK1);
                    o1();
                } else {
                    i3 = 52;
                    str10 = str5;
                    str11 = str4;
                    i5 = i12;
                    LinearLayout linearLayoutJ23 = J();
                    o.a aVar10 = o.a.a;
                    i7 = i;
                    str13 = str11;
                    int i113 = i5;
                    a0(linearLayoutJ23, o.a.f("settings_title", "Settings"), 24, this.d, true);
                    LinearLayout linearLayoutR7 = r();
                    linearLayoutR7.setBackground(M(-8099670, 20));
                    linearLayoutR7.setPadding(B(16), B(12), B(16), B(12));
                    G0(this, linearLayoutR7, o.a.f("settings_license", "License Access"), Y(o.a.f("settings_authorized", "Authorized · Active"), 13, i113, true), o.a.f("settings_active", "Active"), Color.rgb(i3, 227, 154), null);
                    C0(linearLayoutR7, this);
                    aVar10.a(this);
                    c1VarB = o.a.b(o.a.c);
                    if (getSharedPreferences("preview", 0).getBoolean("manual_lang_selected", false)) {
                        strG = o.a.g("settings_lang_sub_auto", c1VarB.b, c1VarB.c);
                    } else {
                        strG = o.a.g("settings_lang_sub_manual", c1VarB.b, c1VarB.c);
                    }
                    TextView textViewZ112 = Z(this, strG, 12, this.e);
                    textViewZ112.setSingleLine(false);
                    str14 = str3;
                    G0(this, linearLayoutR7, o.a.f("settings_language", "Language"), textViewZ112, c1VarB.a(), this.c, new l1(this, 10));
                    C0(linearLayoutR7, this);
                    if (W()) {
                        z3 = false;
                    } else {
                        z3 = false;
                    }
                    if (z3) {
                        strF = o.a.f("settings_bg_ok", "Notifications & unrestricted battery enabled");
                    } else {
                        strF = o.a.f("settings_bg_need", "Tap to allow background execution");
                    }
                    TextView textViewZ113 = Z(this, strF, 12, this.e);
                    textViewZ113.setSingleLine(false);
                    String strF17 = o.a.f("settings_bg_running", "Background Running");
                    if (z3) {
                        str15 = "settings_allowed";
                        str16 = "Allowed";
                    } else {
                        str15 = "settings_required";
                        str16 = "Required";
                    }
                    String strF18 = o.a.f(str15, str16);
                    if (z3) {
                        iRgb = Color.rgb(52, 227, 154);
                    } else {
                        iRgb = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR7, strF17, textViewZ113, strF18, iRgb, new l1(this, 11));
                    C0(linearLayoutR7, this);
                    int length3 = P().length();
                    if (jSONObjectC == null) {
                        iRgb2 = Color.rgb(56, 217, 255);
                    } else {
                        iRgb2 = Color.rgb(56, 217, 255);
                    }
                    linearLayoutB = m0.b(this, 0, 16);
                    linearLayoutB.setPadding(B(12), B(11), B(10), B(11));
                    str17 = str10;
                    GradientDrawable gradientDrawable5 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.argb(44, 56, 217, 255), Color.argb(32, 132, 104, 170)});
                    gradientDrawable5.setCornerRadius(B(14));
                    gradientDrawable5.setStroke(B(1), Color.argb(120, Color.red(iRgb2), Color.green(iRgb2), Color.blue(iRgb2)));
                    linearLayoutB.setBackground(gradientDrawable5);
                    linearLayoutB.setClickable(true);
                    linearLayoutB.setFocusable(true);
                    linearLayoutB.setOnClickListener(new w1(this, 7));
                    k(linearLayoutB);
                    TextView textViewY15 = Y(String.valueOf(length3), 13, i7, true);
                    textViewY15.setGravity(17);
                    GradientDrawable gradientDrawable6 = new GradientDrawable();
                    gradientDrawable6.setCornerRadius(B(10));
                    gradientDrawable6.setColor(iRgb2);
                    textViewY15.setBackground(gradientDrawable6);
                    textViewY15.setPadding(B(9), B(5), B(9), B(5));
                    LinearLayout.LayoutParams layoutParams121 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams121.setMarginEnd(B(10));
                    linearLayoutB.addView(textViewY15, layoutParams121);
                    LinearLayout linearLayoutW5 = w();
                    linearLayoutW5.addView(Y(o.a.f("settings_manage_guilds", "Manage Guilds"), 16, i2, true));
                    if (jSONObjectC != null) {
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            str20 = " · INVALID";
                        } else if (jSONObjectC.optBoolean("rejoin_pending", false)) {
                            str20 = " · RE-JOIN NEEDED";
                        } else {
                            str20 = str13;
                        }
                        str18 = str17;
                        str19 = str14;
                        strF2 = jSONObjectC.optString(str2, "Guild") + " (" + jSONObjectC.optString(str19, str18) + ")" + str20;
                        if (strF2 == null) {
                        }
                        if (jSONObjectC != null) {
                            i8 = 1;
                            if (jSONObjectC.optBoolean("invalid", false)) {
                                iRgb3 = Color.rgb(255, 140, 155);
                            }
                            TextView textViewZ114 = Z(this, strF2, 12, iRgb3);
                            textViewZ114.setMaxLines(i8);
                            textViewZ114.setEllipsize(TextUtils.TruncateAt.END);
                            linearLayoutW5.addView(textViewZ114);
                            LinearLayout.LayoutParams layoutParams1111119 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams1111119.setMarginEnd(B(8));
                            linearLayoutB.addView(linearLayoutW5, layoutParams1111119);
                            if (jSONObjectC != null) {
                                String strOptString16 = jSONObjectC.optString(str19, str18);
                                a1.d(strOptString16);
                                TextView textViewY16 = Y(strOptString16, 11, i7, true);
                                textViewY16.setBackground(p(J0(strOptString16), 7));
                                textViewY16.setPadding(B(7), B(3), B(7), B(3));
                                LinearLayout.LayoutParams layoutParams11111110 = new LinearLayout.LayoutParams(-2, -2);
                                layoutParams11111110.setMarginEnd(B(8));
                                linearLayoutB.addView(textViewY16, layoutParams11111110);
                            }
                            linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                            LinearLayout.LayoutParams layoutParams11111111 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11111111.topMargin = B(8);
                            layoutParams11111111.bottomMargin = B(8);
                            linearLayoutR7.addView(linearLayoutB, layoutParams11111111);
                            C0(linearLayoutR7, this);
                            if (e0()) {
                                strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                            } else {
                                strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                            }
                            TextView textViewZ115 = Z(this, strF3, 12, this.e);
                            textViewZ115.setSingleLine(false);
                            String strF19 = o.a.f("settings_modules", "Modules & RAM Engine");
                            if (e0()) {
                                strF4 = "100% RAM";
                            } else {
                                strF4 = o.a.f("settings_setup", "Setup");
                            }
                            String str210 = strF4;
                            if (e0()) {
                                iRgb4 = Color.rgb(52, 227, 154);
                            } else {
                                iRgb4 = Color.rgb(255, 180, 90);
                            }
                            G0(this, linearLayoutR7, strF19, textViewZ115, str210, iRgb4, new l1(this, 12));
                            F(J(), 6);
                            LinearLayout linearLayout1111 = new LinearLayout(this);
                            linearLayout1111.setOrientation(0);
                            Button buttonR16 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                            Button buttonR17 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                            LinearLayout.LayoutParams layoutParams11111112 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams11111112.setMarginEnd(B(8));
                            linearLayout1111.addView(buttonR16, layoutParams11111112);
                            linearLayout1111.addView(buttonR17, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ1112 = J();
                            LinearLayout.LayoutParams layoutParams11111113 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11111113.bottomMargin = B(10);
                            linearLayoutJ1112.addView(linearLayout1111, layoutParams11111113);
                            LinearLayout linearLayout1112 = new LinearLayout(this);
                            linearLayout1112.setOrientation(0);
                            linearLayout1112.setGravity(17);
                            linearLayout1112.setBackground(M(Color.rgb(56, 217, 255), 12));
                            linearLayout1112.setPadding(B(14), B(12), B(14), B(12));
                            linearLayout1112.setClickable(true);
                            linearLayout1112.setFocusable(true);
                            linearLayout1112.setOnClickListener(new w1(this, 8));
                            k(linearLayout1112);
                            ImageView imageView9 = new ImageView(this);
                            imageView9.setImageResource(R.drawable.ic_telegram);
                            LinearLayout.LayoutParams layoutParams11111114 = new LinearLayout.LayoutParams(B(20), B(20));
                            layoutParams11111114.setMarginEnd(B(10));
                            linearLayout1112.addView(imageView9, layoutParams11111114);
                            linearLayout1112.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                            LinearLayout linearLayoutJ1113 = J();
                            LinearLayout.LayoutParams layoutParams11111115 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams11111115.bottomMargin = B(10);
                            linearLayoutJ1113.addView(linearLayout1112, layoutParams11111115);
                            LinearLayout linearLayout1113 = new LinearLayout(this);
                            linearLayout1113.setOrientation(0);
                            LinearLayout linearLayoutF16 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                            LinearLayout linearLayoutF17 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                            LinearLayout.LayoutParams layoutParams2110 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams2110.setMarginEnd(B(10));
                            linearLayout1113.addView(linearLayoutF16, layoutParams2110);
                            linearLayout1113.addView(linearLayoutF17, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            LinearLayout linearLayoutJ1114 = J();
                            LinearLayout.LayoutParams layoutParams2111 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams2111.bottomMargin = B(12);
                            linearLayoutJ1114.addView(linearLayout1113, layoutParams2111);
                            Button buttonB17 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                            buttonB17.setTextColor(Color.rgb(255, 130, 130));
                            buttonB17.setBackground(N0(Color.rgb(215, 70, 95), 12));
                        } else {
                            i8 = 1;
                        }
                        iRgb3 = i113;
                        TextView textViewZ116 = Z(this, strF2, 12, iRgb3);
                        textViewZ116.setMaxLines(i8);
                        textViewZ116.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW5.addView(textViewZ116);
                        LinearLayout.LayoutParams layoutParams11111116 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams11111116.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW5, layoutParams11111116);
                        if (jSONObjectC != null) {
                            String strOptString17 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString17);
                            TextView textViewY17 = Y(strOptString17, 11, i7, true);
                            textViewY17.setBackground(p(J0(strOptString17), 7));
                            textViewY17.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams11111117 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams11111117.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY17, layoutParams11111117);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams11111118 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams11111118.topMargin = B(8);
                        layoutParams11111118.bottomMargin = B(8);
                        linearLayoutR7.addView(linearLayoutB, layoutParams11111118);
                        C0(linearLayoutR7, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ117 = Z(this, strF3, 12, this.e);
                        textViewZ117.setSingleLine(false);
                        String strF110 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str211 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR7, strF110, textViewZ117, str211, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout1114 = new LinearLayout(this);
                        linearLayout1114.setOrientation(0);
                        Button buttonR18 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR19 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams11111119 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams11111119.setMarginEnd(B(8));
                        linearLayout1114.addView(buttonR18, layoutParams11111119);
                        linearLayout1114.addView(buttonR19, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ1115 = J();
                        LinearLayout.LayoutParams layoutParams111111110 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111111110.bottomMargin = B(10);
                        linearLayoutJ1115.addView(linearLayout1114, layoutParams111111110);
                        LinearLayout linearLayout1115 = new LinearLayout(this);
                        linearLayout1115.setOrientation(0);
                        linearLayout1115.setGravity(17);
                        linearLayout1115.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout1115.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout1115.setClickable(true);
                        linearLayout1115.setFocusable(true);
                        linearLayout1115.setOnClickListener(new w1(this, 8));
                        k(linearLayout1115);
                        ImageView imageView10 = new ImageView(this);
                        imageView10.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams111111111 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams111111111.setMarginEnd(B(10));
                        linearLayout1115.addView(imageView10, layoutParams111111111);
                        linearLayout1115.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ1116 = J();
                        LinearLayout.LayoutParams layoutParams111111112 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111111112.bottomMargin = B(10);
                        linearLayoutJ1116.addView(linearLayout1115, layoutParams111111112);
                        LinearLayout linearLayout1116 = new LinearLayout(this);
                        linearLayout1116.setOrientation(0);
                        LinearLayout linearLayoutF18 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF19 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams2112 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams2112.setMarginEnd(B(10));
                        linearLayout1116.addView(linearLayoutF18, layoutParams2112);
                        linearLayout1116.addView(linearLayoutF19, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ1117 = J();
                        LinearLayout.LayoutParams layoutParams2113 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams2113.bottomMargin = B(12);
                        linearLayoutJ1117.addView(linearLayout1116, layoutParams2113);
                        Button buttonB18 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB18.setTextColor(Color.rgb(255, 130, 130));
                        buttonB18.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    } else {
                        str18 = str17;
                        str19 = str14;
                    }
                    strF2 = o.a.f("settings_no_guild", "No guild selected");
                    if (jSONObjectC != null) {
                        i8 = 1;
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            iRgb3 = Color.rgb(255, 140, 155);
                        }
                        TextView textViewZ118 = Z(this, strF2, 12, iRgb3);
                        textViewZ118.setMaxLines(i8);
                        textViewZ118.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW5.addView(textViewZ118);
                        LinearLayout.LayoutParams layoutParams111111113 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams111111113.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW5, layoutParams111111113);
                        if (jSONObjectC != null) {
                            String strOptString18 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString18);
                            TextView textViewY18 = Y(strOptString18, 11, i7, true);
                            textViewY18.setBackground(p(J0(strOptString18), 7));
                            textViewY18.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams111111114 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams111111114.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY18, layoutParams111111114);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams111111115 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111111115.topMargin = B(8);
                        layoutParams111111115.bottomMargin = B(8);
                        linearLayoutR7.addView(linearLayoutB, layoutParams111111115);
                        C0(linearLayoutR7, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ119 = Z(this, strF3, 12, this.e);
                        textViewZ119.setSingleLine(false);
                        String strF111 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str212 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR7, strF111, textViewZ119, str212, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout1117 = new LinearLayout(this);
                        linearLayout1117.setOrientation(0);
                        Button buttonR110 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR111 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams111111116 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams111111116.setMarginEnd(B(8));
                        linearLayout1117.addView(buttonR110, layoutParams111111116);
                        linearLayout1117.addView(buttonR111, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ1118 = J();
                        LinearLayout.LayoutParams layoutParams111111117 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111111117.bottomMargin = B(10);
                        linearLayoutJ1118.addView(linearLayout1117, layoutParams111111117);
                        LinearLayout linearLayout1118 = new LinearLayout(this);
                        linearLayout1118.setOrientation(0);
                        linearLayout1118.setGravity(17);
                        linearLayout1118.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout1118.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout1118.setClickable(true);
                        linearLayout1118.setFocusable(true);
                        linearLayout1118.setOnClickListener(new w1(this, 8));
                        k(linearLayout1118);
                        ImageView imageView11 = new ImageView(this);
                        imageView11.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams111111118 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams111111118.setMarginEnd(B(10));
                        linearLayout1118.addView(imageView11, layoutParams111111118);
                        linearLayout1118.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ1119 = J();
                        LinearLayout.LayoutParams layoutParams111111119 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams111111119.bottomMargin = B(10);
                        linearLayoutJ1119.addView(linearLayout1118, layoutParams111111119);
                        LinearLayout linearLayout1119 = new LinearLayout(this);
                        linearLayout1119.setOrientation(0);
                        LinearLayout linearLayoutF110 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF111 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams2114 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams2114.setMarginEnd(B(10));
                        linearLayout1119.addView(linearLayoutF110, layoutParams2114);
                        linearLayout1119.addView(linearLayoutF111, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ11110 = J();
                        LinearLayout.LayoutParams layoutParams2115 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams2115.bottomMargin = B(12);
                        linearLayoutJ11110.addView(linearLayout1119, layoutParams2115);
                        Button buttonB19 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB19.setTextColor(Color.rgb(255, 130, 130));
                        buttonB19.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    } else {
                        i8 = 1;
                    }
                    iRgb3 = i113;
                    TextView textViewZ1110 = Z(this, strF2, 12, iRgb3);
                    textViewZ1110.setMaxLines(i8);
                    textViewZ1110.setEllipsize(TextUtils.TruncateAt.END);
                    linearLayoutW5.addView(textViewZ1110);
                    LinearLayout.LayoutParams layoutParams1111111110 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams1111111110.setMarginEnd(B(8));
                    linearLayoutB.addView(linearLayoutW5, layoutParams1111111110);
                    if (jSONObjectC != null) {
                        String strOptString19 = jSONObjectC.optString(str19, str18);
                        a1.d(strOptString19);
                        TextView textViewY19 = Y(strOptString19, 11, i7, true);
                        textViewY19.setBackground(p(J0(strOptString19), 7));
                        textViewY19.setPadding(B(7), B(3), B(7), B(3));
                        LinearLayout.LayoutParams layoutParams1111111111 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams1111111111.setMarginEnd(B(8));
                        linearLayoutB.addView(textViewY19, layoutParams1111111111);
                    }
                    linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                    LinearLayout.LayoutParams layoutParams1111111112 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1111111112.topMargin = B(8);
                    layoutParams1111111112.bottomMargin = B(8);
                    linearLayoutR7.addView(linearLayoutB, layoutParams1111111112);
                    C0(linearLayoutR7, this);
                    if (e0()) {
                        strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                    } else {
                        strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                    }
                    TextView textViewZ1111 = Z(this, strF3, 12, this.e);
                    textViewZ1111.setSingleLine(false);
                    String strF112 = o.a.f("settings_modules", "Modules & RAM Engine");
                    if (e0()) {
                        strF4 = "100% RAM";
                    } else {
                        strF4 = o.a.f("settings_setup", "Setup");
                    }
                    String str213 = strF4;
                    if (e0()) {
                        iRgb4 = Color.rgb(52, 227, 154);
                    } else {
                        iRgb4 = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR7, strF112, textViewZ1111, str213, iRgb4, new l1(this, 12));
                    F(J(), 6);
                    LinearLayout linearLayout11110 = new LinearLayout(this);
                    linearLayout11110.setOrientation(0);
                    Button buttonR112 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                    Button buttonR113 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                    LinearLayout.LayoutParams layoutParams1111111113 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams1111111113.setMarginEnd(B(8));
                    linearLayout11110.addView(buttonR112, layoutParams1111111113);
                    linearLayout11110.addView(buttonR113, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ11111 = J();
                    LinearLayout.LayoutParams layoutParams1111111114 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1111111114.bottomMargin = B(10);
                    linearLayoutJ11111.addView(linearLayout11110, layoutParams1111111114);
                    LinearLayout linearLayout11111 = new LinearLayout(this);
                    linearLayout11111.setOrientation(0);
                    linearLayout11111.setGravity(17);
                    linearLayout11111.setBackground(M(Color.rgb(56, 217, 255), 12));
                    linearLayout11111.setPadding(B(14), B(12), B(14), B(12));
                    linearLayout11111.setClickable(true);
                    linearLayout11111.setFocusable(true);
                    linearLayout11111.setOnClickListener(new w1(this, 8));
                    k(linearLayout11111);
                    ImageView imageView12 = new ImageView(this);
                    imageView12.setImageResource(R.drawable.ic_telegram);
                    LinearLayout.LayoutParams layoutParams1111111115 = new LinearLayout.LayoutParams(B(20), B(20));
                    layoutParams1111111115.setMarginEnd(B(10));
                    linearLayout11111.addView(imageView12, layoutParams1111111115);
                    linearLayout11111.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                    LinearLayout linearLayoutJ11112 = J();
                    LinearLayout.LayoutParams layoutParams1111111116 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams1111111116.bottomMargin = B(10);
                    linearLayoutJ11112.addView(linearLayout11111, layoutParams1111111116);
                    LinearLayout linearLayout11112 = new LinearLayout(this);
                    linearLayout11112.setOrientation(0);
                    LinearLayout linearLayoutF112 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                    LinearLayout linearLayoutF113 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                    LinearLayout.LayoutParams layoutParams2116 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams2116.setMarginEnd(B(10));
                    linearLayout11112.addView(linearLayoutF112, layoutParams2116);
                    linearLayout11112.addView(linearLayoutF113, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ11113 = J();
                    LinearLayout.LayoutParams layoutParams2117 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams2117.bottomMargin = B(12);
                    linearLayoutJ11113.addView(linearLayout11112, layoutParams2117);
                    Button buttonB110 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                    buttonB110.setTextColor(Color.rgb(255, 130, 130));
                    buttonB110.setBackground(N0(Color.rgb(215, 70, 95), 12));
                }
                u();
                t(false);
                e(J());
                return;
            case 956107380:
                if (str21.equals("Dashboard")) {
                    LinearLayout linearLayoutJ24 = J();
                    o.a aVar11 = o.a.a;
                    a0(linearLayoutJ24, o.a.f("dash_title", "Dashboard"), 24, this.d, true);
                    if (!listK1.isEmpty()) {
                        Iterator it = listK1.iterator();
                        i6 = 0;
                        while (true) {
                            if (!it.hasNext()) {
                                break;
                            } else if (((JSONObject) it.next()).optBoolean("running", false) && (i6 = i6 + 1) < 0) {
                                throw new ArithmeticException("Count overflow has happened.");
                            }
                        }
                    } else {
                        i6 = 0;
                    }
                    LinearLayout linearLayout20 = new LinearLayout(this);
                    linearLayout20.setOrientation(0);
                    LinearLayout linearLayoutW6 = w();
                    linearLayoutW6.setBackground(N0(Color.rgb(45, 195, 130), 14));
                    linearLayoutW6.setElevation(B(3));
                    linearLayoutW6.setPadding(B(12), B(10), B(12), B(10));
                    LinearLayout linearLayoutB4 = m0.b(this, 0, 16);
                    o.a aVar12 = o.a.a;
                    linearLayoutB4.addView(Y(o.a.f("dash_total_teams", "TOTAL TEAMS"), 10, Color.rgb(90, 225, 155), true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                    linearLayoutB4.addView(Y(String.valueOf(size), 20, i13, true));
                    linearLayoutW6.addView(linearLayoutB4);
                    linearLayoutW6.addView(Z(this, o.a.g("dash_guest_slots", Integer.valueOf(size * 4)), 11, this.e));
                    LinearLayout linearLayoutW7 = w();
                    linearLayoutW7.setBackground(N0(Color.rgb(86, 175, 248), 14));
                    linearLayoutW7.setElevation(B(3));
                    linearLayoutW7.setPadding(B(12), B(10), B(12), B(10));
                    LinearLayout linearLayoutB5 = m0.b(this, 0, 16);
                    linearLayoutB5.addView(Y(o.a.f("dash_running_now", "RUNNING NOW"), 10, Color.rgb(120, 200, 255), true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                    TextView textViewY20 = Y(String.valueOf(i6), 20, i13, true);
                    this.w = textViewY20;
                    linearLayoutB5.addView(textViewY20);
                    linearLayoutW7.addView(linearLayoutB5);
                    TextView textViewZ20 = Z(this, i6 > 0 ? o.a.g("dash_active_bots", Integer.valueOf(i6 * 4)) : o.a.f("dash_idle", "Idle"), 11, this.e);
                    this.x = textViewZ20;
                    linearLayoutW7.addView(textViewZ20);
                    LinearLayout.LayoutParams layoutParams30 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams30.setMarginEnd(B(8));
                    linearLayout20.addView(linearLayoutW6, layoutParams30);
                    linearLayout20.addView(linearLayoutW7, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    J().addView(linearLayout20, new LinearLayout.LayoutParams(-1, -2));
                    F(J(), 10);
                    LinearLayout linearLayoutR8 = r();
                    linearLayoutR8.setBackground(M(-8099672, 18));
                    linearLayoutR8.setPadding(B(14), B(12), B(14), B(12));
                    a0(linearLayoutR8, o.a.f("dash_team_control", "TEAM CONTROL"), 11, this.c, true);
                    if (listK1.isEmpty()) {
                        a0(linearLayoutR8, o.a.f("dash_no_teams", "No teams in this guild yet. Create a team from the Team tab."), 13, this.e, false);
                    } else {
                        Iterator it2 = listK1.iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                str12 = str;
                                next = null;
                                break;
                            } else {
                                next = it2.next();
                                str12 = str;
                                if (((JSONObject) next).optInt(str12) == this.D) {
                                    break;
                                } else {
                                    str = str12;
                                }
                            }
                        }
                        JSONObject jSONObject = (JSONObject) next;
                        if (jSONObject == null) {
                            Iterator it3 = listK1.iterator();
                            do {
                                if (!it3.hasNext()) {
                                    next2 = null;
                                    break;
                                } else {
                                    next2 = it3.next();
                                    iOptInt = ((JSONObject) next2).optInt(str12);
                                    n0 n0Var2 = n0.a;
                                }
                            } while (iOptInt != n0.m.optInt("selected_team_id", -1));
                            jSONObject = (JSONObject) next2;
                            if (jSONObject == null) {
                                jSONObject = (JSONObject) l.v(listK1);
                            }
                        }
                        M0(jSONObject.optInt(str12, -1));
                        LinearLayout linearLayout21 = new LinearLayout(this);
                        linearLayout21.setOrientation(0);
                        linearLayout21.setGravity(16);
                        GradientDrawable gradientDrawableP10 = p(i, 12);
                        gradientDrawableP10.setStroke(B(1), -8755060);
                        linearLayout21.setBackground(gradientDrawableP10);
                        linearLayout21.setPadding(B(14), B(10), B(12), B(10));
                        linearLayout21.setOnClickListener(new w1(this, 2));
                        LinearLayout linearLayoutW8 = w();
                        String strOptString20 = jSONObject.optString(str2, "Team " + i1(jSONObject));
                        a1.f("optString(...)", strOptString20);
                        TextView textViewY21 = Y(strOptString20, 16, i13, true);
                        this.y = textViewY21;
                        linearLayoutW8.addView(textViewY21);
                        o.a aVar13 = o.a.a;
                        String strOptString21 = jSONObject.optString("region", "IND");
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("members");
                        TextView textViewZ21 = Z(this, o.a.g("dash_team_sub", strOptString21, Integer.valueOf(jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.length() : 4), Integer.valueOf(jSONObject.optInt("matches_started", 0))), 12, this.e);
                        this.z = textViewZ21;
                        linearLayoutW8.addView(textViewZ21);
                        LinearLayout.LayoutParams layoutParams31 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams31.setMarginEnd(B(8));
                        linearLayout21.addView(linearLayoutW8, layoutParams31);
                        String strOptString22 = jSONObject.optString("status", "IDLE");
                        a1.f("optString(...)", strOptString22);
                        TextView textViewY22 = Y(strOptString22, 10, i13, true);
                        String strOptString23 = jSONObject.optString("status", "IDLE");
                        a1.f("optString(...)", strOptString23);
                        textViewY22.setBackground(p(c1(strOptString23), 8));
                        textViewY22.setPadding(B(8), B(4), B(8), B(4));
                        this.A = textViewY22;
                        LinearLayout.LayoutParams layoutParams32 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams32.setMarginEnd(B(6));
                        linearLayout21.addView(textViewY22, layoutParams32);
                        LinearLayout linearLayoutB6 = m0.b(this, 0, 16);
                        GradientDrawable gradientDrawableP11 = p(687848325, 10);
                        gradientDrawableP11.setStroke(B(1), i12);
                        linearLayoutB6.setBackground(gradientDrawableP11);
                        linearLayoutB6.setPadding(B(10), B(6), B(8), B(6));
                        linearLayoutB6.addView(Y(o.a.f("btn_switch", "Switch"), 11, i12, true));
                        z3 z3Var2 = new z3(this, i12, 0);
                        LinearLayout.LayoutParams layoutParams33 = new LinearLayout.LayoutParams(B(14), B(14));
                        layoutParams33.setMarginStart(B(4));
                        linearLayoutB6.addView(z3Var2, layoutParams33);
                        linearLayout21.addView(linearLayoutB6, new LinearLayout.LayoutParams(-2, -2));
                        linearLayoutR8.addView(linearLayout21, new LinearLayout.LayoutParams(-1, -2));
                        F(linearLayoutR8, 10);
                        LinearLayout linearLayout22 = new LinearLayout(this);
                        linearLayout22.setOrientation(0);
                        linearLayout22.setGravity(16);
                        FrameLayout frameLayout = new FrameLayout(this);
                        Button button8 = new Button(this);
                        button8.setText(o.a.g("dash_play_team", Integer.valueOf(i1(jSONObject))));
                        button8.setAllCaps(false);
                        button8.setTextSize(14.0f);
                        button8.setMaxLines(2);
                        button8.setSingleLine(false);
                        button8.setGravity(17);
                        button8.setPadding(B(8), B(4), B(8), B(4));
                        button8.setTextColor(i);
                        Typeface typeface3 = Typeface.DEFAULT_BOLD;
                        button8.setTypeface(typeface3);
                        button8.setBackground(N(12));
                        k(button8);
                        Button button9 = new Button(this);
                        m0.c("btn_stop", "Stop", button9, false, 14.0f);
                        button9.setMaxLines(2);
                        button9.setSingleLine(false);
                        button9.setGravity(17);
                        button9.setTextColor(Color.rgb(255, 130, 130));
                        button9.setTypeface(typeface3);
                        GradientDrawable gradientDrawableP12 = p(i, 12);
                        gradientDrawableP12.setStroke(B(1), Color.rgb(185, 85, 85));
                        button9.setBackground(gradientDrawableP12);
                        button9.setVisibility(8);
                        k(button9);
                        this.B = button8;
                        this.C = button9;
                        frameLayout.addView(button8, new FrameLayout.LayoutParams(-1, B(48)));
                        frameLayout.addView(button9, new FrameLayout.LayoutParams(-1, B(48)));
                        linearLayout22.addView(frameLayout, new LinearLayout.LayoutParams(-1, B(48)));
                        linearLayoutR8.addView(linearLayout22, new LinearLayout.LayoutParams(-1, -2));
                    }
                    LinearLayout linearLayoutR9 = r();
                    linearLayoutR9.setBackground(M(Color.argb(145, 255, 189, 92), 20));
                    o.a aVar14 = o.a.a;
                    a0(linearLayoutR9, o.a.f("dash_live_summary", "LIVE SUMMARY"), 12, Color.rgb(255, 189, 92), true);
                    TextView textViewZ22 = Z(this, "—", 12, this.e);
                    textViewZ22.setMaxLines(2);
                    textViewZ22.setEllipsize(TextUtils.TruncateAt.END);
                    this.E = textViewZ22;
                    linearLayoutR9.addView(textViewZ22);
                    F(linearLayoutR9, 10);
                    LinearLayout linearLayout23 = new LinearLayout(this);
                    linearLayout23.setOrientation(0);
                    this.F = (TextView) D0(this, linearLayout23, o.a.f("dash_match_started", "MATCH STARTED"), Color.rgb(255, 189, 92), 24, o.a.f("dash_ms_sub", "Live sessions")).a;
                    ViewGroup.LayoutParams layoutParams34 = linearLayout23.getChildAt(0).getLayoutParams();
                    a1.e("null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams", layoutParams34);
                    ((LinearLayout.LayoutParams) layoutParams34).setMarginEnd(B(8));
                    j4 j4VarD0 = D0(this, linearLayout23, o.a.f("dash_match_complete", "MATCH COMPLETE"), Color.rgb(190, 140, 255), 24, o.a.f("dash_mc_min_sub", "⏳ Min 09:00 wait"));
                    TextView textView = (TextView) j4VarD0.a;
                    TextView textView2 = (TextView) j4VarD0.a();
                    this.G = textView;
                    this.H = textView2;
                    linearLayoutR9.addView(linearLayout23);
                    F(linearLayoutR9, 8);
                    LinearLayout linearLayout24 = new LinearLayout(this);
                    linearLayout24.setOrientation(0);
                    this.I = (TextView) E0(this, linearLayout24, o.a.f("dash_groups_created", "GROUPS CREATED"), Color.rgb(56, 217, 255)).b();
                    linearLayoutR9.addView(linearLayout24);
                    LinearLayout linearLayoutR10 = r();
                    linearLayoutR10.setBackground(M(Color.argb(135, 56, 217, 255), 20));
                    LinearLayout linearLayout25 = new LinearLayout(this);
                    linearLayout25.setOrientation(0);
                    linearLayout25.setGravity(16);
                    linearLayout25.addView(Y(o.a.f("dash_squad_activity", "SQUAD ACTIVITY"), 12, Color.rgb(56, 217, 255), true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                    TextView textViewY23 = Y(o.a.f("dash_no_active_squad", "No Active Squad"), 12, i13, true);
                    this.J = textViewY23;
                    linearLayout25.addView(textViewY23);
                    linearLayoutR10.addView(linearLayout25);
                    F(linearLayoutR10, 8);
                    TextView textViewZ23 = Z(this, "", 13, this.d);
                    textViewZ23.setSingleLine(false);
                    this.K = textViewZ23;
                    linearLayoutR10.addView(textViewZ23);
                    F(linearLayoutR10, 4);
                    TextView textViewY24 = Y(o.a.g("dash_now_status", o.a.f("dash_idle", "Idle")), 14, Color.rgb(255, 189, 92), true);
                    textViewY24.setSingleLine(false);
                    this.L = textViewY24;
                    linearLayoutR10.addView(textViewY24);
                    LinearLayout linearLayoutR11 = r();
                    linearLayoutR11.setBackground(M(Color.argb(135, 190, 140, 255), 20));
                    a0(linearLayoutR11, o.a.f("dash_bots_live", "BOTS LIVE STATUS"), 12, Color.rgb(190, 140, 255), true);
                    LinearLayout linearLayoutW9 = w();
                    this.M = linearLayoutW9;
                    linearLayoutR11.addView(linearLayoutW9);
                    x0();
                    o1();
                }
                u();
                t(false);
                e(J());
                return;
            default:
                str3 = "region";
                i = i;
                str10 = "IND";
                i3 = 52;
                i5 = i12;
                str11 = "";
                i2 = i13;
                LinearLayout linearLayoutJ25 = J();
                o.a aVar15 = o.a.a;
                i7 = i;
                str13 = str11;
                int i114 = i5;
                a0(linearLayoutJ25, o.a.f("settings_title", "Settings"), 24, this.d, true);
                LinearLayout linearLayoutR12 = r();
                linearLayoutR12.setBackground(M(-8099670, 20));
                linearLayoutR12.setPadding(B(16), B(12), B(16), B(12));
                G0(this, linearLayoutR12, o.a.f("settings_license", "License Access"), Y(o.a.f("settings_authorized", "Authorized · Active"), 13, i114, true), o.a.f("settings_active", "Active"), Color.rgb(i3, 227, 154), null);
                C0(linearLayoutR12, this);
                aVar15.a(this);
                c1VarB = o.a.b(o.a.c);
                if (getSharedPreferences("preview", 0).getBoolean("manual_lang_selected", false)) {
                    strG = o.a.g("settings_lang_sub_auto", c1VarB.b, c1VarB.c);
                } else {
                    strG = o.a.g("settings_lang_sub_manual", c1VarB.b, c1VarB.c);
                }
                TextView textViewZ1112 = Z(this, strG, 12, this.e);
                textViewZ1112.setSingleLine(false);
                str14 = str3;
                G0(this, linearLayoutR12, o.a.f("settings_language", "Language"), textViewZ1112, c1VarB.a(), this.c, new l1(this, 10));
                C0(linearLayoutR12, this);
                if (W()) {
                    z3 = false;
                } else {
                    z3 = false;
                }
                if (z3) {
                    strF = o.a.f("settings_bg_ok", "Notifications & unrestricted battery enabled");
                } else {
                    strF = o.a.f("settings_bg_need", "Tap to allow background execution");
                }
                TextView textViewZ1113 = Z(this, strF, 12, this.e);
                textViewZ1113.setSingleLine(false);
                String strF113 = o.a.f("settings_bg_running", "Background Running");
                if (z3) {
                    str15 = "settings_allowed";
                    str16 = "Allowed";
                } else {
                    str15 = "settings_required";
                    str16 = "Required";
                }
                String strF114 = o.a.f(str15, str16);
                if (z3) {
                    iRgb = Color.rgb(52, 227, 154);
                } else {
                    iRgb = Color.rgb(255, 180, 90);
                }
                G0(this, linearLayoutR12, strF113, textViewZ1113, strF114, iRgb, new l1(this, 11));
                C0(linearLayoutR12, this);
                int length4 = P().length();
                if (jSONObjectC == null) {
                    iRgb2 = Color.rgb(56, 217, 255);
                } else {
                    iRgb2 = Color.rgb(56, 217, 255);
                }
                linearLayoutB = m0.b(this, 0, 16);
                linearLayoutB.setPadding(B(12), B(11), B(10), B(11));
                str17 = str10;
                GradientDrawable gradientDrawable7 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.argb(44, 56, 217, 255), Color.argb(32, 132, 104, 170)});
                gradientDrawable7.setCornerRadius(B(14));
                gradientDrawable7.setStroke(B(1), Color.argb(120, Color.red(iRgb2), Color.green(iRgb2), Color.blue(iRgb2)));
                linearLayoutB.setBackground(gradientDrawable7);
                linearLayoutB.setClickable(true);
                linearLayoutB.setFocusable(true);
                linearLayoutB.setOnClickListener(new w1(this, 7));
                k(linearLayoutB);
                TextView textViewY110 = Y(String.valueOf(length4), 13, i7, true);
                textViewY110.setGravity(17);
                GradientDrawable gradientDrawable8 = new GradientDrawable();
                gradientDrawable8.setCornerRadius(B(10));
                gradientDrawable8.setColor(iRgb2);
                textViewY110.setBackground(gradientDrawable8);
                textViewY110.setPadding(B(9), B(5), B(9), B(5));
                LinearLayout.LayoutParams layoutParams122 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams122.setMarginEnd(B(10));
                linearLayoutB.addView(textViewY110, layoutParams122);
                LinearLayout linearLayoutW10 = w();
                linearLayoutW10.addView(Y(o.a.f("settings_manage_guilds", "Manage Guilds"), 16, i2, true));
                if (jSONObjectC != null) {
                    if (jSONObjectC.optBoolean("invalid", false)) {
                        str20 = " · INVALID";
                    } else if (jSONObjectC.optBoolean("rejoin_pending", false)) {
                        str20 = " · RE-JOIN NEEDED";
                    } else {
                        str20 = str13;
                    }
                    str18 = str17;
                    str19 = str14;
                    strF2 = jSONObjectC.optString(str2, "Guild") + " (" + jSONObjectC.optString(str19, str18) + ")" + str20;
                    if (strF2 == null) {
                    }
                    if (jSONObjectC != null) {
                        i8 = 1;
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            iRgb3 = Color.rgb(255, 140, 155);
                        }
                        TextView textViewZ1114 = Z(this, strF2, 12, iRgb3);
                        textViewZ1114.setMaxLines(i8);
                        textViewZ1114.setEllipsize(TextUtils.TruncateAt.END);
                        linearLayoutW10.addView(textViewZ1114);
                        LinearLayout.LayoutParams layoutParams1111111117 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams1111111117.setMarginEnd(B(8));
                        linearLayoutB.addView(linearLayoutW10, layoutParams1111111117);
                        if (jSONObjectC != null) {
                            String strOptString110 = jSONObjectC.optString(str19, str18);
                            a1.d(strOptString110);
                            TextView textViewY111 = Y(strOptString110, 11, i7, true);
                            textViewY111.setBackground(p(J0(strOptString110), 7));
                            textViewY111.setPadding(B(7), B(3), B(7), B(3));
                            LinearLayout.LayoutParams layoutParams1111111118 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams1111111118.setMarginEnd(B(8));
                            linearLayoutB.addView(textViewY111, layoutParams1111111118);
                        }
                        linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                        LinearLayout.LayoutParams layoutParams1111111119 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams1111111119.topMargin = B(8);
                        layoutParams1111111119.bottomMargin = B(8);
                        linearLayoutR12.addView(linearLayoutB, layoutParams1111111119);
                        C0(linearLayoutR12, this);
                        if (e0()) {
                            strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                        } else {
                            strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                        }
                        TextView textViewZ1115 = Z(this, strF3, 12, this.e);
                        textViewZ1115.setSingleLine(false);
                        String strF115 = o.a.f("settings_modules", "Modules & RAM Engine");
                        if (e0()) {
                            strF4 = "100% RAM";
                        } else {
                            strF4 = o.a.f("settings_setup", "Setup");
                        }
                        String str214 = strF4;
                        if (e0()) {
                            iRgb4 = Color.rgb(52, 227, 154);
                        } else {
                            iRgb4 = Color.rgb(255, 180, 90);
                        }
                        G0(this, linearLayoutR12, strF115, textViewZ1115, str214, iRgb4, new l1(this, 12));
                        F(J(), 6);
                        LinearLayout linearLayout11113 = new LinearLayout(this);
                        linearLayout11113.setOrientation(0);
                        Button buttonR114 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                        Button buttonR115 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                        LinearLayout.LayoutParams layoutParams11111111110 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams11111111110.setMarginEnd(B(8));
                        linearLayout11113.addView(buttonR114, layoutParams11111111110);
                        linearLayout11113.addView(buttonR115, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ11114 = J();
                        LinearLayout.LayoutParams layoutParams11111111111 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams11111111111.bottomMargin = B(10);
                        linearLayoutJ11114.addView(linearLayout11113, layoutParams11111111111);
                        LinearLayout linearLayout11114 = new LinearLayout(this);
                        linearLayout11114.setOrientation(0);
                        linearLayout11114.setGravity(17);
                        linearLayout11114.setBackground(M(Color.rgb(56, 217, 255), 12));
                        linearLayout11114.setPadding(B(14), B(12), B(14), B(12));
                        linearLayout11114.setClickable(true);
                        linearLayout11114.setFocusable(true);
                        linearLayout11114.setOnClickListener(new w1(this, 8));
                        k(linearLayout11114);
                        ImageView imageView13 = new ImageView(this);
                        imageView13.setImageResource(R.drawable.ic_telegram);
                        LinearLayout.LayoutParams layoutParams11111111112 = new LinearLayout.LayoutParams(B(20), B(20));
                        layoutParams11111111112.setMarginEnd(B(10));
                        linearLayout11114.addView(imageView13, layoutParams11111111112);
                        linearLayout11114.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                        LinearLayout linearLayoutJ11115 = J();
                        LinearLayout.LayoutParams layoutParams11111111113 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams11111111113.bottomMargin = B(10);
                        linearLayoutJ11115.addView(linearLayout11114, layoutParams11111111113);
                        LinearLayout linearLayout11115 = new LinearLayout(this);
                        linearLayout11115.setOrientation(0);
                        LinearLayout linearLayoutF114 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                        LinearLayout linearLayoutF115 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                        LinearLayout.LayoutParams layoutParams2118 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams2118.setMarginEnd(B(10));
                        linearLayout11115.addView(linearLayoutF114, layoutParams2118);
                        linearLayout11115.addView(linearLayoutF115, new LinearLayout.LayoutParams(0, -2, 1.0f));
                        LinearLayout linearLayoutJ11116 = J();
                        LinearLayout.LayoutParams layoutParams2119 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams2119.bottomMargin = B(12);
                        linearLayoutJ11116.addView(linearLayout11115, layoutParams2119);
                        Button buttonB111 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                        buttonB111.setTextColor(Color.rgb(255, 130, 130));
                        buttonB111.setBackground(N0(Color.rgb(215, 70, 95), 12));
                        u();
                        t(false);
                        e(J());
                        return;
                    }
                    i8 = 1;
                    iRgb3 = i114;
                    TextView textViewZ1116 = Z(this, strF2, 12, iRgb3);
                    textViewZ1116.setMaxLines(i8);
                    textViewZ1116.setEllipsize(TextUtils.TruncateAt.END);
                    linearLayoutW10.addView(textViewZ1116);
                    LinearLayout.LayoutParams layoutParams11111111114 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams11111111114.setMarginEnd(B(8));
                    linearLayoutB.addView(linearLayoutW10, layoutParams11111111114);
                    if (jSONObjectC != null) {
                        String strOptString111 = jSONObjectC.optString(str19, str18);
                        a1.d(strOptString111);
                        TextView textViewY112 = Y(strOptString111, 11, i7, true);
                        textViewY112.setBackground(p(J0(strOptString111), 7));
                        textViewY112.setPadding(B(7), B(3), B(7), B(3));
                        LinearLayout.LayoutParams layoutParams11111111115 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams11111111115.setMarginEnd(B(8));
                        linearLayoutB.addView(textViewY112, layoutParams11111111115);
                    }
                    linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                    LinearLayout.LayoutParams layoutParams11111111116 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams11111111116.topMargin = B(8);
                    layoutParams11111111116.bottomMargin = B(8);
                    linearLayoutR12.addView(linearLayoutB, layoutParams11111111116);
                    C0(linearLayoutR12, this);
                    if (e0()) {
                        strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                    } else {
                        strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                    }
                    TextView textViewZ1117 = Z(this, strF3, 12, this.e);
                    textViewZ1117.setSingleLine(false);
                    String strF116 = o.a.f("settings_modules", "Modules & RAM Engine");
                    if (e0()) {
                        strF4 = "100% RAM";
                    } else {
                        strF4 = o.a.f("settings_setup", "Setup");
                    }
                    String str215 = strF4;
                    if (e0()) {
                        iRgb4 = Color.rgb(52, 227, 154);
                    } else {
                        iRgb4 = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR12, strF116, textViewZ1117, str215, iRgb4, new l1(this, 12));
                    F(J(), 6);
                    LinearLayout linearLayout11116 = new LinearLayout(this);
                    linearLayout11116.setOrientation(0);
                    Button buttonR116 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                    Button buttonR117 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                    LinearLayout.LayoutParams layoutParams11111111117 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams11111111117.setMarginEnd(B(8));
                    linearLayout11116.addView(buttonR116, layoutParams11111111117);
                    linearLayout11116.addView(buttonR117, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ11117 = J();
                    LinearLayout.LayoutParams layoutParams11111111118 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams11111111118.bottomMargin = B(10);
                    linearLayoutJ11117.addView(linearLayout11116, layoutParams11111111118);
                    LinearLayout linearLayout11117 = new LinearLayout(this);
                    linearLayout11117.setOrientation(0);
                    linearLayout11117.setGravity(17);
                    linearLayout11117.setBackground(M(Color.rgb(56, 217, 255), 12));
                    linearLayout11117.setPadding(B(14), B(12), B(14), B(12));
                    linearLayout11117.setClickable(true);
                    linearLayout11117.setFocusable(true);
                    linearLayout11117.setOnClickListener(new w1(this, 8));
                    k(linearLayout11117);
                    ImageView imageView14 = new ImageView(this);
                    imageView14.setImageResource(R.drawable.ic_telegram);
                    LinearLayout.LayoutParams layoutParams11111111119 = new LinearLayout.LayoutParams(B(20), B(20));
                    layoutParams11111111119.setMarginEnd(B(10));
                    linearLayout11117.addView(imageView14, layoutParams11111111119);
                    linearLayout11117.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                    LinearLayout linearLayoutJ11118 = J();
                    LinearLayout.LayoutParams layoutParams111111111110 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams111111111110.bottomMargin = B(10);
                    linearLayoutJ11118.addView(linearLayout11117, layoutParams111111111110);
                    LinearLayout linearLayout11118 = new LinearLayout(this);
                    linearLayout11118.setOrientation(0);
                    LinearLayout linearLayoutF116 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                    LinearLayout linearLayoutF117 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                    LinearLayout.LayoutParams layoutParams21110 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams21110.setMarginEnd(B(10));
                    linearLayout11118.addView(linearLayoutF116, layoutParams21110);
                    linearLayout11118.addView(linearLayoutF117, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ11119 = J();
                    LinearLayout.LayoutParams layoutParams21111 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams21111.bottomMargin = B(12);
                    linearLayoutJ11119.addView(linearLayout11118, layoutParams21111);
                    Button buttonB112 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                    buttonB112.setTextColor(Color.rgb(255, 130, 130));
                    buttonB112.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    u();
                    t(false);
                    e(J());
                    return;
                }
                str18 = str17;
                str19 = str14;
                strF2 = o.a.f("settings_no_guild", "No guild selected");
                if (jSONObjectC != null) {
                    i8 = 1;
                    if (jSONObjectC.optBoolean("invalid", false)) {
                        iRgb3 = Color.rgb(255, 140, 155);
                    }
                    TextView textViewZ1118 = Z(this, strF2, 12, iRgb3);
                    textViewZ1118.setMaxLines(i8);
                    textViewZ1118.setEllipsize(TextUtils.TruncateAt.END);
                    linearLayoutW10.addView(textViewZ1118);
                    LinearLayout.LayoutParams layoutParams111111111111 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams111111111111.setMarginEnd(B(8));
                    linearLayoutB.addView(linearLayoutW10, layoutParams111111111111);
                    if (jSONObjectC != null) {
                        String strOptString112 = jSONObjectC.optString(str19, str18);
                        a1.d(strOptString112);
                        TextView textViewY113 = Y(strOptString112, 11, i7, true);
                        textViewY113.setBackground(p(J0(strOptString112), 7));
                        textViewY113.setPadding(B(7), B(3), B(7), B(3));
                        LinearLayout.LayoutParams layoutParams111111111112 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams111111111112.setMarginEnd(B(8));
                        linearLayoutB.addView(textViewY113, layoutParams111111111112);
                    }
                    linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                    LinearLayout.LayoutParams layoutParams111111111113 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams111111111113.topMargin = B(8);
                    layoutParams111111111113.bottomMargin = B(8);
                    linearLayoutR12.addView(linearLayoutB, layoutParams111111111113);
                    C0(linearLayoutR12, this);
                    if (e0()) {
                        strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                    } else {
                        strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                    }
                    TextView textViewZ1119 = Z(this, strF3, 12, this.e);
                    textViewZ1119.setSingleLine(false);
                    String strF117 = o.a.f("settings_modules", "Modules & RAM Engine");
                    if (e0()) {
                        strF4 = "100% RAM";
                    } else {
                        strF4 = o.a.f("settings_setup", "Setup");
                    }
                    String str216 = strF4;
                    if (e0()) {
                        iRgb4 = Color.rgb(52, 227, 154);
                    } else {
                        iRgb4 = Color.rgb(255, 180, 90);
                    }
                    G0(this, linearLayoutR12, strF117, textViewZ1119, str216, iRgb4, new l1(this, 12));
                    F(J(), 6);
                    LinearLayout linearLayout11119 = new LinearLayout(this);
                    linearLayout11119.setOrientation(0);
                    Button buttonR118 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                    Button buttonR119 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                    LinearLayout.LayoutParams layoutParams111111111114 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams111111111114.setMarginEnd(B(8));
                    linearLayout11119.addView(buttonR118, layoutParams111111111114);
                    linearLayout11119.addView(buttonR119, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ111110 = J();
                    LinearLayout.LayoutParams layoutParams111111111115 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams111111111115.bottomMargin = B(10);
                    linearLayoutJ111110.addView(linearLayout11119, layoutParams111111111115);
                    LinearLayout linearLayout111110 = new LinearLayout(this);
                    linearLayout111110.setOrientation(0);
                    linearLayout111110.setGravity(17);
                    linearLayout111110.setBackground(M(Color.rgb(56, 217, 255), 12));
                    linearLayout111110.setPadding(B(14), B(12), B(14), B(12));
                    linearLayout111110.setClickable(true);
                    linearLayout111110.setFocusable(true);
                    linearLayout111110.setOnClickListener(new w1(this, 8));
                    k(linearLayout111110);
                    ImageView imageView15 = new ImageView(this);
                    imageView15.setImageResource(R.drawable.ic_telegram);
                    LinearLayout.LayoutParams layoutParams111111111116 = new LinearLayout.LayoutParams(B(20), B(20));
                    layoutParams111111111116.setMarginEnd(B(10));
                    linearLayout111110.addView(imageView15, layoutParams111111111116);
                    linearLayout111110.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                    LinearLayout linearLayoutJ111111 = J();
                    LinearLayout.LayoutParams layoutParams111111111117 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams111111111117.bottomMargin = B(10);
                    linearLayoutJ111111.addView(linearLayout111110, layoutParams111111111117);
                    LinearLayout linearLayout111111 = new LinearLayout(this);
                    linearLayout111111.setOrientation(0);
                    LinearLayout linearLayoutF118 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                    LinearLayout linearLayoutF119 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                    LinearLayout.LayoutParams layoutParams21112 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams21112.setMarginEnd(B(10));
                    linearLayout111111.addView(linearLayoutF118, layoutParams21112);
                    linearLayout111111.addView(linearLayoutF119, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    LinearLayout linearLayoutJ111112 = J();
                    LinearLayout.LayoutParams layoutParams21113 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams21113.bottomMargin = B(12);
                    linearLayoutJ111112.addView(linearLayout111111, layoutParams21113);
                    Button buttonB113 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                    buttonB113.setTextColor(Color.rgb(255, 130, 130));
                    buttonB113.setBackground(N0(Color.rgb(215, 70, 95), 12));
                    u();
                    t(false);
                    e(J());
                    return;
                }
                i8 = 1;
                iRgb3 = i114;
                TextView textViewZ11110 = Z(this, strF2, 12, iRgb3);
                textViewZ11110.setMaxLines(i8);
                textViewZ11110.setEllipsize(TextUtils.TruncateAt.END);
                linearLayoutW10.addView(textViewZ11110);
                LinearLayout.LayoutParams layoutParams111111111118 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams111111111118.setMarginEnd(B(8));
                linearLayoutB.addView(linearLayoutW10, layoutParams111111111118);
                if (jSONObjectC != null) {
                    String strOptString113 = jSONObjectC.optString(str19, str18);
                    a1.d(strOptString113);
                    TextView textViewY114 = Y(strOptString113, 11, i7, true);
                    textViewY114.setBackground(p(J0(strOptString113), 7));
                    textViewY114.setPadding(B(7), B(3), B(7), B(3));
                    LinearLayout.LayoutParams layoutParams111111111119 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams111111111119.setMarginEnd(B(8));
                    linearLayoutB.addView(textViewY114, layoutParams111111111119);
                }
                linearLayoutB.addView(z0(iRgb2, 641260031, -2009540097, 32));
                LinearLayout.LayoutParams layoutParams1111111111110 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams1111111111110.topMargin = B(8);
                layoutParams1111111111110.bottomMargin = B(8);
                linearLayoutR12.addView(linearLayoutB, layoutParams1111111111110);
                C0(linearLayoutR12, this);
                if (e0()) {
                    strF3 = o.a.f("settings_mod_ok", "All pip packages installed · Engine 100% in RAM");
                } else {
                    strF3 = o.a.f("settings_mod_need", "Tap to install Python modules on device");
                }
                TextView textViewZ11111 = Z(this, strF3, 12, this.e);
                textViewZ11111.setSingleLine(false);
                String strF118 = o.a.f("settings_modules", "Modules & RAM Engine");
                if (e0()) {
                    strF4 = "100% RAM";
                } else {
                    strF4 = o.a.f("settings_setup", "Setup");
                }
                String str217 = strF4;
                if (e0()) {
                    iRgb4 = Color.rgb(52, 227, 154);
                } else {
                    iRgb4 = Color.rgb(255, 180, 90);
                }
                G0(this, linearLayoutR12, strF118, textViewZ11111, str217, iRgb4, new l1(this, 12));
                F(J(), 6);
                LinearLayout linearLayout111112 = new LinearLayout(this);
                linearLayout111112.setOrientation(0);
                Button buttonR1110 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.5f, 12, 42, 9, new l1(this, 13));
                Button buttonR1111 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.5f, 12, 42, 9, new l1(this, 14));
                LinearLayout.LayoutParams layoutParams1111111111111 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams1111111111111.setMarginEnd(B(8));
                linearLayout111112.addView(buttonR1110, layoutParams1111111111111);
                linearLayout111112.addView(buttonR1111, new LinearLayout.LayoutParams(0, -2, 1.0f));
                LinearLayout linearLayoutJ111113 = J();
                LinearLayout.LayoutParams layoutParams1111111111112 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams1111111111112.bottomMargin = B(10);
                linearLayoutJ111113.addView(linearLayout111112, layoutParams1111111111112);
                LinearLayout linearLayout111113 = new LinearLayout(this);
                linearLayout111113.setOrientation(0);
                linearLayout111113.setGravity(17);
                linearLayout111113.setBackground(M(Color.rgb(56, 217, 255), 12));
                linearLayout111113.setPadding(B(14), B(12), B(14), B(12));
                linearLayout111113.setClickable(true);
                linearLayout111113.setFocusable(true);
                linearLayout111113.setOnClickListener(new w1(this, 8));
                k(linearLayout111113);
                ImageView imageView16 = new ImageView(this);
                imageView16.setImageResource(R.drawable.ic_telegram);
                LinearLayout.LayoutParams layoutParams1111111111113 = new LinearLayout.LayoutParams(B(20), B(20));
                layoutParams1111111111113.setMarginEnd(B(10));
                linearLayout111113.addView(imageView16, layoutParams1111111111113);
                linearLayout111113.addView(Y(o.a.f("gate_tg_join", "Join Telegram Channel"), 15, Color.rgb(56, 217, 255), true));
                LinearLayout linearLayoutJ111114 = J();
                LinearLayout.LayoutParams layoutParams1111111111114 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams1111111111114.bottomMargin = B(10);
                linearLayoutJ111114.addView(linearLayout111113, layoutParams1111111111114);
                LinearLayout linearLayout111114 = new LinearLayout(this);
                linearLayout111114.setOrientation(0);
                LinearLayout linearLayoutF1110 = F0(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 15));
                LinearLayout linearLayoutF1111 = F0(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 16));
                LinearLayout.LayoutParams layoutParams21114 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams21114.setMarginEnd(B(10));
                linearLayout111114.addView(linearLayoutF1110, layoutParams21114);
                linearLayout111114.addView(linearLayoutF1111, new LinearLayout.LayoutParams(0, -2, 1.0f));
                LinearLayout linearLayoutJ111115 = J();
                LinearLayout.LayoutParams layoutParams21115 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams21115.bottomMargin = B(12);
                linearLayoutJ111115.addView(linearLayout111114, layoutParams21115);
                Button buttonB114 = b(this, J(), o.a.f("settings_logout", "Logout"), new l1(this, 17));
                buttonB114.setTextColor(Color.rgb(255, 130, 130));
                buttonB114.setBackground(N0(Color.rgb(215, 70, 95), 12));
                u();
                t(false);
                e(J());
                return;
        }
    }

    public final void C() {
        if (R() || Build.VERSION.SDK_INT < 33) {
            return;
        }
        requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2002);
    }

    public final EditText D(LinearLayout linearLayout, String str, int i) {
        EditText editText = new EditText(this);
        editText.setSingleLine(true);
        editText.setInputType(i);
        editText.setHint(str);
        editText.setTextSize(16.0f);
        editText.setTextColor(this.d);
        editText.setHintTextColor(this.e);
        GradientDrawable gradientDrawableP = p(this.a, 12);
        gradientDrawableP.setStroke(B(1), -10135693);
        editText.setBackground(gradientDrawableP);
        editText.setPadding(B(14), 0, B(12), 0);
        linearLayout.addView(editText, -1, B(50));
        F(linearLayout, 8);
        return editText;
    }

    public final void F(LinearLayout linearLayout, int i) {
        linearLayout.addView(new View(this), 1, B(i));
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0059  */
    public final void G() {
        String str;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        SecureRuntime.checkIntegrity(applicationContext);
        this.l = false;
        p0();
        String strAppTitle = SecureRuntime.appTitle(this);
        o.a aVar = o.a.a;
        l(strAppTitle, o.a.f("workspace_access", "Workspace Access"), true);
        final SharedPreferences sharedPreferences = getSharedPreferences("SavePref", 0);
        boolean z = sharedPreferences.getBoolean("Remember", true);
        if (z) {
            String string = sharedPreferences.getString("Key", "");
            String string2 = string != null ? e6.F(string).toString() : null;
            if (string2 == null) {
                str = "";
            } else {
                str = string2;
            }
        } else {
            str = "";
        }
        if (!z && sharedPreferences.contains("Key")) {
            sharedPreferences.edit().remove("Key").apply();
        }
        LinearLayout linearLayoutR = r();
        a0(linearLayoutR, o.a.f("gate_kicker", "LICENSE AUTHORIZATION"), 12, this.c, true);
        a0(linearLayoutR, o.a.f("gate_title", "Enter your access key"), 24, this.d, true);
        a0(linearLayoutR, o.a.f("gate_sub", "Authorize your device to unlock the bot engine."), 13, this.e, false);
        F(linearLayoutR, 10);
        m4 m4Var = new m4();
        final LinearLayout linearLayoutB = m0.b(this, 0, 16);
        GradientDrawable gradientDrawableP = p(this.a, 14);
        gradientDrawableP.setStroke(B(1), -10135693);
        linearLayoutB.setBackground(gradientDrawableP);
        linearLayoutB.setPaddingRelative(B(14), B(4), B(8), B(4));
        final EditText editText = new EditText(this);
        editText.setSingleLine(true);
        editText.setHint(o.a.f("gate_key_hint", "ENTER KEY"));
        editText.setTextSize(15.0f);
        editText.setTextDirection(3);
        editText.setTextAlignment(5);
        editText.setTextColor(this.d);
        editText.setHintTextColor(this.e);
        editText.setBackground(null);
        editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
        editText.setPaddingRelative(0, B(10), B(8), B(10));
        if (str.length() > 0) {
            editText.setText(str);
        }
        this.i0 = editText;
        linearLayoutB.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView = new TextView(this);
        textView.setText(o.a.f("gate_show", "Show"));
        textView.setTextSize(12.0f);
        Typeface typeface = Typeface.DEFAULT_BOLD;
        textView.setTypeface(typeface);
        textView.setGravity(17);
        textView.setTextColor(this.e);
        textView.setBackground(p(this.b, 10));
        textView.setPadding(B(10), B(8), B(10), B(8));
        textView.setOnClickListener(new a2(m4Var, editText, textView, this));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginEnd(B(6));
        linearLayoutB.addView(textView, layoutParams);
        TextView textView2 = new TextView(this);
        textView2.setText(o.a.f("gate_paste", "Paste"));
        textView2.setTextSize(13.0f);
        textView2.setTypeface(typeface);
        textView2.setTextColor(this.a);
        textView2.setBackground(N(10));
        textView2.setPadding(B(12), B(8), B(12), B(8));
        textView2.setOnClickListener(new f1(this, editText, linearLayoutB, 6));
        textView2.setOnTouchListener(new s0(1));
        linearLayoutB.addView(textView2, new LinearLayout.LayoutParams(-2, -2));
        linearLayoutR.addView(linearLayoutB, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutR, 8);
        final CheckBox checkBox = new CheckBox(this);
        checkBox.setText(o.a.f("gate_remember", "Remember key on this device"));
        checkBox.setChecked(z);
        checkBox.setTextColor(this.e);
        checkBox.setTextSize(13.0f);
        checkBox.setButtonTintList(ColorStateList.valueOf(this.c));
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: o.t3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                boolean z3 = MainActivity.z0;
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                editorEdit.putBoolean("Remember", z2);
                if (!z2) {
                    editorEdit.remove("Key");
                }
                editorEdit.apply();
            }
        });
        linearLayoutR.addView(checkBox, new LinearLayout.LayoutParams(-2, -2));
        F(linearLayoutR, 8);
        final TextView textViewY = Y(o.a.f("gate_awaiting", "Awaiting authorization..."), 12, this.e, false);
        textViewY.setGravity(17);
        textViewY.setTextAlignment(4);
        textViewY.setSingleLine(false);
        final p4 p4Var = new p4();
        p4Var.a = a(linearLayoutR, o.a.f("gate_unlock_btn", "UNLOCK ACCESS"), true, new s3(editText, linearLayoutB, this, textViewY, checkBox, sharedPreferences, p4Var));
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: o.u3
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView3, int i, KeyEvent keyEvent) {
                MainActivity.H(editText, linearLayoutB, this, textViewY, checkBox, sharedPreferences, p4Var);
                return true;
            }
        });
        View viewR0 = r0(o.a.f("gate_get_key_btn", "GET ACCESS KEY"), 14.0f, 14, 44, 10, new l1(this, 20));
        linearLayoutR.addView(viewR0, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutR, 8);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        Button buttonR0 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.0f, 12, 40, 8, new l1(this, 21));
        Button buttonR1 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.0f, 12, 40, 8, new l1(this, 22));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.setMarginEnd(B(8));
        linearLayout.addView(buttonR0, layoutParams2);
        linearLayout.addView(buttonR1, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayoutR.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutR, 8);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        LinearLayout linearLayoutI = I(this, o.a.f("gate_admin", "Admin"), SecureRuntime.tgContact2Label(this), new l1(this, 23));
        LinearLayout linearLayoutI2 = I(this, o.a.f("gate_developer", "Developer"), SecureRuntime.tgContact1Label(this), new l1(this, 24));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.setMarginEnd(B(8));
        linearLayout2.addView(linearLayoutI, layoutParams3);
        linearLayout2.addView(linearLayoutI2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayoutR.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutR, 10);
        linearLayoutR.addView(textViewY, new LinearLayout.LayoutParams(-1, -2));
        e(J());
        if (C0) {
            editText.setEnabled(false);
            Object obj = p4Var.a;
            if (obj == null) {
                a1.m("authBtn");
                throw null;
            }
            ((Button) obj).setEnabled(false);
            viewR0.setEnabled(false);
            Q0(D0);
            return;
        }
        if (A0) {
            editText.setEnabled(false);
            Object obj2 = p4Var.a;
            if (obj2 == null) {
                a1.m("authBtn");
                throw null;
            }
            ((Button) obj2).setEnabled(false);
            viewR0.setEnabled(false);
            linearLayoutI.setEnabled(false);
            linearLayoutI2.setEnabled(false);
            Z0(B0);
        }
    }

    public final LayerDrawable I0(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-13293492, -14542540});
        gradientDrawable.setCornerRadius(B(i2));
        gradientDrawable.setStroke(B(1), i);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, a1(i2, 30, 5)});
        int iB = B(1);
        int iB2 = B(1);
        int iB3 = B(1);
        int iB4 = B(8);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        return layerDrawable;
    }

    public final LinearLayout J() {
        LinearLayout linearLayout = this.j;
        if (linearLayout != null) {
            return linearLayout;
        }
        a1.m("body");
        throw null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x003c, code lost:
    
        if (r3.equals("VN") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0046, code lost:
    
        if (r3.equals("US") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0050, code lost:
    
        if (r3.equals("TH") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0059, code lost:
    
        if (r3.equals("SG") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0062, code lost:
    
        if (r3.equals("PH") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x006b, code lost:
    
        if (r3.equals("NA") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0074, code lost:
    
        if (r3.equals("MY") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x009c, code lost:
    
        if (r3.equals("BR") == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:?, code lost:
    
        return android.graphics.Color.rgb(120, 230, 200);
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:?, code lost:
    
        return android.graphics.Color.rgb(255, 195, 110);
     */
    /* JADX WARN: Code restructure failed: missing block: B:6:0x0024, code lost:
    
        if (r3.equals("SAC") == false) goto L44;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final int J0(java.lang.String r3) {
        /*
            Method dump skipped, instruction units count: 244
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: studio.guild.preview.MainActivity.J0(java.lang.String):int");
    }

    public final SharedPreferences K() {
        return (SharedPreferences) this.f.a();
    }

    public final String K0(String str) {
        String upperCase = e6.F(str).toString().toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        return L0(upperCase) + " (" + upperCase + ")";
    }

    public final LinearLayout L() {
        LinearLayout linearLayout = this.i;
        if (linearLayout != null) {
            return linearLayout;
        }
        a1.m("root");
        throw null;
    }

    public final String L0(String str) {
        Object next;
        String str2;
        String upperCase = e6.F(str).toString().toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        Iterator it = this.j0.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!a1.b(((j4) next).a, upperCase));
        j4 j4Var = (j4) next;
        return (j4Var == null || (str2 = (String) j4Var.b) == null) ? upperCase : str2;
    }

    public final LayerDrawable M(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-12702116, -14148035, -15134167});
        gradientDrawable.setCornerRadius(B(i2));
        gradientDrawable.setStroke(B(1), i);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, a1(i2, 36, 6)});
        int iB = B(1);
        int iB2 = B(1);
        int iB3 = B(1);
        int iB4 = B(8);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        return layerDrawable;
    }

    public final void M0(int i) {
        this.D = i;
        n0 n0Var = n0.a;
        n0.l = i;
    }

    public final LayerDrawable N(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-5683, this.c, -1931185});
        gradientDrawable.setCornerRadius(B(i));
        gradientDrawable.setStroke(B(1), -1191185438);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, a1(i, 82, 18)});
        int iB = B(1);
        int iB2 = B(1);
        int iB3 = B(1);
        int iB4 = B(12);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        return layerDrawable;
    }

    public final LayerDrawable N0(int i, int i2) {
        int iM = m(-13884862, i, 0.2f);
        int iM2 = m(-14805455, i, 0.08f);
        int iArgb = Color.argb(175, Color.red(i), Color.green(i), Color.blue(i));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{iM, iM2, -15462623});
        gradientDrawable.setCornerRadius(B(i2));
        gradientDrawable.setStroke(B(1), iArgb);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, a1(i2, 40, 7)});
        int iB = B(1);
        int iB2 = B(1);
        int iB3 = B(1);
        int iB4 = B(8);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        return layerDrawable;
    }

    public final LayerDrawable O() {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.rgb(212, 54, 82), Color.rgb(245, 92, 118)});
        gradientDrawable.setCornerRadius(B(12));
        gradientDrawable.setStroke(B(1), -1996504370);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, a1(12, 58, 8)});
        int iB = B(1);
        int iB2 = B(1);
        int iB3 = B(1);
        int iB4 = B(12);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        return layerDrawable;
    }

    public final void O0(boolean z) {
        String str;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        AlertDialog alertDialog = this.g0;
        if (alertDialog == null || !alertDialog.isShowing()) {
            AlertDialog alertDialog2 = this.h0;
            if ((alertDialog2 == null || !alertDialog2.isShowing()) && !W()) {
                this.Z = true;
                LinearLayout linearLayoutW = w();
                linearLayoutW.setBackground(M(-8099670, 22));
                o0(linearLayoutW, 20);
                linearLayoutW.setElevation(B(10));
                if (z) {
                    o.a aVar = o.a.a;
                    str = "perm_step2_kicker";
                } else {
                    o.a aVar2 = o.a.a;
                    str = "perm_bg_kicker";
                }
                a0(linearLayoutW, o.a.f(str, str), 12, this.c, true);
                o.a aVar3 = o.a.a;
                a0(linearLayoutW, o.a.f("perm_bg_title", "perm_bg_title"), 20, this.d, true);
                F(linearLayoutW, 8);
                a0(linearLayoutW, o.a.f("perm_bg_desc", "perm_bg_desc"), 14, this.e, false);
                F(linearLayoutW, 6);
                a0(linearLayoutW, o.a.f("perm_bg_note", "perm_bg_note"), 12, this.d, false);
                F(linearLayoutW, 14);
                p4 p4Var = new p4();
                Button button = new Button(this);
                m0.c("perm_bg_btn", "perm_bg_btn", button, false, 15.0f);
                int i = this.a;
                button.setTextColor(i);
                button.setTypeface(Typeface.DEFAULT_BOLD);
                button.setBackground(N(12));
                button.setOnClickListener(new g1(p4Var, this, 7));
                linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, B(46)));
                F(linearLayoutW, 8);
                Button button2 = new Button(this);
                m0.c("btn_not_now", "btn_not_now", button2, false, 14.0f);
                button2.setTextColor(this.e);
                GradientDrawable gradientDrawableP = p(i, 12);
                gradientDrawableP.setStroke(B(1), -11451810);
                button2.setBackground(gradientDrawableP);
                button2.setOnClickListener(new m1(p4Var, 9));
                linearLayoutW.addView(button2, new LinearLayout.LayoutParams(-1, B(42)));
                p4Var.a = new AlertDialog.Builder(this).setView(linearLayoutW).create();
                i(linearLayoutW);
                Object obj = p4Var.a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj).setCanceledOnTouchOutside(false);
                Object obj2 = p4Var.a;
                if (obj2 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj2).setOnDismissListener(new j1(this, p4Var, 2));
                Object obj3 = p4Var.a;
                if (obj3 == null) {
                    a1.m("dialog");
                    throw null;
                }
                Window window = ((AlertDialog) obj3).getWindow();
                if (window != null) {
                    window.setBackgroundDrawableResource(android.R.color.transparent);
                }
                f(linearLayoutW);
                Object obj4 = p4Var.a;
                if (obj4 == null) {
                    a1.m("dialog");
                    throw null;
                }
                this.h0 = (AlertDialog) obj4;
                if (isFinishing() || isDestroyed()) {
                    return;
                }
                try {
                    Object obj5 = p4Var.a;
                    if (obj5 != null) {
                        ((AlertDialog) obj5).show();
                    } else {
                        a1.m("dialog");
                        throw null;
                    }
                } catch (Throwable unused) {
                }
            }
        }
    }

    public final boolean Q(JSONObject jSONObject) {
        if (jSONObject.optBoolean("version_expired", false)) {
            A0 = true;
            String strOptString = jSONObject.optString("update_redirect_url", "");
            a1.f("optString(...)", strOptString);
            String string = e6.F(strOptString).toString();
            if (string.length() > 0) {
                B0 = string;
            }
            z0 = false;
            n0 n0Var = n0.a;
            Context applicationContext = getApplicationContext();
            a1.f("getApplicationContext(...)", applicationContext);
            n0.i(applicationContext, null);
            boolean z = BotForegroundService.j;
            q6.b(this);
            G();
            Z0(B0);
            return true;
        }
        if (!jSONObject.optBoolean("key_revoked", false)) {
            if (!jSONObject.optBoolean("network_error", false)) {
                return false;
            }
            Toast.makeText(this, jSONObject.optString("error", "Verification failed: Key Server unreachable"), 1).show();
            return true;
        }
        z0 = false;
        n0 n0Var2 = n0.a;
        Context applicationContext2 = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext2);
        n0.i(applicationContext2, null);
        boolean z2 = BotForegroundService.j;
        q6.b(this);
        v();
        String strOptString2 = jSONObject.optString("auth_error", "Access key expired or invalid");
        Toast.makeText(this, strOptString2, 1).show();
        G();
        a1.d(strOptString2);
        T0(strOptString2);
        return true;
    }

    public final void Q0(String str) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        AlertDialog alertDialog = this.t0;
        if (alertDialog == null || !alertDialog.isShowing()) {
            LinearLayout linearLayoutW = w();
            linearLayoutW.setGravity(1);
            linearLayoutW.setBackground(M(Color.rgb(210, 48, 72), 22));
            o0(linearLayoutW, 22);
            a0(linearLayoutW, "ACCESS BLOCKED", 12, Color.rgb(255, 130, 145), true);
            F(linearLayoutW, 4);
            a0(linearLayoutW, "Device Permanently Banned", 21, this.d, true);
            F(linearLayoutW, 8);
            if (e6.z(str)) {
                str = "Security policy violation";
            }
            TextView textViewY = Y("This device failed hardware/signature integrity checks or violated policy.\n\nReason: " + ((Object) str), 13, this.e, false);
            textViewY.setSingleLine(false);
            textViewY.setGravity(17);
            linearLayoutW.addView(textViewY);
            F(linearLayoutW, 14);
            Button buttonA = a(linearLayoutW, "Contact Admin on Telegram", true, new l1(this, 4));
            F(linearLayoutW, 6);
            a(linearLayoutW, "Close App", false, new l1(this, 5));
            buttonA.setEnabled(true);
            AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayoutW).create();
            alertDialogCreate.setCancelable(false);
            alertDialogCreate.setCanceledOnTouchOutside(false);
            Window window = alertDialogCreate.getWindow();
            if (window != null) {
                window.setBackgroundDrawableResource(android.R.color.transparent);
                window.addFlags(2);
                window.setDimAmount(0.85f);
            }
            i(linearLayoutW);
            f(linearLayoutW);
            alertDialogCreate.setOnDismissListener(new e2(this, alertDialogCreate, 1));
            this.t0 = alertDialogCreate;
            try {
                alertDialogCreate.show();
            } catch (Throwable unused) {
            }
        }
    }

    public final boolean R() {
        return Build.VERSION.SDK_INT < 33 || checkSelfPermission("android.permission.POST_NOTIFICATIONS") == 0;
    }

    public final void R0(boolean z) {
        if (isFinishing() || isDestroyed() || !this.c0) {
            return;
        }
        if (z || !E0) {
            AlertDialog alertDialog = this.d0;
            int i = 1;
            if (alertDialog == null || !alertDialog.isShowing()) {
                AlertDialog alertDialog2 = this.s0;
                if (alertDialog2 == null || !alertDialog2.isShowing()) {
                    AlertDialog alertDialog3 = this.g0;
                    if (alertDialog3 == null || !alertDialog3.isShowing()) {
                        AlertDialog alertDialog4 = this.h0;
                        if (alertDialog4 == null || !alertDialog4.isShowing()) {
                            E0 = true;
                            LinearLayout linearLayoutW = w();
                            linearLayoutW.setBackground(M(-8099670, 22));
                            o0(linearLayoutW, 20);
                            int i2 = 10;
                            linearLayoutW.setElevation(B(10));
                            LinearLayout linearLayout = new LinearLayout(this);
                            linearLayout.setOrientation(0);
                            int i3 = 16;
                            linearLayout.setGravity(16);
                            o.a aVar = o.a.a;
                            linearLayout.addView(Y(o.a.f("dns_kicker", "dns_kicker"), 12, this.c, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                            TextView textViewY = Y(o.a.f("dns_optional", "dns_optional"), 9, this.c, true);
                            textViewY.setGravity(17);
                            textViewY.setBackground(p(587185029, 99));
                            textViewY.setPadding(B(9), B(4), B(9), B(4));
                            linearLayout.addView(textViewY);
                            linearLayoutW.addView(linearLayout);
                            F(linearLayoutW, 10);
                            linearLayoutW.addView(Y(o.a.f("dns_title", "dns_title"), 19, this.d, true));
                            F(linearLayoutW, 6);
                            linearLayoutW.addView(Y(o.a.f("dns_sub", "dns_sub"), 12, this.e, false));
                            F(linearLayoutW, 12);
                            LinearLayout linearLayoutW2 = w();
                            linearLayoutW2.addView(Y(o.a.f("dns_free_hdr", "dns_free_hdr"), 11, this.c, true));
                            int i4 = 8;
                            F(linearLayoutW2, 8);
                            for (p6 p6Var : this.r0) {
                                String str = (String) p6Var.a;
                                String str2 = p6Var.b;
                                boolean zBooleanValue = ((Boolean) p6Var.c).booleanValue();
                                LinearLayout linearLayoutB = m0.b(this, 0, i3);
                                GradientDrawable gradientDrawableP = p(this.a, 12);
                                gradientDrawableP.setStroke(B(i), zBooleanValue ? 1442823045 : -11451810);
                                linearLayoutB.setBackground(gradientDrawableP);
                                linearLayoutB.setPadding(B(i2), B(i4), B(i4), B(i4));
                                LinearLayout linearLayoutW3 = w();
                                LinearLayout linearLayoutB2 = m0.b(this, 0, i3);
                                linearLayoutB2.addView(Y(str, 12, this.d, true));
                                if (zBooleanValue) {
                                    o.a aVar2 = o.a.a;
                                    TextView textViewY2 = Y(o.a.f("dns_best", "dns_best"), 9, this.a, true);
                                    textViewY2.setBackground(p(this.c, 99));
                                    textViewY2.setPadding(B(6), B(2), B(6), B(2));
                                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                                    layoutParams.setMarginStart(B(6));
                                    linearLayoutB2.addView(textViewY2, layoutParams);
                                }
                                linearLayoutW3.addView(linearLayoutB2);
                                TextView textViewY3 = Y(str2, 12, this.c, false);
                                textViewY3.setTypeface(Typeface.MONOSPACE);
                                linearLayoutW3.addView(textViewY3);
                                linearLayoutB.addView(linearLayoutW3, new LinearLayout.LayoutParams(0, -2, 1.0f));
                                Button button = new Button(this);
                                o.a aVar3 = o.a.a;
                                m0.c("btn_copy", "btn_copy", button, false, 11.0f);
                                button.setTextColor(this.a);
                                button.setTypeface(Typeface.DEFAULT_BOLD);
                                button.setBackground(p(this.c, 10));
                                button.setMinWidth(0);
                                button.setMinimumWidth(0);
                                button.setPadding(B(8), 0, B(8), 0);
                                button.setOnClickListener(new c2(this, str2, 6));
                                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(B(66), B(38));
                                layoutParams2.setMarginStart(B(8));
                                linearLayoutB.addView(button, layoutParams2);
                                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                                layoutParams3.bottomMargin = B(7);
                                linearLayoutW2.addView(linearLayoutB, layoutParams3);
                                i4 = 8;
                                i = 1;
                                i2 = 10;
                                i3 = 16;
                            }
                            F(linearLayoutW2, i2);
                            o.a aVar4 = o.a.a;
                            linearLayoutW2.addView(Y(o.a.f("dns_howto_hdr", "dns_howto_hdr"), 11, this.c, true));
                            F(linearLayoutW2, 5);
                            Iterator it = m.t(o.a.f("dns_step1", "dns_step1"), o.a.f("dns_step2", "dns_step2"), o.a.f("dns_step3", "dns_step3"), o.a.f("dns_step4", "dns_step4")).iterator();
                            while (it.hasNext()) {
                                linearLayoutW2.addView(Y((String) it.next(), 12, this.e, false));
                                F(linearLayoutW2, 3);
                            }
                            o.a aVar5 = o.a.a;
                            linearLayoutW2.addView(Y(o.a.f("dns_brand_note", "dns_brand_note"), 11, this.e, false));
                            ScrollView scrollView = new ScrollView(this);
                            scrollView.setFillViewport(false);
                            scrollView.addView(linearLayoutW2, -1, -2);
                            linearLayoutW.addView(scrollView, new LinearLayout.LayoutParams(-1, -2));
                            F(linearLayoutW, 12);
                            a(linearLayoutW, o.a.f("dns_open_btn", "dns_open_btn"), true, new l1(this, 26));
                            Button buttonA = a(linearLayoutW, o.a.f("dns_skip_btn", "dns_skip_btn"), false, new l1(this, 27));
                            buttonA.setTextColor(this.e);
                            GradientDrawable gradientDrawableP2 = p(this.a, 12);
                            gradientDrawableP2.setStroke(B(1), -11451810);
                            buttonA.setBackground(gradientDrawableP2);
                            AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayoutW).create();
                            i(linearLayoutW);
                            alertDialogCreate.setCanceledOnTouchOutside(true);
                            alertDialogCreate.setOnDismissListener(new e2(this, alertDialogCreate, 3));
                            Window window = alertDialogCreate.getWindow();
                            if (window != null) {
                                window.setBackgroundDrawableResource(android.R.color.transparent);
                                window.addFlags(2);
                                window.setDimAmount(0.72f);
                            }
                            f(linearLayoutW);
                            this.d0 = alertDialogCreate;
                            if (!isFinishing() && !isDestroyed()) {
                                try {
                                    alertDialogCreate.show();
                                    Window window2 = alertDialogCreate.getWindow();
                                    if (window2 != null) {
                                        window2.setLayout((int) (getResources().getDisplayMetrics().widthPixels * 0.93f), -2);
                                    }
                                } catch (Throwable unused) {
                                }
                            }
                            scrollView.post(new l0(linearLayoutW2, (int) (getResources().getDisplayMetrics().heightPixels * 0.52f), scrollView, 3));
                        }
                    }
                }
            }
        }
    }

    public final FrameLayout S(int i, int i2, int i3, int i4, int i5, Function0 function0) {
        FrameLayout frameLayout = new FrameLayout(this);
        GradientDrawable gradientDrawableP = p(i3, 10);
        gradientDrawableP.setStroke(B(1), i4);
        frameLayout.setBackground(gradientDrawableP);
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(i);
        imageView.setColorFilter(i2);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(B(18), B(18), 17));
        frameLayout.setOnClickListener(new h1(function0, 2));
        frameLayout.setLayoutParams(new LinearLayout.LayoutParams(B(i5), B(i5)));
        return frameLayout;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x003e  */
    /* JADX WARN: Code duplicated, block: B:26:0x005a  */
    /* JADX WARN: Code duplicated, block: B:32:0x0075  */
    /* JADX WARN: Code duplicated, block: B:94:0x0067 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:96:0x0053 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x0087 A[SYNTHETIC] */
    public final void S0(String str, String str2) {
        JSONArray jSONArrayP;
        ArrayList arrayList;
        Iterator it;
        Iterator it2;
        Object next;
        JSONObject jSONObjectOptJSONObject;
        int i;
        String strOptString = str;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        AlertDialog alertDialog = this.p0;
        if (alertDialog == null || !alertDialog.isShowing()) {
            JSONObject jSONObjectC = c();
            if (jSONObjectC == null) {
                jSONArrayP = P();
                z0 z0VarP = a1.p(0, jSONArrayP.length());
                arrayList = new ArrayList();
                it = z0VarP.iterator();
                while (((y0) it).c) {
                    jSONObjectOptJSONObject = jSONArrayP.optJSONObject(((y0) it).a());
                    if (jSONObjectOptJSONObject != null) {
                        arrayList.add(jSONObjectOptJSONObject);
                    }
                }
                it2 = arrayList.iterator();
                do {
                    if (it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (!a1.b(((JSONObject) next).optString("guild_id"), strOptString));
                jSONObjectC = (JSONObject) next;
            } else {
                if (!e6.z(str) && !a1.b(jSONObjectC.optString("guild_id"), strOptString)) {
                    jSONObjectC = null;
                }
                if (jSONObjectC == null) {
                    jSONArrayP = P();
                    z0 z0VarP2 = a1.p(0, jSONArrayP.length());
                    arrayList = new ArrayList();
                    it = z0VarP2.iterator();
                    while (((y0) it).c) {
                        jSONObjectOptJSONObject = jSONArrayP.optJSONObject(((y0) it).a());
                        if (jSONObjectOptJSONObject != null) {
                            arrayList.add(jSONObjectOptJSONObject);
                        }
                    }
                    it2 = arrayList.iterator();
                    do {
                        if (it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                    } while (!a1.b(((JSONObject) next).optString("guild_id"), strOptString));
                    jSONObjectC = (JSONObject) next;
                }
            }
            JSONObject jSONObject = jSONObjectC;
            if (e6.z(str)) {
                strOptString = jSONObject != null ? jSONObject.optString("guild_id") : null;
                if (strOptString == null) {
                    strOptString = "";
                }
            }
            String str3 = strOptString;
            String str4 = e6.z(str3) ? "-" : str3;
            String string = e6.F(str3).toString();
            if (string.length() == 0) {
                i = 0;
            } else {
                JSONArray jSONArrayD = d();
                int length = jSONArrayD.length();
                int i2 = 0;
                for (int i3 = 0; i3 < length; i3++) {
                    JSONObject jSONObjectOptJSONObject2 = jSONArrayD.optJSONObject(i3);
                    if (a1.b(jSONObjectOptJSONObject2 != null ? jSONObjectOptJSONObject2.optString("guild_id") : null, string)) {
                        i2++;
                    }
                }
                i = i2;
            }
            boolean z = e6.z(str3) || i == 0;
            int iRgb = Color.rgb(255, 110, 130);
            LinearLayout linearLayoutW = w();
            linearLayoutW.setBackground(M(iRgb, 22));
            o0(linearLayoutW, 20);
            linearLayoutW.setElevation(B(10));
            i(linearLayoutW);
            o.a aVar = o.a.a;
            TextView textViewY = Y(o.a.f("guild_invalid_kicker", "INVALID GUILD ID"), 11, iRgb, true);
            GradientDrawable gradientDrawableP = p(Color.argb(42, 255, 110, 130), 99);
            gradientDrawableP.setStroke(B(1), Color.argb(140, 255, 110, 130));
            textViewY.setBackground(gradientDrawableP);
            textViewY.setPadding(B(10), B(4), B(10), B(4));
            linearLayoutW.addView(textViewY, new LinearLayout.LayoutParams(-2, -2));
            F(linearLayoutW, 12);
            a0(linearLayoutW, o.a.f("guild_invalid_title", "Your Guild ID is Invalid!"), 20, this.d, true);
            String str5 = e6.z(str2) ? "" : " (" + str2 + ")";
            String strU = z ? "Guild ID " + str4 + " does not exist or could not be found in Free Fire" + str5 + ". Auto-Create & Build Team are locked.\n\nYou can Change Guild ID or Delete Guild." : "Guild ID " + str4 + " does not exist or could not be found in Free Fire" + str5 + ".\n\nThis guild has " + i + " team(s), so Delete Guild is locked. Use Change Guild ID below to update the UID and Re-send Request.";
            if (z) {
                strU = m6.u(o.a.f("guild_invalid_msg_v2", strU), "{0}", str4);
            }
            a0(linearLayoutW, strU, 14, this.e, false);
            F(linearLayoutW, 16);
            p4 p4Var = new p4();
            int i4 = this.a;
            if (jSONObject != null) {
                Button button = new Button(this);
                m0.c("guild_change_id_btn", "Change Guild ID", button, false, 15.0f);
                button.setTypeface(Typeface.DEFAULT_BOLD);
                button.setTextColor(i4);
                button.setBackground(N(14));
                button.setOnClickListener(new l3(this, p4Var, jSONObject, 1));
                button.setOnTouchListener(new s0(1));
                linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, B(46)));
                F(linearLayoutW, 8);
            }
            if (z) {
                Button button2 = new Button(this);
                m0.c("guild_invalid_delete_btn", "Delete Guild & Create New", button2, false, 15.0f);
                button2.setTypeface(Typeface.DEFAULT_BOLD);
                button2.setTextColor(this.d);
                GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Color.rgb(210, 62, 85), Color.rgb(245, 95, 115)});
                gradientDrawable.setCornerRadius(B(14));
                button2.setBackground(gradientDrawable);
                button2.setOnClickListener(new a2(str3, this, p4Var, button2));
                button2.setOnTouchListener(new s0(1));
                linearLayoutW.addView(button2, new LinearLayout.LayoutParams(-1, B(46)));
                F(linearLayoutW, 8);
            }
            Button button3 = new Button(this);
            m0.c("btn_close", "Close", button3, false, 14.0f);
            button3.setTextColor(this.e);
            GradientDrawable gradientDrawableP2 = p(i4, 12);
            gradientDrawableP2.setStroke(B(1), -11451810);
            button3.setBackground(gradientDrawableP2);
            button3.setOnClickListener(new g1(this, p4Var, 9));
            linearLayoutW.addView(button3, new LinearLayout.LayoutParams(-1, B(42)));
            AlertDialog alertDialogY0 = Y0(linearLayoutW, true);
            p4Var.a = alertDialogY0;
            alertDialogY0.setOnDismissListener(new j1(this, p4Var, 3));
            Object obj = p4Var.a;
            if (obj == null) {
                a1.m("dlg");
                throw null;
            }
            this.p0 = (AlertDialog) obj;
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x00cf  */
    public final void T() {
        boolean z;
        int i;
        String strF;
        String str;
        String str2;
        if (!l1()) {
            G();
            return;
        }
        int i2 = 0;
        this.l = false;
        p0();
        l(SecureRuntime.appTitle(this), "Modules · 100% RAM", false);
        LinearLayout linearLayoutR = r();
        GradientDrawable gradientDrawableP = p(this.b, 18);
        gradientDrawableP.setStroke(B(1), -10859926);
        linearLayoutR.setBackground(gradientDrawableP);
        linearLayoutR.setPadding(B(14), B(12), B(14), B(12));
        o.a aVar = o.a.a;
        a0(linearLayoutR, o.a.f("mod_kicker", "PYTHON MODULES & RAM RUNTIME"), 11, this.c, true);
        a0(linearLayoutR, o.a.f("mod_title", "Install Required Modules"), 19, this.d, true);
        F(linearLayoutR, 8);
        List listT = m.t(new j4("pycryptodome", "pycryptodome"), new j4("requests", "requests"), new j4("httpx", "httpx"), new j4("urllib3", "urllib3"), new j4("protobuf", "protobuf"), new j4("protobuf-decoder", "protobuf-decoder"), new j4("google-play-scraper", "google-play-scraper"), new j4("ram_engine", "Guild Glory Pro (100% RAM)"));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (e0()) {
            n0 n0Var = n0.a;
            if (n0.d()) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = false;
        }
        LinearLayout linearLayoutW = w();
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        int i3 = 0;
        while (true) {
            i = 3;
            if (i3 >= 3) {
                break;
            }
            j4 j4Var = (j4) listT.get(i3);
            LinearLayout linearLayoutV = V(this, z, linkedHashMap, (String) j4Var.a, (String) j4Var.b);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i3 < 2) {
                layoutParams.setMarginEnd(B(6));
            }
            linearLayout.addView(linearLayoutV, layoutParams);
            i3++;
        }
        while (i < 6) {
            j4 j4Var2 = (j4) listT.get(i);
            LinearLayout linearLayoutV2 = V(this, z, linkedHashMap, (String) j4Var2.a, (String) j4Var2.b);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i2, -2, 1.0f);
            if (i < 5) {
                layoutParams2.setMarginEnd(B(6));
            }
            linearLayout2.addView(linearLayoutV2, layoutParams2);
            i++;
            i2 = 0;
        }
        LinearLayout linearLayoutV3 = V(this, z, linkedHashMap, (String) ((j4) listT.get(6)).a, (String) ((j4) listT.get(6)).b);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.setMarginEnd(B(6));
        linearLayout3.addView(linearLayoutV3, layoutParams3);
        linearLayout3.addView(V(this, z, linkedHashMap, (String) ((j4) listT.get(7)).a, (String) ((j4) listT.get(7)).b), new LinearLayout.LayoutParams(0, -2, 2.0f));
        linearLayoutW.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutW, 6);
        linearLayoutW.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutW, 6);
        linearLayoutW.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        linearLayoutR.addView(linearLayoutW, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutR, 8);
        if (z) {
            o.a aVar2 = o.a.a;
            strF = o.a.f("mod_ready_lbl", "All modules installed and engine running 100% in RAM.");
        } else {
            o.a aVar3 = o.a.a;
            strF = o.a.f("mod_tap_lbl", "Tap Install Modules below to verify & start RAM runtime.");
        }
        TextView textViewY = Y(strF, 12, z ? Color.rgb(52, 227, 154) : this.e, z);
        linearLayoutR.addView(textViewY);
        F(linearLayoutR, 8);
        m4 m4Var = new m4();
        m4 m4Var2 = new m4();
        m4Var2.a = z;
        p4 p4Var = new p4();
        p4 p4Var2 = new p4();
        o.a aVar4 = o.a.a;
        if (z) {
            str = "mod_reverify_btn";
            str2 = "Re-verify & Install Modules";
        } else {
            str = "mod_install_btn";
            str2 = "Install Modules";
        }
        p4Var.a = a(linearLayoutR, o.a.f(str, str2), true, new s3(textViewY, linkedHashMap, m4Var, m4Var2, p4Var, p4Var2, this));
        o.a aVar5 = o.a.a;
        Button buttonA = a(linearLayoutR, o.a.f("mod_continue_btn", "Continue to Workspace"), false, new l1(this, 19));
        buttonA.setVisibility(z ? 0 : 8);
        GradientDrawable gradientDrawableP2 = p(this.a, 12);
        gradientDrawableP2.setStroke(B(1), this.c);
        buttonA.setBackground(gradientDrawableP2);
        p4Var2.a = buttonA;
    }

    public final void T0(String str) {
        int i = 5;
        int i2 = 4;
        int i3 = 0;
        int i4 = 1;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        int iRgb = Color.rgb(255, 107, 134);
        LinearLayout linearLayoutW = w();
        linearLayoutW.setBackground(M(Color.rgb(215, 85, 115), 22));
        o0(linearLayoutW, 18);
        linearLayoutW.setElevation(B(10));
        i(linearLayoutW);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setLayoutDirection(0);
        o.a aVar = o.a.a;
        TextView textViewY = Y(o.a.f("gate_invalid_kicker", "INVALID KEY"), 11, iRgb, true);
        GradientDrawable gradientDrawableP = p(Color.argb(46, 255, 107, 134), 99);
        gradientDrawableP.setStroke(B(1), Color.argb(120, 255, 107, 134));
        textViewY.setBackground(gradientDrawableP);
        textViewY.setPadding(B(10), B(4), B(10), B(4));
        linearLayout.addView(textViewY);
        linearLayout.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1.0f));
        p4 p4Var = new p4();
        TextView textView = new TextView(this);
        textView.setText("✕");
        textView.setTextSize(15.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        int i5 = this.d;
        textView.setTextColor(i5);
        textView.setGravity(17);
        GradientDrawable gradientDrawableP2 = p(956301311, 99);
        gradientDrawableP2.setStroke(B(1), 1728053247);
        textView.setBackground(gradientDrawableP2);
        textView.setClickable(true);
        textView.setFocusable(true);
        textView.setOnClickListener(new m1(p4Var, 1));
        textView.setOnTouchListener(new s0(1));
        linearLayout.addView(textView, new LinearLayout.LayoutParams(B(32), B(32)));
        linearLayoutW.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutW, 10);
        TextView textViewY2 = Y(o.a.f("gate_invalid_title", "Your Key Is Invalid"), 20, i5, true);
        textViewY2.setSingleLine(false);
        textViewY2.setTextAlignment(5);
        linearLayoutW.addView(textViewY2);
        F(linearLayoutW, 6);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        GradientDrawable gradientDrawableP3 = p(687827846, 14);
        gradientDrawableP3.setStroke(B(1), Color.argb(115, 255, 130, 150));
        linearLayout2.setBackground(gradientDrawableP3);
        linearLayout2.setPadding(B(14), B(12), B(14), B(12));
        linearLayout2.setClickable(true);
        linearLayout2.setFocusable(true);
        linearLayout2.setOnClickListener(new g1(p4Var, this, i2));
        TextView textViewY3 = Y(o.a.f("gate_invalid_msg", "Your key is invalid. Click here to get the key."), 14, i5, true);
        textViewY3.setSingleLine(false);
        textViewY3.setTextAlignment(5);
        linearLayout2.addView(textViewY3);
        if (!e6.z(str)) {
            F(linearLayout2, 4);
            TextView textViewY4 = Y(str, 11, this.c, true);
            textViewY4.setSingleLine(false);
            textViewY4.setTextDirection(3);
            linearLayout2.addView(textViewY4);
        }
        linearLayout2.setOnTouchListener(new s0(1));
        linearLayoutW.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutW, 14);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(17);
        linearLayout3.setPadding(B(16), B(12), B(16), B(12));
        linearLayout3.setClickable(true);
        linearLayout3.setFocusable(true);
        linearLayout3.setOnClickListener(new g1(p4Var, this, i));
        j(this, linearLayout3, 14);
        e4 e4Var = new e4(this, 0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(B(17), B(17));
        layoutParams.setMarginEnd(B(8));
        linearLayout3.addView(e4Var, layoutParams);
        TextView textViewY5 = Y(o.a.f("gate_get_key_btn", "Get Key"), 15, -1, true);
        textViewY5.setMaxLines(2);
        textViewY5.setGravity(17);
        textViewY5.setShadowLayer(B(4), 0.0f, 0.0f, Color.argb(175, 0, 245, 255));
        linearLayout3.addView(textViewY5);
        linearLayout3.setOnTouchListener(new s0(1));
        linearLayoutW.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayoutW, 8);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        Button buttonR0 = r0("▶ ".concat(o.a.f("gate_how_to_get_key_btn", "How to get key?")), 12.0f, 12, 38, 8, new z1(p4Var, this, i3));
        Button buttonR1 = r0("▶ ".concat(o.a.f("gate_how_to_use_app_btn", "How to use app?")), 12.0f, 12, 38, 8, new z1(p4Var, this, i4));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.setMarginEnd(B(8));
        linearLayout4.addView(buttonR0, layoutParams2);
        linearLayout4.addView(buttonR1, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayoutW.addView(linearLayout4, new LinearLayout.LayoutParams(-1, -2));
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayoutW).create();
        p4Var.a = alertDialogCreate;
        if (alertDialogCreate == null) {
            a1.m("dialog");
            throw null;
        }
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            window.addFlags(2);
            window.setDimAmount(0.75f);
            window.setGravity(49);
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.y = B(38);
            window.setAttributes(attributes);
        }
        f(linearLayoutW);
        if (isFinishing() || isDestroyed()) {
            return;
        }
        try {
            Object obj = p4Var.a;
            if (obj != null) {
                ((AlertDialog) obj).show();
            } else {
                a1.m("dialog");
                throw null;
            }
        } catch (Throwable unused) {
        }
    }

    public final void U0() {
        String upperCase;
        String string;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        String string2 = K().getString("detected_country", "");
        if (string2 == null || (string = e6.F(string2).toString()) == null) {
            upperCase = null;
        } else {
            upperCase = string.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase);
        }
        String str = upperCase == null ? "" : upperCase;
        o.a aVar = o.a.a;
        c1 c1VarB = o.a.b(o.a.e(str));
        boolean z = getSharedPreferences("preview", 0).getBoolean("manual_lang_selected", false);
        aVar.a(this);
        c1 c1VarB2 = o.a.b(o.a.c);
        LinearLayout linearLayoutW = w();
        linearLayoutW.setBackground(M(-8099670, 22));
        o0(linearLayoutW, 18);
        linearLayoutW.setElevation(B(10));
        a0(linearLayoutW, o.a.f("lang_kicker", "APP LANGUAGE"), 11, this.c, true);
        a0(linearLayoutW, o.a.f("lang_title", "Select Language"), 20, this.d, true);
        if (str.length() == 2) {
            a0(linearLayoutW, o.a.g("lang_sub_auto", str, c1VarB.c), 12, Color.rgb(52, 227, 154), false);
        }
        F(linearLayoutW, 8);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(true);
        LinearLayout linearLayoutW2 = w();
        p4 p4Var = new p4();
        LinearLayout linearLayoutB = m0.b(this, 0, 16);
        int i = this.a;
        GradientDrawable gradientDrawableP = p(!z ? -12898488 : i, 12);
        gradientDrawableP.setStroke(B(1), !z ? Color.rgb(52, 227, 154) : -11451810);
        linearLayoutB.setBackground(gradientDrawableP);
        linearLayoutB.setPadding(B(12), B(10), B(12), B(10));
        linearLayoutB.setOnClickListener(new g1(this, p4Var, 8));
        LinearLayout linearLayoutW3 = w();
        String strF = o.a.f("lang_auto_title", "Auto (IP Detected)");
        int i2 = this.d;
        linearLayoutW3.addView(Y(strF, 14, i2, true));
        TextView textViewY = Y(o.a.g("lang_auto_sub", c1VarB.b, c1VarB.c), 11, this.e, false);
        textViewY.setSingleLine(false);
        linearLayoutW3.addView(textViewY);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMarginEnd(B(8));
        linearLayoutB.addView(linearLayoutW3, layoutParams);
        if (z) {
            linearLayoutB.addView(Y(o.a.f("lang_auto_badge", "AUTO"), 10, Color.rgb(52, 227, 154), true));
        } else {
            TextView textViewY2 = Y(o.a.f("selected_pill", "Selected"), 10, i, true);
            textViewY2.setBackground(p(Color.rgb(52, 227, 154), 8));
            textViewY2.setPadding(B(8), B(4), B(8), B(4));
            linearLayoutB.addView(textViewY2);
        }
        int i3 = -1;
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = B(8);
        linearLayoutW2.addView(linearLayoutB, layoutParams2);
        Iterator it = o.a.b.iterator();
        while (it.hasNext()) {
            c1 c1Var = (c1) it.next();
            boolean z2 = z && a1.b(c1Var.a, c1VarB2.a);
            LinearLayout linearLayoutB2 = m0.b(this, 0, 16);
            GradientDrawable gradientDrawableP2 = p(z2 ? -12898488 : i, 12);
            int iB = B(1);
            int i4 = this.c;
            gradientDrawableP2.setStroke(iB, z2 ? i4 : -11977898);
            linearLayoutB2.setBackground(gradientDrawableP2);
            boolean z3 = z;
            c1 c1Var2 = c1VarB2;
            linearLayoutB2.setPadding(B(12), B(10), B(12), B(10));
            linearLayoutB2.setOnClickListener(new f1(this, c1Var, p4Var, 5));
            TextView textViewY3 = Y(c1Var.d, 10, i, true);
            textViewY3.setBackground(p(z2 ? i4 : -7701862, 7));
            textViewY3.setGravity(17);
            p4 p4Var2 = p4Var;
            textViewY3.setPadding(B(7), B(3), B(7), B(3));
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.setMarginEnd(B(10));
            linearLayoutB2.addView(textViewY3, layoutParams3);
            LinearLayout linearLayoutW4 = w();
            linearLayoutW4.addView(Y(c1Var.b, 14, i2, true));
            linearLayoutW4.addView(Y(c1Var.c, 11, this.e, false));
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams4.setMarginEnd(B(8));
            linearLayoutB2.addView(linearLayoutW4, layoutParams4);
            if (z2) {
                o.a aVar2 = o.a.a;
                TextView textViewY4 = Y(o.a.f("selected_pill", "Selected"), 10, i, true);
                textViewY4.setBackground(p(i4, 8));
                textViewY4.setPadding(B(8), B(4), B(8), B(4));
                linearLayoutB2.addView(textViewY4);
            }
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams5.bottomMargin = B(7);
            linearLayoutW2.addView(linearLayoutB2, layoutParams5);
            i3 = -1;
            z = z3;
            it = it;
            c1VarB2 = c1Var2;
            p4Var = p4Var2;
        }
        p4 p4Var3 = p4Var;
        scrollView.addView(linearLayoutW2);
        linearLayoutW.addView(scrollView, new LinearLayout.LayoutParams(i3, B(320)));
        F(linearLayoutW, 8);
        Button button = new Button(this);
        o.a aVar3 = o.a.a;
        m0.c("btn_close", "Close", button, false, 14.0f);
        button.setTextColor(this.e);
        GradientDrawable gradientDrawableP3 = p(i, 12);
        gradientDrawableP3.setStroke(B(1), -11451810);
        button.setBackground(gradientDrawableP3);
        button.setOnClickListener(new m1(p4Var3, 10));
        linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, B(42)));
        p4Var3.a = Y0(linearLayoutW, true);
    }

    public final void V0(String str, String str2, Function1 function1) {
        String upperCase;
        String string;
        String string2;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        String string3 = K().getString("detected_server", "");
        String upperCase2 = null;
        if (string3 == null || (string2 = e6.F(string3).toString()) == null) {
            upperCase = null;
        } else {
            upperCase = string2.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase);
        }
        String str3 = upperCase == null ? "" : upperCase;
        String string4 = K().getString("detected_country", "");
        if (string4 != null && (string = e6.F(string4).toString()) != null) {
            upperCase2 = string.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase2);
        }
        String str4 = upperCase2 == null ? "" : upperCase2;
        LinearLayout linearLayoutW = w();
        linearLayoutW.setBackground(M(-8099670, 22));
        o0(linearLayoutW, 18);
        linearLayoutW.setElevation(B(10));
        o.a aVar = o.a.a;
        a0(linearLayoutW, o.a.g("srv_kicker", Integer.valueOf(this.j0.size())), 11, this.c, true);
        a0(linearLayoutW, str2, 20, this.d, true);
        if (str3.length() > 0) {
            a0(linearLayoutW, o.a.g("srv_ip_detected", L0(str3), str3, str4), 12, Color.rgb(52, 227, 154), false);
        }
        F(linearLayoutW, 6);
        EditText editTextD = D(linearLayoutW, o.a.f("srv_search_hint", "Search country or code (e.g. ID, IND, SG)..."), 1);
        ScrollView scrollView = new ScrollView(this);
        LinearLayout linearLayoutW2 = w();
        scrollView.addView(linearLayoutW2);
        linearLayoutW.addView(scrollView, new LinearLayout.LayoutParams(-1, B(300)));
        p4 p4Var = new p4();
        W0(linearLayoutW2, this, str, str3, str4, p4Var, function1, "");
        editTextD.addTextChangedListener(new f4(linearLayoutW2, this, str, str3, str4, p4Var, function1));
        F(linearLayoutW, 8);
        Button button = new Button(this);
        m0.c("btn_close", "Close", button, false, 14.0f);
        button.setTextColor(this.e);
        GradientDrawable gradientDrawableP = p(this.a, 12);
        gradientDrawableP.setStroke(B(1), -11451810);
        button.setBackground(gradientDrawableP);
        button.setOnClickListener(new m1(p4Var, 5));
        linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, B(42)));
        p4Var.a = Y0(linearLayoutW, true);
    }

    public final boolean W() {
        Object systemService = getSystemService("power");
        a1.e("null cannot be cast to non-null type android.os.PowerManager", systemService);
        return ((PowerManager) systemService).isIgnoringBatteryOptimizations(getPackageName());
    }

    public final TextView Y(String str, int i, int i2, boolean z) {
        a1.g("s", str);
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setTextAlignment(5);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return textView;
    }

    public final AlertDialog Y0(LinearLayout linearLayout, boolean z) {
        i(linearLayout);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayout).setCancelable(z).create();
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            window.addFlags(2);
            window.setDimAmount(0.76f);
        }
        f(linearLayout);
        if (!isFinishing() && !isDestroyed()) {
            try {
                alertDialogCreate.show();
            } catch (Throwable unused) {
            }
        }
        return alertDialogCreate;
    }

    public final void Z0(String str) {
        AlertDialog alertDialog = this.s0;
        if ((alertDialog != null && alertDialog.isShowing()) || isFinishing() || isDestroyed()) {
            return;
        }
        String strTgChannel = e6.z(str) ? SecureRuntime.tgChannel(this) : str;
        LinearLayout linearLayoutB = m0.b(this, 1, 1);
        linearLayoutB.setPadding(B(22), B(26), B(22), B(20));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-13884358, -14936536, -15396576});
        gradientDrawable.setCornerRadius(B(24));
        gradientDrawable.setStroke(B(2), -10008196);
        linearLayoutB.setBackground(gradientDrawable);
        FrameLayout frameLayout = new FrameLayout(this);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(1);
        gradientDrawable2.setColor(-13096115);
        int iB = B(2);
        int i = this.c;
        gradientDrawable2.setStroke(iB, i);
        frameLayout.setBackground(gradientDrawable2);
        frameLayout.addView(new e4(this, 3), new FrameLayout.LayoutParams(B(42), B(42), 17));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(B(68), B(68));
        layoutParams.bottomMargin = B(16);
        linearLayoutB.addView(frameLayout, layoutParams);
        o.a aVar = o.a.a;
        TextView textViewY = Y(o.a.f("upd_pill", "upd_pill"), 11, i, true);
        textViewY.setGravity(17);
        textViewY.setPadding(B(16), B(6), B(16), B(6));
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(654293893);
        gradientDrawable3.setCornerRadius(B(99));
        gradientDrawable3.setStroke(B(1), i);
        textViewY.setBackground(gradientDrawable3);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.bottomMargin = B(14);
        linearLayoutB.addView(textViewY, layoutParams2);
        String strF = o.a.f("upd_title", "upd_title");
        int i2 = this.d;
        TextView textViewY2 = Y(strF, 23, i2, true);
        textViewY2.setGravity(17);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.bottomMargin = B(8);
        linearLayoutB.addView(textViewY2, layoutParams3);
        TextView textViewY3 = Y(o.a.f("upd_desc", "upd_desc"), 13, this.e, false);
        textViewY3.setGravity(17);
        textViewY3.setSingleLine(false);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.bottomMargin = B(18);
        linearLayoutB.addView(textViewY3, layoutParams4);
        LinearLayout linearLayoutW = w();
        int i3 = this.a;
        GradientDrawable gradientDrawableP = p(i3, 14);
        gradientDrawableP.setStroke(B(1), -10859926);
        linearLayoutW.setBackground(gradientDrawableP);
        linearLayoutW.setPadding(B(14), B(12), B(14), B(12));
        LinearLayout linearLayoutB2 = m0.b(this, 0, 16);
        linearLayoutB2.addView(Y(o.a.f("upd_link_hdr", "upd_link_hdr"), 12, Color.rgb(52, 227, 154), true));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.bottomMargin = B(8);
        linearLayoutW.addView(linearLayoutB2, layoutParams5);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        TextView textViewY4 = Y(strTgChannel, 13, i2, false);
        textViewY4.setTypeface(Typeface.MONOSPACE);
        textViewY4.setMaxLines(1);
        textViewY4.setEllipsize(TextUtils.TruncateAt.END);
        e4 e4Var = new e4(this, 1);
        e4Var.setOnClickListener(new c2(this, strTgChannel, 0));
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams6.setMarginEnd(B(8));
        linearLayout.addView(textViewY4, layoutParams6);
        linearLayout.addView(e4Var, new LinearLayout.LayoutParams(B(24), B(24)));
        linearLayoutW.addView(linearLayout);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams7.bottomMargin = B(18);
        linearLayoutB.addView(linearLayoutW, layoutParams7);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(17);
        linearLayout2.setBackground(p(i, 26));
        linearLayout2.setClickable(true);
        linearLayout2.setFocusable(true);
        linearLayout2.setOnClickListener(new c2(this, strTgChannel, 1));
        e4 e4Var2 = new e4(this, 2);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(B(18), B(18));
        layoutParams8.setMarginEnd(B(8));
        linearLayout2.addView(e4Var2, layoutParams8);
        linearLayout2.addView(Y(o.a.f("upd_open_btn", "Open Update Link"), 15, i3, true));
        linearLayoutB.addView(linearLayout2, new LinearLayout.LayoutParams(-1, B(50)));
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(linearLayoutB).setCancelable(false).create();
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setOnKeyListener(new d2());
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            window.addFlags(2);
            window.setDimAmount(0.85f);
        }
        i(linearLayoutB);
        f(linearLayoutB);
        alertDialogCreate.setOnDismissListener(new e2(this, alertDialogCreate, 0));
        this.s0 = alertDialogCreate;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        try {
            alertDialogCreate.show();
        } catch (Throwable unused) {
        }
    }

    public final Button a(LinearLayout linearLayout, String str, boolean z, Function0 function0) {
        Button button = new Button(this);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(14.0f);
        button.setMaxLines(2);
        button.setSingleLine(false);
        button.setGravity(17);
        button.setPadding(B(14), B(11), B(14), B(11));
        button.setMinimumHeight(B(48));
        button.setTextColor(z ? this.a : this.c);
        button.setTypeface(z ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        button.setBackground(z ? N(14) : I0(-8559965, 14));
        button.setElevation(z ? B(5) : B(2));
        button.setOnClickListener(new h1(function0, 6));
        button.setOnTouchListener(new s0(1));
        linearLayout.addView(button, new LinearLayout.LayoutParams(-1, -2));
        F(linearLayout, 10);
        return button;
    }

    public final void a0(LinearLayout linearLayout, String str, int i, int i2, boolean z) {
        a1.g("s", str);
        linearLayout.addView(Y(str, i, i2, z));
        F(linearLayout, 6);
    }

    public final GradientDrawable a1(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{Color.argb(i2, 255, 255, 255), Color.argb(i3, 255, 255, 255), 0});
        gradientDrawable.setCornerRadius(B(i));
        return gradientDrawable;
    }

    public final void b1(int i) {
        String strOptString;
        if (!l1()) {
            G();
            return;
        }
        JSONArray jSONArrayD = d();
        int length = jSONArrayD.length();
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                strOptString = "";
                break;
            }
            JSONObject jSONObjectOptJSONObject = jSONArrayD.optJSONObject(i2);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optInt("id", -1) == i) {
                strOptString = jSONObjectOptJSONObject.optString("guild_id", "");
                break;
            }
            i2++;
        }
        j4 j4VarX = X(strOptString);
        boolean zBooleanValue = ((Boolean) j4VarX.a).booleanValue();
        String str = (String) j4VarX.b;
        if (!zBooleanValue) {
            q1(new r2(this, i, 0));
            return;
        }
        JSONObject jSONObjectC = c();
        if (jSONObjectC == null || !a1.b(jSONObjectC.optString("guild_id"), strOptString)) {
            jSONObjectC = null;
        }
        if (jSONObjectC == null || !jSONObjectC.optBoolean("invalid", false)) {
            Toast.makeText(this, str + " — Fix guild first", 1).show();
        } else {
            String strOptString2 = jSONObjectC.optString("invalid_reason", "");
            a1.f("optString(...)", strOptString2);
            S0(strOptString, strOptString2);
        }
        o1();
    }

    public final b4 c0() {
        return new b4(this, -6583128);
    }

    public final void d1(String str, String str2, boolean z) {
        n0 n0Var = n0.a;
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        n0.i(applicationContext, null);
        boolean z2 = BotForegroundService.j;
        q6.b(this);
        z0 = false;
        if (z) {
            A0 = true;
            if (!e6.z(str)) {
                B0 = str;
            }
            G();
            Z0(B0);
            return;
        }
        v();
        G();
        if (str2 == null || e6.z(str2)) {
            return;
        }
        T0(str2);
    }

    public final void e(LinearLayout linearLayout) {
        DecelerateInterpolator decelerateInterpolator = new DecelerateInterpolator();
        int childCount = linearLayout.getChildCount();
        int i = 0;
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = linearLayout.getChildAt(i2);
            if (childAt.getVisibility() == 0 && childAt.getHeight() != B(1) && !(childAt instanceof Space) && childAt.getLayoutParams().width != 1) {
                childAt.setAlpha(0.0f);
                childAt.setTranslationY(B(12));
                childAt.animate().alpha(1.0f).translationY(0.0f).setStartDelay((i <= 6 ? i : 6) * 38).setDuration(230L).setInterpolator(decelerateInterpolator).start();
                i++;
            }
        }
    }

    public final boolean e0() {
        return K().getBoolean("modules_installed", false) && a1.b(K().getString("modules_installed_ver", ""), this.u0);
    }

    public final void e1() {
        K().edit().remove("mc_timer_tid").remove("mc_timer_start_ms").apply();
        A0(this);
        n0 n0Var = n0.a;
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        n0.i(applicationContext, new t1(this, 0));
        o1();
    }

    public final EditText f0(LinearLayout linearLayout, String str) {
        EditText editTextD = D(linearLayout, str, 2);
        editTextD.setKeyListener(DigitsKeyListener.getInstance("0123456789"));
        editTextD.setFilters(new InputFilter[]{new v2(0)});
        return editTextD;
    }

    public final LinearLayout f1(String str, Function0 function0) {
        LinearLayout linearLayoutB = m0.b(this, 0, 16);
        linearLayoutB.setPadding(B(8), B(6), B(14), B(6));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-12965292, -14543050});
        gradientDrawable.setCornerRadius(B(12));
        gradientDrawable.setStroke(B(1), -2001168907);
        linearLayoutB.setBackground(gradientDrawable);
        linearLayoutB.setElevation(B(4));
        linearLayoutB.setClickable(true);
        linearLayoutB.setFocusable(true);
        linearLayoutB.setOnClickListener(new h1(function0, 3));
        FrameLayout frameLayout = new FrameLayout(this);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(B(8));
        gradientDrawable2.setColor(687848325);
        gradientDrawable2.setStroke(B(1), 2013248389);
        frameLayout.setBackground(gradientDrawable2);
        frameLayout.addView(new z3(this), new FrameLayout.LayoutParams(B(16), B(16), 17));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(B(26), B(26));
        layoutParams.setMarginEnd(B(8));
        linearLayoutB.addView(frameLayout, layoutParams);
        TextView textViewY = Y(str, 14, this.d, true);
        textViewY.setMaxLines(1);
        linearLayoutB.addView(textViewY);
        linearLayoutB.setOnTouchListener(new s0(1));
        return linearLayoutB;
    }

    public final void g0(String str) {
        Toast.makeText(this, str, 1).show();
        try {
            try {
                startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName())));
            } catch (Throwable unused) {
            }
        } catch (Throwable unused2) {
            startActivity(new Intent("android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"));
        }
    }

    public final void g1(JSONObject jSONObject) {
        if (jSONObject.has("team_create_cooldown_sec")) {
            int iOptInt = jSONObject.optInt("team_create_cooldown_sec", 0);
            int i = iOptInt >= 0 ? iOptInt : 0;
            this.U = i > 0 ? (((long) i) * 1000) + System.currentTimeMillis() : 0L;
        }
    }

    public final void h(String str) {
        String strOptString;
        String upperCase = e6.F(str).toString().toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        K().edit().putString("preferred_server", upperCase).putBoolean("manual_server_selected", true).apply();
        JSONArray jSONArrayP = P();
        int length = jSONArrayP.length();
        int i = 0;
        while (true) {
            if (i >= length) {
                strOptString = null;
                break;
            }
            JSONObject jSONObject = jSONArrayP.getJSONObject(i);
            String strOptString2 = jSONObject.optString("region", "");
            a1.f("optString(...)", strOptString2);
            String upperCase2 = strOptString2.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase2);
            if (upperCase2.equals(upperCase)) {
                strOptString = jSONObject.optString("guild_id");
                break;
            }
            i++;
        }
        if (strOptString != null) {
            n0 n0Var = n0.a;
            if (!strOptString.equals(n0.m.optString("active_guild_id", ""))) {
                JSONObject jSONObjectPut = new JSONObject().put("guild_id", strOptString);
                a1.f("put(...)", jSONObjectPut);
                q("select_guild", jSONObjectPut, new t1(this, 3));
                return;
            }
        }
        B0();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r10v21 */
    public final void h1(List list) {
        boolean z;
        Object next;
        String strOptString;
        ?? r10 = 1;
        if (list.isEmpty()) {
            LinearLayout linearLayoutR = r();
            o.a aVar = o.a.a;
            a0(linearLayoutR, o.a.f("team_none_title", "No teams in this guild yet"), 19, this.d, true);
            a0(linearLayoutR, o.a.f("team_none_desc", "Use Auto-Create 4 Accounts or Build Team to create real accounts."), 14, this.e, false);
            return;
        }
        JSONArray jSONArrayP = P();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            JSONObject jSONObject = (JSONObject) it.next();
            int iOptInt = jSONObject.optInt("id");
            int iI1 = i1(jSONObject);
            String strOptString2 = jSONObject.optString("region", "IND");
            String str = "";
            String strOptString3 = jSONObject.optString("guild_id", "");
            String strOptString4 = jSONObject.optString("guild_name", "");
            if (e6.z(strOptString4)) {
                z0 z0VarP = a1.p(0, jSONArrayP.length());
                ArrayList arrayList = new ArrayList();
                Iterator it2 = z0VarP.iterator();
                while (((y0) it2).c) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayP.optJSONObject(((y0) it2).a());
                    if (jSONObjectOptJSONObject != null) {
                        arrayList.add(jSONObjectOptJSONObject);
                    }
                }
                Iterator it3 = arrayList.iterator();
                do {
                    if (!it3.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it3.next();
                } while (!a1.b(((JSONObject) next).optString("guild_id"), strOptString3));
                JSONObject jSONObject2 = (JSONObject) next;
                if (jSONObject2 == null || (strOptString = jSONObject2.optString("name", "")) == null) {
                    JSONObject jSONObjectC = c();
                    String strOptString5 = jSONObjectC != null ? jSONObjectC.optString("name", "") : null;
                    if (strOptString5 != null) {
                        str = strOptString5;
                    }
                } else {
                    str = strOptString;
                }
                strOptString4 = str;
            }
            LinearLayout linearLayoutR2 = r();
            linearLayoutR2.setBackground(M(-8231258, 20));
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            o.a aVar2 = o.a.a;
            String strG = o.a.g("team_title_prefix", Integer.valueOf(iI1), strOptString2);
            int i = this.d;
            TextView textViewY = Y(strG, 18, i, r10);
            textViewY.setMaxLines(r10);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.setMarginEnd(B(8));
            linearLayout.addView(textViewY, layoutParams);
            if (e6.z(strOptString4)) {
                z = true;
                linearLayout.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1.0f));
            } else {
                TextView textViewY2 = Y(strOptString4, 11, Color.rgb(120, 232, 255), r10);
                GradientDrawable gradientDrawableP = p(Color.argb(46, 56, 217, 255), 8);
                gradientDrawableP.setStroke(B(1), Color.argb(120, 56, 217, 255));
                textViewY2.setBackground(gradientDrawableP);
                textViewY2.setPadding(B(8), B(3), B(8), B(3));
                textViewY2.setMaxLines(1);
                textViewY2.setEllipsize(TextUtils.TruncateAt.END);
                textViewY2.setGravity(17);
                LinearLayout linearLayout2 = new LinearLayout(this);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(8388629);
                linearLayout2.addView(textViewY2, new LinearLayout.LayoutParams(-2, -2));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams2.setMarginEnd(B(8));
                linearLayout.addView(linearLayout2, layoutParams2);
                z = true;
            }
            String strOptString6 = jSONObject.optString("status", "IDLE");
            a1.f("optString(...)", strOptString6);
            TextView textViewY3 = Y(strOptString6, 10, i, z);
            textViewY3.setBackground(p(-11451810, 8));
            textViewY3.setPadding(B(8), B(4), B(8), B(4));
            this.p.put(Integer.valueOf(iOptInt), textViewY3);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.setMarginEnd(B(8));
            linearLayout.addView(textViewY3, layoutParams3);
            linearLayout.addView(S(R.drawable.ic_delete, Color.rgb(255, 115, 138), this.a, Color.rgb(145, 70, 88), 32, new d3(this, iI1, strOptString2, iOptInt, 1)));
            linearLayoutR2.addView(linearLayout);
            F(linearLayoutR2, 6);
            TextView textViewY4 = Y(o.a.g("team_stats_line", Integer.valueOf(jSONObject.optInt("matches_started", 0)), Integer.valueOf(jSONObject.optInt("matches_completed", 0)), Integer.valueOf(jSONObject.optInt("groups_created", 0))), 12, this.c, true);
            this.q.put(Integer.valueOf(iOptInt), textViewY4);
            linearLayoutR2.addView(textViewY4);
            F(linearLayoutR2, 10);
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(0);
            FrameLayout frameLayout = new FrameLayout(this);
            Button button = new Button(this);
            m0.c("btn_play", "Play", button, false, 14.0f);
            int i2 = this.a;
            button.setTextColor(i2);
            Typeface typeface = Typeface.DEFAULT_BOLD;
            button.setTypeface(typeface);
            button.setMaxLines(2);
            button.setSingleLine(false);
            button.setGravity(17);
            button.setPadding(B(8), B(4), B(8), B(4));
            button.setAutoSizeTextTypeUniformWithConfiguration(10, 14, 1, 2);
            button.setBackground(N(12));
            button.setOnClickListener(new v1(this, iOptInt, 2));
            button.setOnTouchListener(new s0(1));
            Button button2 = new Button(this);
            m0.c("btn_stop", "Stop", button2, false, 14.0f);
            button2.setTextColor(Color.rgb(255, 130, 130));
            button2.setTypeface(typeface);
            button2.setMaxLines(2);
            button2.setSingleLine(false);
            button2.setGravity(17);
            button2.setPadding(B(8), B(4), B(8), B(4));
            GradientDrawable gradientDrawableP2 = p(i2, 12);
            gradientDrawableP2.setStroke(B(1), Color.rgb(185, 85, 85));
            button2.setBackground(gradientDrawableP2);
            button2.setOnClickListener(new w1(this, iOptInt, 15));
            button2.setOnTouchListener(new s0(1));
            this.s.put(Integer.valueOf(iOptInt), button);
            this.t.put(Integer.valueOf(iOptInt), button2);
            frameLayout.addView(button, new FrameLayout.LayoutParams(-1, B(50)));
            frameLayout.addView(button2, new FrameLayout.LayoutParams(-1, B(50)));
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, B(50), 1.0f);
            layoutParams4.setMarginEnd(B(8));
            linearLayout3.addView(frameLayout, layoutParams4);
            Button button3 = new Button(this);
            m0.c("team_see_details", "See Details", button3, false, 14.0f);
            button3.setTextColor(i);
            button3.setTypeface(typeface);
            button3.setMaxLines(2);
            button3.setSingleLine(false);
            button3.setGravity(17);
            button3.setPadding(B(8), B(4), B(8), B(4));
            button3.setAutoSizeTextTypeUniformWithConfiguration(10, 14, 1, 2);
            button3.setBackground(I0(-8428126, 12));
            button3.setElevation(B(2));
            button3.setOnClickListener(new v1(this, iOptInt, 3));
            button3.setOnTouchListener(new s0(1));
            linearLayout3.addView(button3, new LinearLayout.LayoutParams(0, B(50), 1.0f));
            linearLayoutR2.addView(linearLayout3);
            r10 = 1;
            jSONArrayP = jSONArrayP;
        }
    }

    public final void l(String str, String str2, boolean z) {
        a1.g("title", str);
        FrameLayout frameLayout = new FrameLayout(this);
        LinearLayout linearLayoutW = w();
        o0(linearLayoutW, 16);
        GradientDrawable.Orientation orientation = GradientDrawable.Orientation.TL_BR;
        GradientDrawable gradientDrawable = new GradientDrawable(orientation, new int[]{-8169310, -11849112, -14149576});
        gradientDrawable.setCornerRadius(B(20));
        gradientDrawable.setStroke(B(1), -2130717008);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, a1(20, 38, 6)});
        int iB = B(1);
        int iB2 = B(1);
        int iB3 = B(1);
        int iB4 = B(12);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        linearLayoutW.setBackground(layerDrawable);
        linearLayoutW.setElevation(B(6));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(getResources().getIdentifier("crest", "drawable", getPackageName()));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(B(36), B(36));
        layoutParams.setMarginEnd(B(12));
        linearLayout.addView(imageView, layoutParams);
        int i = this.d;
        TextView textViewY = Y(str, 20, i, true);
        textViewY.setMaxLines(2);
        linearLayout.addView(textViewY, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (z) {
            String strQ0 = q0();
            int iJ0 = J0(strQ0);
            TextView textViewY2 = Y(L0(strQ0) + " (" + strQ0 + ")", 11, this.a, true);
            textViewY2.setBackground(p(iJ0, 99));
            textViewY2.setPadding(B(10), B(4), B(10), B(4));
            textViewY2.setMaxLines(1);
            textViewY2.setOnClickListener(new c2(this, strQ0, 5));
            textViewY2.setOnTouchListener(new s0(1));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams2.setMarginStart(B(8));
            linearLayout.addView(textViewY2, layoutParams2);
        }
        linearLayoutW.addView(linearLayout);
        View view = new View(this);
        view.setBackgroundColor(1157627903);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, B(1));
        layoutParams3.topMargin = B(10);
        layoutParams3.bottomMargin = B(8);
        linearLayoutW.addView(view, layoutParams3);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        int i2 = this.c;
        TextView textViewY3 = Y(str2, 13, i2, true);
        textViewY3.setMaxLines(2);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams4.setMarginEnd(B(8));
        linearLayout2.addView(textViewY3, layoutParams4);
        o.a.a.a(this);
        c1 c1VarB = o.a.b(o.a.c);
        LinearLayout linearLayoutB = m0.b(this, 0, 16);
        GradientDrawable gradientDrawable2 = new GradientDrawable(orientation, new int[]{1157610373, 654311423});
        gradientDrawable2.setCornerRadius(B(12));
        gradientDrawable2.setStroke(B(1), -1711293563);
        linearLayoutB.setBackground(gradientDrawable2);
        linearLayoutB.setPadding(B(9), B(5), B(9), B(5));
        linearLayoutB.setElevation(B(2));
        linearLayoutB.setClickable(true);
        linearLayoutB.setFocusable(true);
        linearLayoutB.setOnClickListener(new w1(this, 12));
        linearLayoutB.setOnTouchListener(new s0(1));
        z3 z3Var = new z3(this, i2, 1);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(B(14), B(14));
        layoutParams5.setMarginEnd(B(5));
        linearLayoutB.addView(z3Var, layoutParams5);
        TextView textViewY4 = Y(c1VarB.b, 11, i, true);
        textViewY4.setMaxLines(1);
        linearLayoutB.addView(textViewY4);
        z3 z3Var2 = new z3(this, i2, 0);
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(B(11), B(11));
        layoutParams6.setMarginStart(B(4));
        linearLayoutB.addView(z3Var2, layoutParams6);
        linearLayout2.addView(linearLayoutB, new LinearLayout.LayoutParams(-2, -2));
        linearLayoutW.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        View y3Var = new y3(this);
        frameLayout.addView(linearLayoutW, new FrameLayout.LayoutParams(-1, -2));
        frameLayout.addView(y3Var, new FrameLayout.LayoutParams(-1, -1));
        J().addView(frameLayout, new LinearLayout.LayoutParams(-1, -2));
        if (!z) {
            F(J(), 16);
            return;
        }
        F(J(), 8);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setBackground(M(-8494172, 14));
        linearLayout3.setElevation(B(3));
        linearLayout3.setPadding(B(8), B(6), B(8), B(6));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(17);
        linearLayout4.setClickable(true);
        linearLayout4.setFocusable(true);
        linearLayout4.setPadding(B(6), B(6), B(6), B(6));
        linearLayout4.setBackground(p(0, 10));
        linearLayout4.setOnClickListener(new w1(this, 13));
        ImageView imageView2 = new ImageView(this);
        imageView2.setImageResource(R.drawable.ic_telegram);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(B(16), B(16));
        layoutParams7.setMarginEnd(B(5));
        linearLayout4.addView(imageView2, layoutParams7);
        TextView textViewY5 = Y(o.a.f("gate_tg_contact", "Contact Telegram"), 12, i, true);
        textViewY5.setGravity(17);
        textViewY5.setMaxLines(2);
        linearLayout4.addView(textViewY5);
        linearLayout4.setOnTouchListener(new s0(1));
        View view2 = new View(this);
        view2.setBackgroundColor(1157627903);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(17);
        linearLayout5.setClickable(true);
        linearLayout5.setFocusable(true);
        linearLayout5.setPadding(B(6), B(6), B(6), B(6));
        linearLayout5.setBackground(p(0, 10));
        linearLayout5.setOnClickListener(new w1(this, 14));
        ImageView imageView3 = new ImageView(this);
        imageView3.setImageResource(R.drawable.ic_telegram);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(B(16), B(16));
        layoutParams8.setMarginEnd(B(5));
        linearLayout5.addView(imageView3, layoutParams8);
        TextView textViewY6 = Y(o.a.f("gate_tg_join", SecureRuntime.tgChannelLabel(this)), 12, Color.rgb(56, 217, 255), true);
        textViewY6.setGravity(17);
        textViewY6.setMaxLines(2);
        linearLayout5.addView(textViewY6);
        linearLayout5.setOnTouchListener(new s0(1));
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(B(1), B(20));
        layoutParams9.setMarginStart(B(4));
        layoutParams9.setMarginEnd(B(4));
        linearLayout3.addView(view2, layoutParams9);
        linearLayout3.addView(linearLayout5, new LinearLayout.LayoutParams(0, -2, 1.0f));
        J().addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        F(J(), 12);
    }

    public final void m0(String str) {
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
            intent.addFlags(268435456);
            startActivity(intent);
        } catch (Exception e) {
            Toast.makeText(this, "Cannot open link: " + e.getMessage(), 0).show();
        }
    }

    public final void m1() {
        JSONObject jSONObjectC = c();
        boolean z = jSONObjectC != null && jSONObjectC.optBoolean("invalid", false);
        n0 n0Var = n0.a;
        JSONObject jSONObjectOptJSONObject = n0.m.optJSONObject("active_guild_incomplete_team");
        int iX = x();
        Button button = this.R;
        if (button != null) {
            if (z) {
                button.setEnabled(false);
                button.setAlpha(0.55f);
                o.a aVar = o.a.a;
                button.setText(o.a.f("guild_invalid_locked_btn", "Invalid Guild ID — Fix Required"));
                button.setTextColor(Color.rgb(255, 130, 145));
                GradientDrawable gradientDrawableP = p(this.b, 12);
                gradientDrawableP.setStroke(B(1), Color.rgb(200, 75, 95));
                button.setBackground(gradientDrawableP);
            } else if (jSONObjectOptJSONObject != null) {
                int iOptInt = jSONObjectOptJSONObject.optInt("count", 1);
                int iOptInt2 = jSONObjectOptJSONObject.optInt("target", 4);
                button.setEnabled(true);
                button.setAlpha(1.0f);
                button.setText("Resume Team (" + iOptInt + "/" + iOptInt2 + " → " + iOptInt2 + "/" + iOptInt2 + ")");
                button.setTextColor(this.a);
                button.setBackground(N(12));
            } else if (iX > 0) {
                button.setEnabled(false);
                button.setAlpha(0.55f);
                button.setText("Wait " + E(iX) + " to Create Team");
                button.setTextColor(Color.rgb(255, 200, 125));
                GradientDrawable gradientDrawableP2 = p(this.b, 12);
                gradientDrawableP2.setStroke(B(1), Color.rgb(180, 130, 70));
                button.setBackground(gradientDrawableP2);
            } else {
                button.setEnabled(true);
                button.setAlpha(1.0f);
                o.a aVar2 = o.a.a;
                button.setText(o.a.g("home_auto_create", this.S));
                button.setTextColor(this.a);
                button.setBackground(N(12));
            }
        }
        TextView textView = this.T;
        if (textView != null) {
            if (iX <= 0 || jSONObjectOptJSONObject != null || z) {
                textView.setVisibility(8);
                return;
            }
            textView.setVisibility(0);
            textView.setText("⏳ Team Create Cooldown: " + E(iX) + " remaining before creating another new team.");
        }
    }

    public final void n() {
        if (l1()) {
            n0 n0Var = n0.a;
            Context applicationContext = getApplicationContext();
            a1.f("getApplicationContext(...)", applicationContext);
            n0.e(applicationContext, 150000L, new t1(this, 1));
        }
    }

    public final void n0(String str) {
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
            intent.setPackage("com.android.chrome");
            intent.addFlags(268435456);
            startActivity(intent);
        } catch (Exception unused) {
            m0(str);
        }
    }

    public final void n1(ImageView imageView) {
        boolean z = FloatingOverlayService.x;
        boolean z2 = FloatingOverlayService.x;
        this.y0 = Boolean.valueOf(z2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(z2 ? Color.rgb(52, 227, 154) : Color.argb(235, 36, 27, 54));
        gradientDrawable.setStroke(B(1), z2 ? Color.rgb(52, 227, 154) : this.c);
        imageView.setBackground(gradientDrawable);
        imageView.setColorFilter(z2 ? this.a : this.c);
    }

    public final void o() {
        GradientDrawable gradientDrawable;
        boolean z = true;
        ViewGroup viewGroup = (ViewGroup) findViewById(android.R.id.content);
        if (viewGroup != null) {
            if (l1()) {
                ImageView imageView = this.w0;
                if (imageView == null) {
                    imageView = null;
                }
                if (imageView == null || imageView.getParent() != viewGroup) {
                    ImageView imageView2 = this.w0;
                    if (imageView2 != null) {
                        ViewParent parent = imageView2.getParent();
                        ViewGroup viewGroup2 = parent instanceof ViewGroup ? (ViewGroup) parent : null;
                        if (viewGroup2 != null) {
                            viewGroup2.removeView(imageView2);
                        }
                    }
                    ImageView imageView3 = new ImageView(this);
                    imageView3.setImageResource(R.drawable.ic_floating);
                    imageView3.setPadding(B(11), B(11), B(11), B(11));
                    imageView3.setElevation(B(12));
                    imageView3.setTranslationX(this.x0);
                    n1(imageView3);
                    final n4 n4Var = new n4();
                    final n4 n4Var2 = new n4();
                    final m4 m4Var = new m4();
                    imageView3.setOnTouchListener(new View.OnTouchListener() { // from class: o.u1
                        @Override // android.view.View.OnTouchListener
                        public final boolean onTouch(View view, MotionEvent motionEvent) {
                            n4 n4Var3 = n4Var;
                            n4 n4Var4 = n4Var2;
                            m4 m4Var2 = m4Var;
                            MainActivity mainActivity = this;
                            boolean z2 = MainActivity.z0;
                            int action = motionEvent.getAction();
                            if (action == 0) {
                                n4Var3.a = motionEvent.getRawX();
                                n4Var4.a = view.getTranslationX();
                                m4Var2.a = false;
                            } else if (action != 1) {
                                if (action != 2) {
                                    return false;
                                }
                                float rawX = motionEvent.getRawX() - n4Var3.a;
                                if (Math.abs(rawX) > mainActivity.B(5)) {
                                    m4Var2.a = true;
                                }
                                float f = -(mainActivity.getResources().getDisplayMetrics().widthPixels - mainActivity.B(76));
                                float f2 = n4Var4.a + rawX;
                                if (f > 0.0f) {
                                    throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum 0.0 is less than minimum " + f + '.');
                                }
                                if (f2 >= f) {
                                    f = f2 > 0.0f ? 0.0f : f2;
                                }
                                view.setTranslationX(f);
                                mainActivity.x0 = f;
                            } else if (!m4Var2.a) {
                                mainActivity.getClass();
                                if (Settings.canDrawOverlays(mainActivity)) {
                                    Intent intent = new Intent(mainActivity, (Class<?>) FloatingOverlayService.class);
                                    try {
                                        boolean z3 = FloatingOverlayService.x;
                                        if (FloatingOverlayService.x) {
                                            mainActivity.stopService(intent);
                                        } else {
                                            mainActivity.startService(intent);
                                        }
                                    } catch (Throwable th) {
                                        String message = th.getMessage();
                                        if (message == null) {
                                            message = "Overlay unavailable";
                                        }
                                        Toast.makeText(mainActivity, message, 0).show();
                                    }
                                } else {
                                    try {
                                        mainActivity.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + mainActivity.getPackageName())));
                                        Toast.makeText(mainActivity, "Allow 'Display over other apps' then tap Floating again", 1).show();
                                    } catch (Throwable unused) {
                                        Toast.makeText(mainActivity, "Open App Info > Display over other apps", 1).show();
                                    }
                                }
                                mainActivity.g.postDelayed(new r1(mainActivity, 7), 200L);
                            }
                            return true;
                        }
                    });
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(B(46), B(46), 8388693);
                    layoutParams.bottomMargin = B(78);
                    layoutParams.setMarginEnd(B(14));
                    viewGroup.addView(imageView3, layoutParams);
                    this.w0 = imageView3;
                } else {
                    n1(imageView);
                    imageView.bringToFront();
                }
            } else {
                ImageView imageView4 = this.w0;
                if (imageView4 != null) {
                    viewGroup.removeView(imageView4);
                }
                this.w0 = null;
            }
        }
        LinearLayout linearLayout = new LinearLayout(this);
        int i = 17;
        linearLayout.setGravity(17);
        int i2 = 6;
        linearLayout.setPadding(B(6), B(5), B(6), B(5));
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-231660471, -233303768});
        gradientDrawable2.setCornerRadius(B(24));
        gradientDrawable2.setStroke(B(1), 2057799887);
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable2, a1(24, 32, 4)});
        int iB = B(2);
        int iB2 = B(1);
        int iB3 = B(2);
        int iB4 = B(14);
        layerDrawable.setLayerInset(1, iB, iB2, iB3, iB4 < 1 ? 1 : iB4);
        linearLayout.setBackground(layerDrawable);
        linearLayout.setElevation(B(12));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.setMargins(B(10), B(6), B(10), B(10));
        L().addView(linearLayout, layoutParams2);
        List listT = m.t(new p6("Home", "nav_home", "nav_home"), new p6("Dashboard", "nav_dashboard", "nav_dashboard"), new p6("Team", "nav_teams", "nav_team"), new p6("Settings", "nav_settings", "nav_settings"));
        Paint paint = new Paint();
        paint.setTextSize(TypedValue.applyDimension(2, 11.5f, getResources().getDisplayMetrics()));
        paint.setTypeface(Typeface.DEFAULT_BOLD);
        Iterator it = listT.iterator();
        while (it.hasNext()) {
            p6 p6Var = (p6) it.next();
            final String str = (String) p6Var.a;
            String str2 = (String) p6Var.c;
            final boolean z2 = (str.equals(this.k) || (str.equals("Team") && a1.b(this.k, "Teams"))) ? z : false;
            o.a aVar = o.a.a;
            String strF = o.a.f(str2, str);
            float fMeasureText = paint.measureText(strF) + B(28);
            float fB = B(60);
            if (fMeasureText < fB) {
                fMeasureText = fB;
            }
            LinearLayout linearLayoutW = w();
            linearLayoutW.setGravity(i);
            linearLayoutW.setMinimumHeight(B(54));
            linearLayoutW.setPadding(B(8), B(i2), B(8), B(i2));
            linearLayoutW.setContentDescription(str);
            linearLayoutW.setSelected(z2);
            linearLayoutW.setFocusable(true);
            linearLayoutW.setClickable(true);
            GradientDrawable gradientDrawableP = p(0, 18);
            int i3 = this.d;
            gradientDrawableP.setColor(i3);
            if (z2) {
                gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{956301311, 654293893});
                gradientDrawable.setCornerRadius(B(18));
                gradientDrawable.setStroke(B(1), 1392499384);
            } else {
                gradientDrawable = null;
            }
            linearLayoutW.setBackground(new RippleDrawable(ColorStateList.valueOf(822083583), gradientDrawable, gradientDrawableP));
            linearLayoutW.setOnClickListener(new View.OnClickListener() { // from class: o.q3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    boolean z3 = MainActivity.z0;
                    if (z2) {
                        return;
                    }
                    String str3 = str;
                    MainActivity mainActivity = this;
                    mainActivity.q1(new k1(mainActivity, str3, 1));
                }
            });
            linearLayoutW.setOnTouchListener(new s0(1));
            String str3 = p6Var.b;
            if (z2) {
                str3 = str3 + "_filled";
            }
            int identifier = getResources().getIdentifier(str3, "drawable", getPackageName());
            ImageView imageView5 = new ImageView(this);
            imageView5.setImageResource(identifier);
            imageView5.setColorFilter(z2 ? Color.rgb(255, 204, 152) : -5990730);
            if (z2) {
                imageView5.setScaleX(1.08f);
                imageView5.setScaleY(1.08f);
            }
            linearLayoutW.addView(imageView5, new LinearLayout.LayoutParams(B(21), B(21)));
            F(linearLayoutW, 4);
            if (!z2) {
                i3 = -5990730;
            }
            TextView textViewY = Y(strF, 11, i3, z2);
            textViewY.setMaxLines(1);
            textViewY.setEllipsize(TextUtils.TruncateAt.END);
            textViewY.setGravity(17);
            textViewY.setTextAlignment(4);
            textViewY.setPadding(B(2), 0, B(2), 0);
            textViewY.setAutoSizeTextTypeUniformWithConfiguration(9, 11, 1, 2);
            linearLayoutW.addView(textViewY, new LinearLayout.LayoutParams(-1, -2));
            if (z2 && !a1.b(this.m0, str)) {
                this.m0 = str;
                linearLayoutW.setAlpha(0.72f);
                linearLayoutW.setScaleX(0.94f);
                linearLayoutW.setScaleY(0.94f);
                linearLayoutW.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(200L).setInterpolator(new OvershootInterpolator(1.3f)).start();
            }
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, fMeasureText);
            layoutParams3.setMarginStart(B(2));
            layoutParams3.setMarginEnd(B(2));
            linearLayout.addView(linearLayoutW, layoutParams3);
            z = true;
            i = 17;
            it = it;
            i2 = 6;
        }
    }

    public final void o0(LinearLayout linearLayout, int i) {
        linearLayout.setPadding(B(i), B(i), B(i), B(i));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:65:0x0145  */
    /* JADX WARN: Code duplicated, block: B:76:0x0172  */
    /* JADX WARN: Code duplicated, block: B:77:0x017d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v10, types: [int] */
    /* JADX WARN: Type inference failed for: r10v11 */
    /* JADX WARN: Type inference failed for: r10v23 */
    /* JADX WARN: Type inference failed for: r1v7, types: [android.view.View, android.widget.Button] */
    public final void o1() {
        boolean z;
        char c;
        String str;
        String str2;
        char c2;
        int iRgb;
        JSONArray jSONArrayD = d();
        n0 n0Var = n0.a;
        int iOptInt = n0.m.isNull("running_team_id") ? -1 : n0.m.optInt("running_team_id", -1);
        int i = n0.i;
        boolean z2 = false;
        boolean z3 = i > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7);
        JSONObject jSONObjectOptJSONObject = n0.m.optJSONObject("engine");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = new JSONObject();
        }
        String str3 = "matches_started";
        jSONObjectOptJSONObject.optInt("matches_started", 0);
        String str4 = "matches_completed";
        jSONObjectOptJSONObject.optInt("matches_completed", 0);
        int length = jSONArrayD.length();
        int i2 = 0;
        while (i2 < length) {
            JSONObject jSONObject = jSONArrayD.getJSONObject(i2);
            int iOptInt2 = jSONObject.optInt("id");
            boolean zOptBoolean = jSONObject.optBoolean("running", z2);
            boolean z4 = (z3 && i == iOptInt2 && !zOptBoolean) ? true : z2;
            boolean z5 = (zOptBoolean || z4) ? true : z2;
            String strOptString = z4 ? "STARTING" : jSONObject.optString("status", "IDLE");
            int i3 = length;
            int iOptInt3 = jSONObject.optInt(str3, 0);
            int iOptInt4 = jSONObject.optInt(str4, 0);
            String str5 = str3;
            int iOptInt5 = jSONObject.optInt("groups_created", 0);
            String str6 = str4;
            if (zOptBoolean) {
                String strOptString2 = jSONObject.optString("name", "Team " + iOptInt2);
                String strOptString3 = jSONObject.optString("region");
                StringBuilder sb = new StringBuilder();
                sb.append(strOptString2);
                sb.append(" (");
                sb.append(strOptString3);
                sb.append(") · ");
                sb.append(strOptString);
            } else if (z4) {
                String strOptString4 = jSONObject.optString("name", "Team " + iOptInt2);
                StringBuilder sb2 = new StringBuilder();
                sb2.append(strOptString4);
                sb2.append(" · Preparing...");
            }
            TextView textView = (TextView) this.p.get(Integer.valueOf(iOptInt2));
            if (textView != null) {
                textView.setText(strOptString);
                if (!a1.b(textView.getTag(), strOptString)) {
                    textView.setTag(strOptString);
                    if (strOptString != null) {
                        switch (strOptString) {
                            case "ONLINE":
                            case "IN_TEAM":
                                iRgb = Color.rgb(45, 165, 110);
                                break;
                            case "STOPPED":
                                iRgb = Color.rgb(185, 85, 85);
                                break;
                            case "CONNECTING":
                                iRgb = Color.rgb(210, 145, 50);
                                break;
                            case "SEARCHING":
                            case "IN_MATCH":
                                iRgb = Color.rgb(45, 165, 110);
                                break;
                            case "STARTING":
                                iRgb = Color.rgb(210, 145, 50);
                                break;
                            default:
                                iRgb = -11451810;
                                break;
                        }
                    } else {
                        iRgb = -11451810;
                    }
                    textView.setBackground(p(iRgb, 8));
                    textView.setTextColor(this.d);
                }
            }
            TextView textView2 = (TextView) this.q.get(Integer.valueOf(iOptInt2));
            if (textView2 != null) {
                o.a aVar = o.a.a;
                textView2.setText(o.a.g("team_stats_line", Integer.valueOf(iOptInt3), Integer.valueOf(iOptInt4), Integer.valueOf(iOptInt5)));
            }
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("members");
            if (jSONArrayOptJSONArray == null) {
                jSONArrayOptJSONArray = new JSONArray();
            }
            List list = (List) this.r.get(Integer.valueOf(iOptInt2));
            if (list != null) {
                int i4 = 0;
                for (Object obj : list) {
                    int i5 = i4 + 1;
                    if (i4 < 0) {
                        throw new ArithmeticException("Index overflow has happened.");
                    }
                    TextView textView3 = (TextView) obj;
                    if (i4 < jSONArrayOptJSONArray.length()) {
                        JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i4);
                        o.a aVar2 = o.a.a;
                        textView3.setText(o.a.g("team_acc_status", jSONObject2.optString("status", "IDLE"), Integer.valueOf(jSONObject2.optInt("matches", 0))));
                    }
                    i4 = i5;
                }
            }
            boolean z6 = jSONObject.optBoolean("incomplete", false) || jSONArrayOptJSONArray.length() < 4;
            j4 j4VarX = X(jSONObject.optString("guild_id"));
            boolean zBooleanValue = ((Boolean) j4VarX.a).booleanValue();
            String str7 = (String) j4VarX.b;
            Button button = (Button) this.s.get(Integer.valueOf(iOptInt2));
            if (button != null) {
                if (z5) {
                    c2 = '\b';
                    button.setVisibility(8);
                } else {
                    c = '\b';
                    c2 = '\b';
                    c2 = '\b';
                    if (zBooleanValue) {
                        button.setVisibility(0);
                        button.setEnabled(false);
                        button.setAlpha(0.42f);
                        button.setText(str7);
                        button.setTextColor(Color.rgb(255, 130, 145));
                        GradientDrawable gradientDrawableP = p(this.b, 12);
                        gradientDrawableP.setStroke(B(1), Color.rgb(200, 75, 95));
                        button.setBackground(gradientDrawableP);
                    } else if (z6) {
                        button.setVisibility(0);
                        button.setEnabled(false);
                        button.setAlpha(0.45f);
                        button.setText("Incomplete (" + jSONArrayOptJSONArray.length() + "/4)");
                        button.setTextColor(Color.rgb(255, 200, 125));
                        GradientDrawable gradientDrawableP2 = p(this.b, 12);
                        gradientDrawableP2.setStroke(B(1), Color.rgb(180, 130, 70));
                        button.setBackground(gradientDrawableP2);
                    } else {
                        z = false;
                        button.setVisibility(0);
                        boolean z7 = (iOptInt > 0 && iOptInt != iOptInt2) || (z3 && i != iOptInt2);
                        button.setEnabled(!z7);
                        button.setAlpha(z7 ? 0.35f : 1.0f);
                        button.setTextColor(this.a);
                        button.setBackground(N(12));
                        if (z7) {
                            o.a aVar3 = o.a.a;
                            str = "team_locked_btn";
                            str2 = "Locked (1 Team Active)";
                        } else {
                            o.a aVar4 = o.a.a;
                            str = "btn_play";
                            str2 = "Play";
                        }
                        button.setText(o.a.f(str, str2));
                    }
                }
                z = false;
                c = c2;
            } else {
                z = false;
                c = '\b';
            }
            ?? r1 = (Button) this.t.get(Integer.valueOf(iOptInt2));
            ?? r10 = c;
            if (r1 != 0) {
                if (z5) {
                    r10 = z;
                }
                r1.setVisibility(r10);
            }
            i2++;
            z2 = z;
            length = i3;
            jSONArrayD = jSONArrayD;
            str3 = str5;
            str4 = str6;
        }
        v0();
        m1();
        w0();
    }

    @Override // android.app.Activity
    public final void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 2003) {
            this.g.postDelayed(new z(this, SystemClock.elapsedRealtime() - this.b0, 1), 250L);
        }
    }

    @Override // android.app.Activity
    public final void onBackPressed() {
        if (!this.l || !l1()) {
            super.onBackPressed();
        } else {
            this.k = "Team";
            B0();
        }
    }

    @Override // android.app.Activity
    public final void onCreate(Bundle bundle) {
        int i = 10;
        super.onCreate(bundle);
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        SecureRuntime.checkIntegrity(applicationContext);
        o.a aVar = o.a.a;
        Context applicationContext2 = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext2);
        aVar.a(applicationContext2);
        getWindow().setStatusBarColor(this.a);
        getWindow().setNavigationBarColor(this.a);
        final boolean z = false;
        if (!this.k0) {
            this.k0 = true;
            AtomicBoolean atomicBoolean = new AtomicBoolean(false);
            Iterator it = m.t("https://ipwho.is/", "https://ipapi.co/country/", "https://api.country.is/").iterator();
            while (it.hasNext()) {
                new Thread(new q1((String) it.next(), atomicBoolean, this, 3)).start();
            }
        }
        n0 n0Var = n0.a;
        Context applicationContext3 = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext3);
        final Context applicationContext4 = applicationContext3.getApplicationContext();
        final Function1 function1 = null;
        n0.c.execute(new Runnable() { // from class: o.y
            @Override // java.lang.Runnable
            public final void run() {
                Context context = applicationContext4;
                a1.d(context);
                boolean zSyncDevicePolicyIfDue = SecureRuntime.syncDevicePolicyIfDue(context, z);
                n0 n0Var2 = n0.a;
                if (n0.d()) {
                    n0.b.execute(new k0(context, zSyncDevicePolicyIfDue, 0));
                }
                Function1 function2 = function1;
                if (function2 != null) {
                    function2.invoke(Boolean.valueOf(zSyncDevicePolicyIfDue));
                }
            }
        });
        if (bundle != null && n0.d() && e0() && l1()) {
            B0();
            this.g.postDelayed(this.v0, 1000L);
            if (this.c0) {
                return;
            }
            this.c0 = true;
            this.g.postDelayed(new r1(this, 13), 500L);
            return;
        }
        if (bundle == null) {
            boolean z2 = BotForegroundService.j;
            if (!BotForegroundService.j && n0.i <= 0) {
                z0 = false;
                Context applicationContext5 = getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext5);
                SecureSessionStore.clearSessionKey(applicationContext5);
            }
        }
        y0();
        L().setGravity(17);
        o0(L(), 28);
        FrameLayout frameLayout = new FrameLayout(this);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{872397701, 442976636, 1380640});
        gradientDrawable.setShape(1);
        frameLayout.setBackground(gradientDrawable);
        frameLayout.setAlpha(0.0f);
        frameLayout.setScaleX(0.6f);
        frameLayout.setScaleY(0.6f);
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(imageView.getResources().getIdentifier("crest", "drawable", getPackageName()));
        imageView.setAlpha(0.0f);
        imageView.setScaleX(0.5f);
        imageView.setScaleY(0.5f);
        imageView.setRotation(-12.0f);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(B(92), B(92), 17));
        L().addView(frameLayout, B(136), B(136));
        F(L(), 20);
        TextView textViewY = Y("", 30, this.d, true);
        textViewY.setGravity(17);
        textViewY.setLetterSpacing(0.04f);
        L().addView(textViewY);
        F(L(), 6);
        o.a aVar2 = o.a.a;
        String strF = o.a.f("splash_tagline", "SECURE RUNTIME  ·  ROSTER  ·  ENGINE");
        int i2 = this.c;
        TextView textViewY2 = Y(strF, 11, i2, true);
        textViewY2.setGravity(17);
        textViewY2.setLetterSpacing(0.14f);
        textViewY2.setAlpha(0.0f);
        textViewY2.setTranslationY(B(10));
        L().addView(textViewY2);
        F(L(), 28);
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setBackground(p(this.b, 99));
        frameLayout2.setAlpha(0.0f);
        View view = new View(this);
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-7446878, i2});
        gradientDrawable2.setCornerRadius(B(99));
        view.setBackground(gradientDrawable2);
        frameLayout2.addView(view, new FrameLayout.LayoutParams(0, -1));
        L().addView(frameLayout2, B(200), B(6));
        F(L(), 10);
        TextView textViewY3 = Y(o.a.f("splash_loading", "Loading secure Python runtime..."), 12, this.e, false);
        textViewY3.setGravity(17);
        textViewY3.setAlpha(0.0f);
        L().addView(textViewY3);
        frameLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(550L).start();
        imageView.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).rotation(0.0f).setDuration(650L).setInterpolator(new OvershootInterpolator(1.2f)).start();
        String strAppTitle = SecureRuntime.appTitle(this);
        int length = strAppTitle.length();
        Handler handler = this.g;
        if (1 <= length) {
            int i3 = 1;
            while (true) {
                handler.postDelayed(new l0(textViewY, strAppTitle, i3), (((long) i3) * 55) + 180);
                if (i3 == length) {
                    break;
                } else {
                    i3++;
                }
            }
        }
        handler.postDelayed(new n3(textViewY2, frameLayout2, textViewY3, this, view), 620L);
        handler.postDelayed(new j0(textViewY3, this, i), 1350L);
        m4 m4Var = new m4();
        m4 m4Var2 = new m4();
        new Thread(new j0(this, new f3(m4Var, m4Var2, this), 4)).start();
        handler.postDelayed(new q1(m4Var2, m4Var, this, 2), 1680L);
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        this.g.removeCallbacksAndMessages(null);
        A(this.d0);
        A(this.g0);
        A(this.h0);
        A(this.f0);
        A(this.s0);
        A(this.n0);
        A(this.p0);
        this.d0 = null;
        this.g0 = null;
        this.h0 = null;
        this.f0 = null;
        this.s0 = null;
        this.n0 = null;
        this.p0 = null;
        super.onDestroy();
    }

    @Override // android.app.Activity
    public final void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        a1.g("permissions", strArr);
        a1.g("grantResults", iArr);
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 2001) {
            boolean z = this.a0;
            this.a0 = false;
            boolean zR = R();
            Handler handler = this.g;
            if (z && zR && !W()) {
                handler.postDelayed(new r1(this, 10), 350L);
            } else if (l1() && a1.b(this.k, "Settings") && !this.l) {
                handler.post(new r1(this, 11));
            }
        }
    }

    @Override // android.app.Activity
    public final void onResume() {
        super.onResume();
        if (this.c0 && !E0) {
            this.g.postDelayed(new r1(this, 14), 450L);
        }
        if (l1() && a1.b(this.k, "Settings") && !this.l) {
            AlertDialog alertDialog = this.g0;
            if (alertDialog == null || !alertDialog.isShowing()) {
                AlertDialog alertDialog2 = this.h0;
                if (alertDialog2 == null || !alertDialog2.isShowing()) {
                    B0();
                }
            }
        }
    }

    public final GradientDrawable p(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(B(i2));
        return gradientDrawable;
    }

    public final void p0() {
        this.p.clear();
        this.q.clear();
        this.r.clear();
        this.s.clear();
        this.t.clear();
        this.u = null;
        this.w = null;
        this.x = null;
        this.y = null;
        this.z = null;
        this.A = null;
        this.B = null;
        this.C = null;
        this.E = null;
        this.F = null;
        this.G = null;
        this.H = null;
        this.I = null;
        this.J = null;
        this.K = null;
        this.L = null;
        this.M = null;
        this.N = null;
        this.O = null;
        this.R = null;
        this.T = null;
        this.P = null;
        this.Q = null;
        this.v = true;
        y0();
        ScrollView scrollView = new ScrollView(this);
        L().addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.j = w();
        o0(J(), 18);
        J().setFocusableInTouchMode(true);
        scrollView.addView(J());
    }

    public final void p1() {
        TextView textView = this.G;
        if (textView == null) {
            return;
        }
        TextView textView2 = this.H;
        n0 n0Var = n0.a;
        JSONObject jSONObjectOptJSONObject = n0.m.optJSONObject("engine");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = new JSONObject();
        }
        JSONObject jSONObjectOptJSONObject2 = n0.m.optJSONObject("live_summary");
        if (jSONObjectOptJSONObject2 == null) {
            jSONObjectOptJSONObject2 = new JSONObject();
        }
        int iOptInt = jSONObjectOptJSONObject2.optInt("uptime_sec", jSONObjectOptJSONObject.optInt("uptime", 0));
        int iOptInt2 = jSONObjectOptJSONObject2.optInt("match_complete", 0);
        int iZ = z();
        if (iZ <= 0 && n0.j != 7 && n0.j != 9 && K().contains("mc_timer_tid")) {
            K().edit().remove("mc_timer_tid").remove("mc_timer_start_ms").apply();
        }
        if (iOptInt2 > 0) {
            textView.setText(String.valueOf(iOptInt2));
            textView.setTextColor(Color.rgb(52, 227, 154));
            if (textView2 != null) {
                o.a aVar = o.a.a;
                textView2.setText(o.a.f("dash_mc_done_sub", "✓ Match completed"));
            }
            if (textView2 != null) {
                textView2.setTextColor(Color.rgb(120, 240, 185));
                return;
            }
            return;
        }
        if (iZ <= 0) {
            textView.setText("0");
            textView.setTextColor(Color.rgb(190, 140, 255));
            if (textView2 != null) {
                o.a aVar2 = o.a.a;
                textView2.setText(o.a.f("dash_mc_min_sub", "⏳ Min 09:00 wait"));
            }
            if (textView2 != null) {
                textView2.setTextColor(this.e);
                return;
            }
            return;
        }
        int iU0 = u0(iZ, iOptInt);
        textView.setText(E(iU0));
        if (iU0 > 0) {
            textView.setTextColor(Color.rgb(212, 168, 255));
            if (textView2 != null) {
                o.a aVar3 = o.a.a;
                textView2.setText(o.a.f("dash_mc_wait_sub", "⏳ 0 done · Min 09:00"));
            }
            if (textView2 != null) {
                textView2.setTextColor(Color.rgb(255, 200, 125));
                return;
            }
            return;
        }
        textView.setTextColor(Color.rgb(255, 198, 95));
        if (textView2 != null) {
            o.a aVar4 = o.a.a;
            textView2.setText(o.a.f("dash_mc_ready_soon_sub", "⏳ 0 done · Finishing..."));
        }
        if (textView2 != null) {
            textView2.setTextColor(Color.rgb(255, 215, 140));
        }
    }

    public final void q(String str, JSONObject jSONObject, Function1 function1) {
        n0 n0Var = n0.a;
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        n0Var.a(applicationContext, str, jSONObject, new n1(this, function1, 1));
    }

    public final String q0() {
        String upperCase;
        String upperCase2;
        String strOptString;
        String string;
        String string2;
        String string3;
        String string4 = K().getString("preferred_server", "");
        String upperCase3 = null;
        if (string4 == null || (string3 = e6.F(string4).toString()) == null) {
            upperCase = null;
        } else {
            upperCase = string3.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase);
        }
        if (upperCase == null) {
            upperCase = "";
        }
        List list = this.j0;
        if (list == null || !list.isEmpty()) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                if (a1.b(((j4) it.next()).a, upperCase)) {
                    return upperCase;
                }
            }
        }
        String string5 = K().getString("detected_server", "");
        if (string5 == null || (string2 = e6.F(string5).toString()) == null) {
            upperCase2 = null;
        } else {
            upperCase2 = string2.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase2);
        }
        if (upperCase2 == null) {
            upperCase2 = "";
        }
        if (list == null || !list.isEmpty()) {
            Iterator it2 = list.iterator();
            while (it2.hasNext()) {
                if (a1.b(((j4) it2.next()).a, upperCase2)) {
                    return upperCase2;
                }
            }
        }
        JSONObject jSONObjectC = c();
        if (jSONObjectC != null && (strOptString = jSONObjectC.optString("region", "")) != null && (string = e6.F(strOptString).toString()) != null) {
            upperCase3 = string.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase3);
        }
        String str = upperCase3 != null ? upperCase3 : "";
        if (list != null && list.isEmpty()) {
            return "IND";
        }
        Iterator it3 = list.iterator();
        while (it3.hasNext()) {
            if (a1.b(((j4) it3.next()).a, str)) {
                return str;
            }
        }
        return "IND";
    }

    public final void q1(Function0 function0) {
        if (l1()) {
            new Thread(new w2(this, function0, 0)).start();
        } else {
            G();
        }
    }

    public final LinearLayout r() {
        LinearLayout linearLayoutW = w();
        linearLayoutW.setBackground(M(-8231000, 20));
        linearLayoutW.setElevation(B(4));
        o0(linearLayoutW, 16);
        J().addView(linearLayoutW);
        F(J(), 12);
        return linearLayoutW;
    }

    public final Button r0(String str, float f, int i, int i2, int i3, Function0 function0) {
        Button button = new Button(this);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(f);
        button.setMaxLines(2);
        button.setSingleLine(false);
        button.setGravity(17);
        button.setPadding(B(10), B(i3), B(10), B(i3));
        button.setMinimumHeight(B(i2));
        button.setTextColor(-1);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        button.setShadowLayer(B(4), 0.0f, 0.0f, Color.argb(175, 0, 245, 255));
        button.setOnClickListener(new h1(function0, 5));
        j(this, button, i);
        button.setOnTouchListener(new s0(1));
        return button;
    }

    public final void s(JSONObject jSONObject) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (!jSONObject.optBoolean("invalid", false)) {
            Toast.makeText(this, "Guild ID can only be changed when marked invalid", 0).show();
            return;
        }
        final String strOptString = jSONObject.optString("guild_id");
        String strOptString2 = jSONObject.optString("name", "Guild");
        String strOptString3 = jSONObject.optString("region", "IND");
        LinearLayout linearLayoutW = w();
        linearLayoutW.setBackground(M(Color.rgb(56, 217, 255), 22));
        o0(linearLayoutW, 20);
        linearLayoutW.setElevation(B(10));
        i(linearLayoutW);
        o.a aVar = o.a.a;
        a0(linearLayoutW, o.a.f("guild_change_kicker", "CHANGE INVALID GUILD ID"), 12, this.c, true);
        a1.d(strOptString2);
        a0(linearLayoutW, strOptString2, 20, this.d, true);
        a0(linearLayoutW, o.a.g("guild_change_old", strOptString, strOptString3), 13, this.e, false);
        F(linearLayoutW, 10);
        final EditText editTextF0 = f0(linearLayoutW, o.a.f("guild_new_uid_hint", "New Valid Guild UID (numbers only)"));
        String strF = o.a.f("guild_change_note", "Your existing team accounts stay safe. Save the new Guild ID, then tap Re-join Team to re-send requests.");
        int i = this.e;
        final TextView textViewY = Y(strF, 12, i, false);
        textViewY.setSingleLine(false);
        linearLayoutW.addView(textViewY);
        F(linearLayoutW, 12);
        final p4 p4Var = new p4();
        p4Var.a = "";
        final p4 p4Var2 = new p4();
        final p4 p4Var3 = new p4();
        final p4 p4Var4 = new p4();
        final Button button = new Button(this);
        m0.c("guild_save_new_id", "Save New Guild ID", button, false, 15.0f);
        int i2 = this.a;
        button.setTextColor(i2);
        Typeface typeface = Typeface.DEFAULT_BOLD;
        button.setTypeface(typeface);
        button.setBackground(N(12));
        button.setOnClickListener(new View.OnClickListener() { // from class: o.e1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws JSONException {
                boolean z = MainActivity.z0;
                MainActivity mainActivity = this.a;
                mainActivity.getClass();
                if (!MainActivity.l1()) {
                    Object obj = p4Var2.a;
                    if (obj == null) {
                        a1.m("dialog");
                        throw null;
                    }
                    MainActivity.A((AlertDialog) obj);
                    mainActivity.G();
                    return;
                }
                EditText editText = editTextF0;
                String string = e6.F(editText.getText().toString()).toString();
                Pattern patternCompile = Pattern.compile("[0-9]+");
                a1.f("compile(...)", patternCompile);
                a1.g("input", string);
                if (!patternCompile.matcher(string).matches()) {
                    a aVar2 = a.a;
                    editText.setError(a.f("guild_err_uid", "Enter a numeric Guild UID"));
                    return;
                }
                String str = strOptString;
                if (string.equals(str)) {
                    editText.setError("Enter a different Guild UID");
                    return;
                }
                Button button2 = button;
                button2.setEnabled(false);
                button2.setAlpha(0.6f);
                JSONObject jSONObjectPut = new JSONObject().put("old_guild_id", str).put("new_guild_id", string);
                a1.f("put(...)", jSONObjectPut);
                mainActivity.q("change_invalid_guild_id", jSONObjectPut, new s2(mainActivity, p4Var, string, editText, p4Var3, p4Var4, textViewY, button2));
            }
        });
        p4Var3.a = button;
        button.setOnTouchListener(new s0(1));
        Object obj = p4Var3.a;
        if (obj == null) {
            a1.m("saveIdBtn");
            throw null;
        }
        linearLayoutW.addView((Button) obj, new LinearLayout.LayoutParams(-1, B(46)));
        Button button2 = new Button(this);
        m0.c("guild_rejoin_resend_btn", "Re-join Team · Re-send Request", button2, false, 15.0f);
        button2.setTextColor(this.d);
        button2.setTypeface(typeface);
        button2.setBackground(N0(Color.rgb(52, 227, 154), 12));
        button2.setVisibility(8);
        button2.setOnClickListener(new f1(p4Var, this, p4Var2));
        p4Var4.a = button2;
        button2.setOnTouchListener(new s0(1));
        Object obj2 = p4Var4.a;
        if (obj2 == null) {
            a1.m("rejoinBtn");
            throw null;
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, B(48));
        layoutParams.topMargin = B(8);
        linearLayoutW.addView((Button) obj2, layoutParams);
        F(linearLayoutW, 8);
        Button button3 = new Button(this);
        m0.c("btn_close", "Close", button3, false, 14.0f);
        button3.setTextColor(i);
        GradientDrawable gradientDrawableP = p(i2, 12);
        gradientDrawableP.setStroke(B(1), -11451810);
        button3.setBackground(gradientDrawableP);
        button3.setOnClickListener(new g1(this, p4Var2, 0));
        linearLayoutW.addView(button3, new LinearLayout.LayoutParams(-1, B(42)));
        p4Var2.a = Y0(linearLayoutW, true);
    }

    public final void s0() {
        EditText editText;
        String string;
        EditText editText2;
        Editable text;
        View decorView = getWindow().getDecorView();
        a1.f("getDecorView(...)", decorView);
        i(decorView);
        if (l1() && !this.l) {
            B0();
            return;
        }
        if (l1() || (editText = this.i0) == null || !editText.isAttachedToWindow()) {
            return;
        }
        EditText editText3 = this.i0;
        if (editText3 == null || (text = editText3.getText()) == null || (string = text.toString()) == null) {
            string = "";
        }
        G();
        if (string.length() <= 0 || (editText2 = this.i0) == null) {
            return;
        }
        editText2.setText(string);
    }

    public final void t(boolean z) {
        String str;
        int i = 1;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        AlertDialog alertDialog = this.s0;
        if (alertDialog == null || !alertDialog.isShowing()) {
            AlertDialog alertDialog2 = this.d0;
            if (alertDialog2 == null || !alertDialog2.isShowing()) {
                AlertDialog alertDialog3 = this.g0;
                if (alertDialog3 == null || !alertDialog3.isShowing()) {
                    AlertDialog alertDialog4 = this.h0;
                    if (alertDialog4 == null || !alertDialog4.isShowing()) {
                        boolean zW = W();
                        boolean zR = R();
                        if (zW && zR) {
                            if (z) {
                                o.a aVar = o.a.a;
                                Toast.makeText(this, o.a.f("perm_both_already", "perm_both_already"), 0).show();
                                return;
                            }
                            return;
                        }
                        if (zR || Build.VERSION.SDK_INT < 33) {
                            if (zW) {
                                return;
                            }
                            if (z || !this.Z) {
                                O0(false);
                                return;
                            }
                            return;
                        }
                        if ((!z && this.Y) || isFinishing() || isDestroyed()) {
                            return;
                        }
                        AlertDialog alertDialog5 = this.g0;
                        if (alertDialog5 == null || !alertDialog5.isShowing()) {
                            AlertDialog alertDialog6 = this.h0;
                            if (alertDialog6 == null || !alertDialog6.isShowing()) {
                                if (z || !this.Y) {
                                    this.Y = true;
                                    boolean zW2 = W();
                                    LinearLayout linearLayoutW = w();
                                    linearLayoutW.setBackground(M(-8099670, 22));
                                    o0(linearLayoutW, 20);
                                    linearLayoutW.setElevation(B(10));
                                    if (zW2) {
                                        o.a aVar2 = o.a.a;
                                        str = "perm_notif_kicker";
                                    } else {
                                        o.a aVar3 = o.a.a;
                                        str = "perm_step1_kicker";
                                    }
                                    a0(linearLayoutW, o.a.f(str, str), 12, this.c, true);
                                    o.a aVar4 = o.a.a;
                                    a0(linearLayoutW, o.a.f("perm_notif_title", "perm_notif_title"), 20, this.d, true);
                                    F(linearLayoutW, 8);
                                    a0(linearLayoutW, o.a.f("perm_notif_desc", "perm_notif_desc"), 14, this.e, false);
                                    F(linearLayoutW, 14);
                                    p4 p4Var = new p4();
                                    Button button = new Button(this);
                                    m0.c("perm_notif_btn", "perm_notif_btn", button, false, 15.0f);
                                    int i2 = this.a;
                                    button.setTextColor(i2);
                                    button.setTypeface(Typeface.DEFAULT_BOLD);
                                    button.setBackground(N(12));
                                    button.setOnClickListener(new g1(this, p4Var, i));
                                    linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, B(46)));
                                    F(linearLayoutW, 8);
                                    Button button2 = new Button(this);
                                    m0.c("btn_not_now", "btn_not_now", button2, false, 14.0f);
                                    button2.setTextColor(this.e);
                                    GradientDrawable gradientDrawableP = p(i2, 12);
                                    gradientDrawableP.setStroke(B(1), -11451810);
                                    button2.setBackground(gradientDrawableP);
                                    button2.setOnClickListener(new g1(this, p4Var, 2));
                                    linearLayoutW.addView(button2, new LinearLayout.LayoutParams(-1, B(42)));
                                    p4Var.a = new AlertDialog.Builder(this).setView(linearLayoutW).create();
                                    i(linearLayoutW);
                                    Object obj = p4Var.a;
                                    if (obj == null) {
                                        a1.m("dialog");
                                        throw null;
                                    }
                                    ((AlertDialog) obj).setCanceledOnTouchOutside(false);
                                    Object obj2 = p4Var.a;
                                    if (obj2 == null) {
                                        a1.m("dialog");
                                        throw null;
                                    }
                                    ((AlertDialog) obj2).setOnDismissListener(new j1(this, p4Var, 0));
                                    Object obj3 = p4Var.a;
                                    if (obj3 == null) {
                                        a1.m("dialog");
                                        throw null;
                                    }
                                    Window window = ((AlertDialog) obj3).getWindow();
                                    if (window != null) {
                                        window.setBackgroundDrawableResource(android.R.color.transparent);
                                    }
                                    f(linearLayoutW);
                                    Object obj4 = p4Var.a;
                                    if (obj4 == null) {
                                        a1.m("dialog");
                                        throw null;
                                    }
                                    this.g0 = (AlertDialog) obj4;
                                    if (isFinishing() || isDestroyed()) {
                                        return;
                                    }
                                    try {
                                        Object obj5 = p4Var.a;
                                        if (obj5 != null) {
                                            ((AlertDialog) obj5).show();
                                        } else {
                                            a1.m("dialog");
                                            throw null;
                                        }
                                    } catch (Throwable unused) {
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public final void t0(String str) {
        if (!l1()) {
            G();
            return;
        }
        if (e6.z(str)) {
            return;
        }
        this.W = "";
        this.X = false;
        LinearLayout linearLayout = this.N;
        if (linearLayout != null) {
            linearLayout.setVisibility(0);
            GradientDrawable gradientDrawableP = p(this.b, 16);
            gradientDrawableP.setStroke(B(1), Color.rgb(56, 217, 255));
            linearLayout.setBackground(gradientDrawableP);
        }
        ProgressBar progressBar = this.O;
        if (progressBar != null) {
            progressBar.setVisibility(0);
        }
        TextView textView = this.P;
        if (textView != null) {
            textView.setTextColor(Color.rgb(56, 217, 255));
        }
        TextView textView2 = this.P;
        if (textView2 != null) {
            o.a aVar = o.a.a;
            textView2.setText(o.a.f("guild_rejoin_progress", "Re-sending Guild Join Requests..."));
        }
        TextView textView3 = this.Q;
        if (textView3 != null) {
            textView3.setVisibility(0);
        }
        TextView textView4 = this.Q;
        if (textView4 != null) {
            o.a aVar2 = o.a.a;
            textView4.setText(o.a.g("guild_rejoin_sub", str));
        }
        C();
        boolean z = BotForegroundService.j;
        o.a aVar3 = o.a.a;
        q6.a(this, o.a.f("guild_rejoin_progress", "Re-sending Guild Join Requests..."), null, 12);
        JSONObject jSONObjectPut = new JSONObject().put("guild_id", str);
        a1.f("put(...)", jSONObjectPut);
        q("rejoin_guild_teams", jSONObjectPut, new o1(this, str, 0));
    }

    /* JADX WARN: Code duplicated, block: B:66:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:73:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:82:0x0231  */
    /* JADX WARN: Code duplicated, block: B:85:0x0242  */
    /* JADX WARN: Instruction removed from duplicated block: B:73:0x01ea, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v17, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r1v35 */
    public final void u() throws JSONException {
        String str;
        int i;
        int i2;
        int i3;
        String str2;
        StringBuilder sb;
        String strG;
        String strF;
        String strOptString;
        ?? r1 = 0;
        int i4 = 1;
        n0 n0Var = n0.a;
        JSONArray jSONArrayOptJSONArray = n0.m.optJSONArray("jobs");
        String str3 = "";
        if (jSONArrayOptJSONArray == null) {
            str = "";
            break;
        }
        int length = jSONArrayOptJSONArray.length();
        int i5 = 0;
        while (true) {
            if (i5 >= length) {
                str = "";
                break;
            }
            JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i5);
            String strOptString2 = jSONObject.optString("id");
            String strOptString3 = jSONObject.optString("status");
            String strOptString4 = jSONObject.optString("kind");
            int iOptInt = jSONObject.optInt("done", r1);
            int iOptInt2 = jSONObject.optInt("total", 4);
            if (iOptInt2 < i4) {
                iOptInt2 = i4;
            }
            if (a1.b(strOptString3, "running")) {
                this.W = "";
                this.X = r1;
                if (a1.b(strOptString4, "auto_create")) {
                    if (iOptInt <= 0) {
                        o.a aVar = o.a.a;
                        strG = o.a.g("home_creating_progress", Integer.valueOf(i4));
                    } else if (iOptInt < iOptInt2) {
                        o.a aVar2 = o.a.a;
                        strG = o.a.g("home_creating_progress", Integer.valueOf(iOptInt + 1));
                    } else {
                        strG = iOptInt2 + " / " + iOptInt2 + " Created!";
                    }
                    if (iOptInt <= 0) {
                        o.a aVar3 = o.a.a;
                        strF = o.a.g("home_generating_guest", Integer.valueOf(i4));
                    } else if (iOptInt < iOptInt2) {
                        o.a aVar4 = o.a.a;
                        strF = o.a.g("home_generating_guest", Integer.valueOf(iOptInt + i4));
                    } else {
                        o.a aVar5 = o.a.a;
                        strF = o.a.g("notif_verifying_acc", Integer.valueOf(iOptInt2), Integer.valueOf(iOptInt2));
                    }
                } else if (a1.b(strOptString4, "rejoin_guild")) {
                    o.a aVar6 = o.a.a;
                    strG = o.a.f("guild_rejoin_progress", "Re-sending Guild Join Requests...");
                    strF = iOptInt + " / " + iOptInt2 + " accounts processed";
                } else {
                    o.a aVar7 = o.a.a;
                    strG = o.a.g("notif_verifying_acc", Integer.valueOf(iOptInt), Integer.valueOf(iOptInt2));
                    strF = o.a.f("imp_guild_sending_sub", "Verifying & sending guild requests...");
                }
                String str4 = strF;
                str3 = strG;
                str = str4;
                break;
            }
            if (i5 == 0 && !a1.b(strOptString2, this.V)) {
                String strOptString5 = jSONObject.optString("message");
                a1.f("optString(...)", strOptString5);
                if (!e6.z(strOptString5)) {
                    this.V = strOptString2;
                    this.W = jSONObject.optString("message");
                    this.X = false;
                    n0 n0Var2 = n0.a;
                    g1(n0.m);
                    Toast.makeText(this, this.W, 1).show();
                    if (n0.m.isNull("running_team_id") && n0.i <= 0) {
                        boolean z = BotForegroundService.j;
                        q6.b(this);
                    }
                    if (!this.l) {
                        B0();
                    }
                    String strOptString6 = jSONObject.optString("guild_id", "");
                    boolean z2 = a1.b(strOptString4, "auto_create") || a1.b(strOptString4, "check_create") || a1.b(strOptString4, "rejoin_guild");
                    if (z2 && jSONObject.optBoolean("invalid_guild", false) && this.q0.add(strOptString2)) {
                        this.g.post(new q1(this, strOptString6, jSONObject.optString("invalid_guild_reason", "")));
                    } else if (z2 && jSONObject.optBoolean("guild_req_sent", false) && this.o0.add(strOptString2)) {
                        this.g.post(new j0(this, strOptString6, 5));
                    }
                } else if (i5 == 0) {
                    strOptString = jSONObject.optString("error");
                    a1.f("optString(...)", strOptString);
                    if (!e6.z(strOptString)) {
                        this.V = strOptString2;
                        this.W = jSONObject.optString("error");
                        this.X = true;
                        n0 n0Var3 = n0.a;
                        g1(n0.m);
                        Toast.makeText(this, "Error: " + this.W, 1).show();
                        if (n0.m.isNull("running_team_id")) {
                            boolean z3 = BotForegroundService.j;
                            q6.b(this);
                        }
                        if (a1.b(strOptString4, "auto_create")) {
                            this.g.postDelayed(new r1(this, 0), 900L);
                        } else {
                            this.g.postDelayed(new r1(this, 0), 900L);
                        }
                        if (!this.l) {
                            B0();
                        }
                    }
                }
            } else if (i5 == 0 && a1.b(strOptString3, "error") && !a1.b(strOptString2, this.V)) {
                strOptString = jSONObject.optString("error");
                a1.f("optString(...)", strOptString);
                if (!e6.z(strOptString)) {
                    this.V = strOptString2;
                    this.W = jSONObject.optString("error");
                    this.X = true;
                    n0 n0Var4 = n0.a;
                    g1(n0.m);
                    Toast.makeText(this, "Error: " + this.W, 1).show();
                    if (n0.m.isNull("running_team_id") && n0.i <= 0) {
                        boolean z4 = BotForegroundService.j;
                        q6.b(this);
                    }
                    if (a1.b(strOptString4, "auto_create") || a1.b(strOptString4, "check_create")) {
                        this.g.postDelayed(new r1(this, 0), 900L);
                    }
                    if (!this.l) {
                        B0();
                    }
                }
            }
            i5++;
            i4 = 1;
            r1 = 0;
        }
        LinearLayout linearLayout = this.N;
        if (linearLayout == null) {
            return;
        }
        ProgressBar progressBar = this.O;
        TextView textView = this.P;
        TextView textView2 = this.Q;
        if (str3.length() > 0) {
            linearLayout.setVisibility(0);
            GradientDrawable gradientDrawableP = p(this.b, 16);
            gradientDrawableP.setStroke(B(1), this.c);
            linearLayout.setBackground(gradientDrawableP);
            if (progressBar != null) {
                progressBar.setVisibility(0);
            }
            if (textView != null) {
                textView.setTextColor(this.c);
            }
            if (textView != null) {
                textView.setText(str3);
            }
            if (textView2 != null) {
                textView2.setVisibility(str.length() > 0 ? 0 : 8);
            }
            if (textView2 != null) {
                textView2.setText(str);
                return;
            }
            return;
        }
        if (this.W.length() <= 0) {
            linearLayout.setVisibility(8);
            return;
        }
        linearLayout.setVisibility(0);
        if (this.X) {
            i = 134;
            i2 = 255;
            i3 = 107;
        } else {
            i = 154;
            i2 = 52;
            i3 = 227;
        }
        int iRgb = Color.rgb(i2, i3, i);
        GradientDrawable gradientDrawableP2 = p(this.b, 16);
        gradientDrawableP2.setStroke(B(1), iRgb);
        linearLayout.setBackground(gradientDrawableP2);
        if (progressBar != null) {
            progressBar.setVisibility(8);
        }
        if (textView != null) {
            textView.setTextColor(iRgb);
        }
        if (textView != null) {
            if (this.X) {
                str2 = this.W;
                sb = new StringBuilder("✗ ");
            } else {
                str2 = this.W;
                sb = new StringBuilder("✓ ");
            }
            sb.append(str2);
            textView.setText(sb.toString());
        }
        if (textView2 != null) {
            textView2.setVisibility(0);
        }
        if (textView2 != null) {
            textView2.setText(this.X ? "Tap Auto-Create to try again" : "Ready to Play from Dashboard or Team tab");
        }
    }

    public final int u0(int i, int i2) {
        if (i <= 0) {
            return 540;
        }
        int i3 = K().getInt("mc_timer_tid", -1);
        long jCurrentTimeMillis = K().getLong("mc_timer_start_ms", 0L);
        if (i3 != i || jCurrentTimeMillis <= 0) {
            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(i2, 0, 540)) * 1000);
            K().edit().putInt("mc_timer_tid", i).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
        }
        int iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
        if (iCurrentTimeMillis < 0) {
            iCurrentTimeMillis = 0;
        }
        int i4 = 540 - iCurrentTimeMillis;
        if (i4 < 0) {
            return 0;
        }
        return i4;
    }

    public final void v() {
        try {
            Context applicationContext = getApplicationContext();
            a1.f("getApplicationContext(...)", applicationContext);
            SecureRuntime.clearAllSessionData(applicationContext);
        } catch (Exception unused) {
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:229:0x06e9 A[PHI: r3 r4 r10 r13 r18 r20
      0x06e9: PHI (r3v30 int) = (r3v29 int), (r3v31 int) binds: [B:231:0x0700, B:227:0x06e6] A[DONT_GENERATE, DONT_INLINE]
      0x06e9: PHI (r4v31 java.lang.Object) = (r4v30 java.lang.Object), (r4v32 java.lang.Object) binds: [B:231:0x0700, B:227:0x06e6] A[DONT_GENERATE, DONT_INLINE]
      0x06e9: PHI (r10v41 java.lang.String) = (r10v40 java.lang.String), (r10v42 java.lang.String) binds: [B:231:0x0700, B:227:0x06e6] A[DONT_GENERATE, DONT_INLINE]
      0x06e9: PHI (r13v16 java.lang.String) = (r13v15 java.lang.String), (r13v17 java.lang.String) binds: [B:231:0x0700, B:227:0x06e6] A[DONT_GENERATE, DONT_INLINE]
      0x06e9: PHI (r18v8 int) = (r18v7 int), (r18v9 int) binds: [B:231:0x0700, B:227:0x06e6] A[DONT_GENERATE, DONT_INLINE]
      0x06e9: PHI (r20v9 int) = (r20v8 int), (r20v10 int) binds: [B:231:0x0700, B:227:0x06e6] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:270:0x07ff A[PHI: r7 r31 r32
      0x07ff: PHI (r7v15 int) = (r7v14 int), (r7v17 int) binds: [B:272:0x0812, B:268:0x07fc] A[DONT_GENERATE, DONT_INLINE]
      0x07ff: PHI (r31v5 java.lang.String) = (r31v4 java.lang.String), (r31v6 java.lang.String) binds: [B:272:0x0812, B:268:0x07fc] A[DONT_GENERATE, DONT_INLINE]
      0x07ff: PHI (r32v6 java.lang.String) = (r32v5 java.lang.String), (r32v7 java.lang.String) binds: [B:272:0x0812, B:268:0x07fc] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:279:0x08c3  */
    /* JADX WARN: Code duplicated, block: B:280:0x08dc  */
    /* JADX WARN: Failed to find 'out' block for switch in B:201:0x0640. Please report as an issue. */
    /* JADX WARN: Failed to find 'out' block for switch in B:245:0x077c. Please report as an issue. */
    public final void v0() throws JSONException {
        String str;
        int i;
        String str2;
        int i2;
        int i3;
        String str3;
        String str4;
        String str5;
        int i4;
        int iRgb;
        ViewGroup viewGroup;
        int i5;
        String str6;
        String str7;
        int i6;
        int i7;
        int i8;
        int i9;
        int iRgb2;
        int i10;
        int iRgb3;
        String strF;
        Object next;
        int i11;
        String strG;
        Object obj;
        String strF2;
        String str8 = "IN_MATCH";
        String str9 = "  ·  Lv";
        n0 n0Var = n0.a;
        JSONObject jSONObjectOptJSONObject = n0.m.optJSONObject("engine");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = new JSONObject();
        }
        JSONObject jSONObjectOptJSONObject2 = n0.m.optJSONObject("live_summary");
        if (jSONObjectOptJSONObject2 == null) {
            jSONObjectOptJSONObject2 = new JSONObject();
        }
        String strOptString = n0.m.optString("running_region", "IND");
        String strOptString2 = jSONObjectOptJSONObject2.optString("team_name", "");
        if (e6.z(strOptString2)) {
            strOptString2 = "No Team";
        }
        String strOptString3 = jSONObjectOptJSONObject2.optString("guild_id", n0.m.optString("running_guild_id", n0.m.optString("active_guild_id", "—")));
        if (e6.z(strOptString3)) {
            strOptString3 = "—";
        }
        Object obj2 = "ONLINE";
        int iOptInt = jSONObjectOptJSONObject2.optInt("uptime_sec", jSONObjectOptJSONObject.optInt("uptime", 0));
        String str10 = String.format("%02d:%02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(iOptInt / 3600), Integer.valueOf((iOptInt / 60) % 60), Integer.valueOf(iOptInt % 60)}, 3));
        int iOptInt2 = jSONObjectOptJSONObject2.optInt("total_bots", 4);
        if (iOptInt2 < 1) {
            iOptInt2 = 1;
        }
        int iOptInt3 = jSONObjectOptJSONObject2.optInt("online_bots", 0);
        int iOptInt4 = jSONObjectOptJSONObject2.optInt("groups_created", 0);
        int iOptInt5 = jSONObjectOptJSONObject2.optInt("match_started", 0);
        Object obj3 = "SEARCHING";
        jSONObjectOptJSONObject2.optInt("match_complete", 0);
        TextView textView = this.E;
        if (textView != null) {
            o.a aVar = o.a.a;
            textView.setText(o.a.g("dash_guild_line", strOptString, strOptString3, strOptString2, str10));
        }
        TextView textView2 = this.F;
        if (textView2 != null) {
            textView2.setText(String.valueOf(iOptInt5));
        }
        p1();
        TextView textView3 = this.I;
        if (textView3 != null) {
            textView3.setText(String.valueOf(iOptInt4));
        }
        int iJ1 = -1;
        int iOptInt6 = n0.m.isNull("running_team_id") ? -1 : n0.m.optInt("running_team_id", -1);
        int i12 = n0.i;
        boolean z = i12 > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7);
        int i13 = iOptInt6 > 0 ? iOptInt6 : z ? i12 : -1;
        int i14 = i13 > 0 ? iOptInt2 : iOptInt3;
        List listK1 = k1();
        if (i13 > 0) {
            iJ1 = j1(i13);
        }
        TextView textView4 = this.w;
        if (textView4 != null) {
            textView4.setText(i13 > 0 ? "1" : "0");
        }
        TextView textView5 = this.x;
        String str11 = strOptString2;
        String str12 = "/";
        if (textView5 != null) {
            if (i13 > 0) {
                strF2 = "Team " + iJ1 + " · " + i14 + "/" + iOptInt2 + " bots";
            } else {
                o.a aVar2 = o.a.a;
                strF2 = o.a.f("dash_idle", "Idle");
            }
            textView5.setText(strF2);
        } else {
            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject2;
            iOptInt6 = iOptInt6;
        }
        String str13 = "status";
        String str14 = "STARTING";
        if (listK1.isEmpty()) {
            str = "/";
            i = i14;
            str13 = "status";
            str2 = "dash_idle";
            i2 = iOptInt2;
            i3 = 0;
        } else {
            Iterator it = listK1.iterator();
            while (true) {
                if (!it.hasNext()) {
                    i2 = iOptInt2;
                    next = null;
                    break;
                }
                next = it.next();
                Iterator it2 = it;
                i2 = iOptInt2;
                if (((JSONObject) next).optInt("id") == this.D) {
                    break;
                }
                it = it2;
                iOptInt2 = i2;
            }
            JSONObject jSONObject = (JSONObject) next;
            if (jSONObject == null) {
                Iterator it3 = listK1.iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        str = str12;
                        i = i14;
                        obj = null;
                        break;
                    }
                    Object next2 = it3.next();
                    Iterator it4 = it3;
                    int iOptInt7 = ((JSONObject) next2).optInt("id");
                    n0 n0Var2 = n0.a;
                    obj = next2;
                    str = str12;
                    i = i14;
                    if (iOptInt7 == n0.m.optInt("selected_team_id", -1)) {
                        break;
                    }
                    it3 = it4;
                    str12 = str;
                    i14 = i;
                }
                jSONObject = (JSONObject) obj;
                if (jSONObject == null) {
                    jSONObject = (JSONObject) l.v(listK1);
                }
            } else {
                str = "/";
                i = i14;
            }
            JSONObject jSONObject2 = jSONObject;
            int iOptInt8 = jSONObject2.optInt("id", -1);
            int iI1 = i1(jSONObject2);
            M0(iOptInt8);
            String strOptString4 = jSONObject2.optString("region", strOptString);
            JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray("members");
            int length = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.length() : 4;
            str2 = "dash_idle";
            int iOptInt9 = jSONObject2.optInt("matches_started", 0);
            String strOptString5 = (z && i12 == iOptInt8 && !jSONObject2.optBoolean("running", false)) ? str14 : jSONObject2.optString("status", "IDLE");
            TextView textView6 = this.y;
            if (textView6 != null) {
                textView6.setText(jSONObject2.optString("name", "Team " + iI1));
            }
            TextView textView7 = this.z;
            if (textView7 != null) {
                o.a aVar3 = o.a.a;
                textView7.setText(o.a.g("dash_team_sub", strOptString4, Integer.valueOf(length), Integer.valueOf(iOptInt9)));
            }
            TextView textView8 = this.A;
            if (textView8 != null) {
                textView8.setText(strOptString5);
                a1.d(strOptString5);
                textView8.setBackground(p(c1(strOptString5), 8));
                textView8.setTextColor(this.d);
            }
            Button button = this.B;
            if (button == null) {
                i11 = 0;
            } else {
                boolean z2 = jSONObject2.optBoolean("incomplete", false) || length < 4;
                j4 j4VarX = X(jSONObject2.optString("guild_id"));
                boolean zBooleanValue = ((Boolean) j4VarX.a).booleanValue();
                String str15 = (String) j4VarX.b;
                if (i13 > 0) {
                    button.setVisibility(8);
                    i11 = 0;
                } else {
                    if (zBooleanValue) {
                        button.setVisibility(0);
                        button.setEnabled(false);
                        button.setAlpha(0.42f);
                        button.setText(str15 + " — Fix Required");
                        button.setTextColor(Color.rgb(255, 130, 145));
                        GradientDrawable gradientDrawableP = p(this.b, 12);
                        gradientDrawableP.setStroke(B(1), Color.rgb(200, 75, 95));
                        button.setBackground(gradientDrawableP);
                        button.setOnClickListener(null);
                    } else if (z2) {
                        button.setVisibility(0);
                        button.setEnabled(false);
                        button.setAlpha(0.45f);
                        button.setText("Incomplete Team (" + length + "/4)");
                        button.setTextColor(Color.rgb(255, 200, 125));
                        GradientDrawable gradientDrawableP2 = p(this.b, 12);
                        gradientDrawableP2.setStroke(B(1), Color.rgb(180, 130, 70));
                        button.setBackground(gradientDrawableP2);
                        button.setOnClickListener(null);
                    } else {
                        button.setVisibility(0);
                        button.setEnabled(true);
                        button.setAlpha(1.0f);
                        button.setTextColor(this.a);
                        button.setBackground(N(12));
                        o.a aVar4 = o.a.a;
                        button.setText(o.a.g("dash_play_team", Integer.valueOf(iI1)));
                        i11 = 0;
                        button.setOnClickListener(new v1(this, iOptInt8, 0));
                    }
                    i11 = 0;
                }
            }
            Button button2 = this.C;
            if (button2 == null) {
                i3 = i11;
            } else if (i13 > 0) {
                button2.setVisibility(i11);
                if (i13 == iOptInt8) {
                    o.a aVar5 = o.a.a;
                    strG = o.a.g("dash_stop_team", Integer.valueOf(iJ1));
                } else {
                    o.a aVar6 = o.a.a;
                    strG = o.a.g("dash_stop_active", Integer.valueOf(iJ1));
                }
                button2.setText(strG);
                i3 = 0;
                button2.setOnClickListener(new w1(this, i13, i3));
            } else {
                i3 = i11;
                button2.setVisibility(8);
            }
        }
        JSONObject jSONObject3 = jSONObjectOptJSONObject2;
        int iOptInt10 = jSONObject3.optInt("grp_count", i3);
        int iOptInt11 = jSONObject3.optInt("fail_count", i3);
        String strOptString6 = jSONObject3.optString("squad_now", "Idle");
        TextView textView9 = this.J;
        if (textView9 != null) {
            if (iOptInt6 > 0) {
                strF = "Team " + j1(iOptInt6);
            } else if (str11.equals("No Team")) {
                o.a aVar7 = o.a.a;
                strF = o.a.f("dash_no_active_squad", "No Active Squad");
            } else {
                o.a aVar8 = o.a.a;
                strF = str11 + " (" + o.a.f(str2, "Idle") + ")";
            }
            textView9.setText(strF);
        }
        TextView textView10 = this.K;
        if (textView10 != null) {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
            g(spannableStringBuilder, "On: ", this.e, false);
            StringBuilder sb = new StringBuilder();
            sb.append(i);
            String str16 = str;
            sb.append(str16);
            int i15 = i2;
            sb.append(i15);
            sb.append("   ");
            g(spannableStringBuilder, sb.toString(), Color.rgb(52, 227, 154), true);
            g(spannableStringBuilder, "Grp: ", this.e, false);
            g(spannableStringBuilder, iOptInt10 + str16 + i15 + "   ", Color.rgb(56, 217, 255), true);
            g(spannableStringBuilder, "Fail: ", this.e, false);
            g(spannableStringBuilder, iOptInt11 + "/6", iOptInt11 > 0 ? Color.rgb(255, 107, 134) : this.e, true);
            textView10.setText(spannableStringBuilder);
        }
        TextView textView11 = this.L;
        if (textView11 != null) {
            o.a aVar9 = o.a.a;
            textView11.setText(o.a.g("dash_now_status", strOptString6));
        }
        LinearLayout linearLayout = this.M;
        if (linearLayout != null) {
            JSONArray jSONArrayOptJSONArray2 = jSONObject3.optJSONArray("bots");
            if (jSONArrayOptJSONArray2 == null) {
                jSONArrayOptJSONArray2 = new JSONArray();
            }
            if (jSONArrayOptJSONArray2.length() == 0) {
                if (a1.b(linearLayout.getTag(), "EMPTY")) {
                    return;
                }
                linearLayout.setTag("EMPTY");
                linearLayout.removeAllViews();
                o.a aVar10 = o.a.a;
                TextView textViewY = Y(o.a.f("dash_no_running_team", "No team currently running. Press Play on a team to view live bot status."), 13, this.e, false);
                textViewY.setSingleLine(false);
                linearLayout.addView(textViewY);
                return;
            }
            StringBuilder sb2 = new StringBuilder();
            int length2 = jSONArrayOptJSONArray2.length();
            int i16 = 0;
            while (true) {
                str3 = "uid";
                if (i16 >= length2) {
                    break;
                }
                sb2.append(jSONArrayOptJSONArray2.getJSONObject(i16).optString("uid", "—"));
                sb2.append(',');
                i16++;
            }
            String str17 = "—";
            String string = sb2.toString();
            a1.f("toString(...)", string);
            Object tag = linearLayout.getTag();
            j4 j4Var = tag instanceof j4 ? (j4) tag : null;
            String str18 = "OFFLINE";
            if (j4Var != null && a1.b(j4Var.a, string)) {
                List list = (List) j4Var.b;
                int i17 = 0;
                for (int length3 = jSONArrayOptJSONArray2.length(); i17 < length3 && i17 < list.size(); length3 = i5) {
                    JSONObject jSONObject4 = jSONArrayOptJSONArray2.getJSONObject(i17);
                    String strOptString7 = jSONObject4.optString("uid", str17);
                    int iOptInt12 = jSONObject4.optInt("level", 2);
                    String str19 = str13;
                    String strOptString8 = jSONObject4.optString(str19, "OFFLINE");
                    j4 j4Var2 = (j4) list.get(i17);
                    TextView textView12 = (TextView) j4Var2.a;
                    TextView textView13 = (TextView) j4Var2.b;
                    int i18 = i17 + 1;
                    List list2 = list;
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append(i18);
                    sb3.append(".  ");
                    sb3.append(strOptString7);
                    String str20 = str9;
                    sb3.append(str20);
                    sb3.append(iOptInt12);
                    String string2 = sb3.toString();
                    if (!a1.b(textView12.getText().toString(), string2)) {
                        textView12.setText(string2);
                    }
                    if (a1.b(textView13.getTag(), strOptString8)) {
                        i5 = length3;
                        i18 = i18;
                        obj2 = obj2;
                        str6 = str8;
                        str7 = str14;
                    } else {
                        textView13.setTag(strOptString8);
                        textView13.setText(strOptString8);
                        if (strOptString8 != null) {
                            switch (strOptString8.hashCode()) {
                                case -1958892973:
                                    i5 = length3;
                                    i18 = i18;
                                    obj2 = obj2;
                                    str6 = str8;
                                    str7 = str14;
                                    i6 = 255;
                                    if (strOptString8.equals(obj2)) {
                                        iRgb2 = Color.rgb(56, 217, i6);
                                    }
                                    i9 = iRgb2;
                                    i8 = 8;
                                    break;
                                case -1608328905:
                                    i5 = length3;
                                    str6 = str8;
                                    str7 = str14;
                                    i6 = 255;
                                    i18 = i18;
                                    obj2 = obj2;
                                    if (strOptString8.equals("IN_TEAM")) {
                                        iRgb2 = Color.rgb(56, 217, i6);
                                    }
                                    i9 = iRgb2;
                                    i8 = 8;
                                    break;
                                case -290559304:
                                    i5 = length3;
                                    str6 = str8;
                                    str7 = str14;
                                    i6 = 255;
                                    if (strOptString8.equals("CONNECTING")) {
                                        i10 = 90;
                                        iRgb3 = Color.rgb(i6, 160, i10);
                                        i9 = iRgb3;
                                        i8 = 8;
                                        i18 = i18;
                                        obj2 = obj2;
                                    } else {
                                        i18 = i18;
                                        obj2 = obj2;
                                    }
                                    break;
                                case 269844762:
                                    i5 = length3;
                                    Object obj4 = obj3;
                                    str6 = str8;
                                    str7 = str14;
                                    if (strOptString8.equals(obj4)) {
                                        obj3 = obj4;
                                        iRgb3 = Color.rgb(255, 189, 92);
                                        i9 = iRgb3;
                                        i8 = 8;
                                        i18 = i18;
                                        obj2 = obj2;
                                    } else {
                                        obj3 = obj4;
                                        i7 = 134;
                                        i6 = 255;
                                        iRgb2 = Color.rgb(i6, 107, i7);
                                        i9 = iRgb2;
                                        i8 = 8;
                                    }
                                    break;
                                case 1674845707:
                                    str6 = str8;
                                    str7 = str14;
                                    if (strOptString8.equals(str6)) {
                                        i5 = length3;
                                        iRgb3 = Color.rgb(52, 227, 154);
                                        i9 = iRgb3;
                                        i8 = 8;
                                        i18 = i18;
                                        obj2 = obj2;
                                    } else {
                                        i5 = length3;
                                        i7 = 134;
                                        i6 = 255;
                                        iRgb2 = Color.rgb(i6, 107, i7);
                                        i9 = iRgb2;
                                        i8 = 8;
                                    }
                                    break;
                                case 2099433536:
                                    str7 = str14;
                                    i5 = length3;
                                    if (strOptString8.equals(str7)) {
                                        str6 = str8;
                                        i10 = 90;
                                        i6 = 255;
                                        iRgb3 = Color.rgb(i6, 160, i10);
                                        i9 = iRgb3;
                                        i8 = 8;
                                        i18 = i18;
                                        obj2 = obj2;
                                    } else {
                                        str6 = str8;
                                        i7 = 134;
                                        i6 = 255;
                                        iRgb2 = Color.rgb(i6, 107, i7);
                                        i9 = iRgb2;
                                        i8 = 8;
                                    }
                                    break;
                                default:
                                    i5 = length3;
                                    str6 = str8;
                                    str7 = str14;
                                    i7 = 134;
                                    i6 = 255;
                                    iRgb2 = Color.rgb(i6, 107, i7);
                                    i9 = iRgb2;
                                    i8 = 8;
                                    break;
                            }
                            textView13.setBackground(p(i9, i8));
                        } else {
                            i5 = length3;
                            i18 = i18;
                            obj2 = obj2;
                            str6 = str8;
                            str7 = str14;
                            i6 = 255;
                        }
                        i7 = 134;
                        iRgb2 = Color.rgb(i6, 107, i7);
                        i9 = iRgb2;
                        i8 = 8;
                        textView13.setBackground(p(i9, i8));
                    }
                    obj2 = obj2;
                    str14 = str7;
                    str8 = str6;
                    str9 = str20;
                    str13 = str19;
                    list = list2;
                    i17 = i18;
                }
                return;
            }
            Object obj5 = obj2;
            String str21 = str14;
            String str22 = str13;
            Object obj6 = "IN_TEAM";
            linearLayout.removeAllViews();
            ViewGroup viewGroup2 = linearLayout;
            ArrayList arrayList = new ArrayList();
            int length4 = jSONArrayOptJSONArray2.length();
            int i19 = 0;
            while (i19 < length4) {
                int i20 = length4;
                JSONObject jSONObject5 = jSONArrayOptJSONArray2.getJSONObject(i19);
                JSONArray jSONArray = jSONArrayOptJSONArray2;
                String strOptString9 = jSONObject5.optString(str3, str17);
                String str23 = str3;
                String str24 = str17;
                int iOptInt13 = jSONObject5.optInt("level", 2);
                String strOptString10 = jSONObject5.optString(str22, str18);
                if (strOptString10 != null) {
                    switch (strOptString10.hashCode()) {
                        case -1958892973:
                            str4 = str18;
                            str5 = str21;
                            i4 = 255;
                            if (strOptString10.equals(obj5)) {
                                iRgb = Color.rgb(56, 217, i4);
                                break;
                            }
                            break;
                        case -1608328905:
                            str4 = str18;
                            str5 = str21;
                            i4 = 255;
                            if (strOptString10.equals(obj6)) {
                                iRgb = Color.rgb(56, 217, i4);
                                break;
                            }
                            break;
                        case -290559304:
                            str4 = str18;
                            str5 = str21;
                            i4 = 255;
                            if (strOptString10.equals("CONNECTING")) {
                                iRgb = Color.rgb(i4, 160, 90);
                                break;
                            }
                            break;
                        case 269844762:
                            str4 = str18;
                            str5 = str21;
                            if (strOptString10.equals(obj3)) {
                                iRgb = Color.rgb(255, 189, 92);
                            }
                            i4 = 255;
                            break;
                        case 1674845707:
                            if (strOptString10.equals("IN_MATCH")) {
                                str4 = str18;
                                str5 = str21;
                                iRgb = Color.rgb(52, 227, 154);
                            }
                            str4 = str18;
                            str5 = str21;
                            i4 = 255;
                            break;
                        case 2099433536:
                            if (strOptString10.equals(str21)) {
                                str4 = str18;
                                str5 = str21;
                                i4 = 255;
                                iRgb = Color.rgb(i4, 160, 90);
                            }
                            str4 = str18;
                            str5 = str21;
                            i4 = 255;
                            break;
                        default:
                            str4 = str18;
                            str5 = str21;
                            i4 = 255;
                            break;
                    }
                    LinearLayout linearLayoutB = m0.b(this, 0, 16);
                    Object obj7 = obj6;
                    Object obj8 = obj5;
                    linearLayoutB.setPadding(0, B(6), 0, B(6));
                    int i21 = i19 + 1;
                    TextView textViewY2 = Y(i21 + ".  " + strOptString9 + "  ·  Lv" + iOptInt13, 13, this.d, true);
                    textViewY2.setMaxLines(1);
                    textViewY2.setEllipsize(TextUtils.TruncateAt.END);
                    a1.d(strOptString10);
                    TextView textViewY3 = Y(strOptString10, 11, this.a, true);
                    textViewY3.setBackground(p(iRgb, 8));
                    textViewY3.setTag(strOptString10);
                    textViewY3.setPadding(B(8), B(3), B(8), B(3));
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams.setMarginEnd(B(8));
                    linearLayoutB.addView(textViewY2, layoutParams);
                    linearLayoutB.addView(textViewY3);
                    viewGroup = viewGroup2;
                    viewGroup.addView(linearLayoutB);
                    if (i19 < jSONArray.length() - 1) {
                        View view = new View(this);
                        view.setBackgroundColor(587202559);
                        viewGroup.addView(view, new LinearLayout.LayoutParams(-1, B(1)));
                    }
                    j4 j4Var3 = new j4(textViewY2, textViewY3);
                    ArrayList arrayList2 = arrayList;
                    arrayList2.add(j4Var3);
                    viewGroup2 = viewGroup;
                    arrayList = arrayList2;
                    obj6 = obj7;
                    i19 = i21;
                    str17 = str24;
                    length4 = i20;
                    str18 = str4;
                    str21 = str5;
                    jSONArrayOptJSONArray2 = jSONArray;
                    str3 = str23;
                    obj5 = obj8;
                } else {
                    str4 = str18;
                    str5 = str21;
                    i4 = 255;
                }
                iRgb = Color.rgb(i4, 107, 134);
                LinearLayout linearLayoutB2 = m0.b(this, 0, 16);
                Object obj9 = obj6;
                Object obj10 = obj5;
                linearLayoutB2.setPadding(0, B(6), 0, B(6));
                int i22 = i19 + 1;
                TextView textViewY4 = Y(i22 + ".  " + strOptString9 + "  ·  Lv" + iOptInt13, 13, this.d, true);
                textViewY4.setMaxLines(1);
                textViewY4.setEllipsize(TextUtils.TruncateAt.END);
                a1.d(strOptString10);
                TextView textViewY5 = Y(strOptString10, 11, this.a, true);
                textViewY5.setBackground(p(iRgb, 8));
                textViewY5.setTag(strOptString10);
                textViewY5.setPadding(B(8), B(3), B(8), B(3));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams2.setMarginEnd(B(8));
                linearLayoutB2.addView(textViewY4, layoutParams2);
                linearLayoutB2.addView(textViewY5);
                viewGroup = viewGroup2;
                viewGroup.addView(linearLayoutB2);
                if (i19 < jSONArray.length() - 1) {
                    View view2 = new View(this);
                    view2.setBackgroundColor(587202559);
                    viewGroup.addView(view2, new LinearLayout.LayoutParams(-1, B(1)));
                }
                j4 j4Var4 = new j4(textViewY4, textViewY5);
                ArrayList arrayList3 = arrayList;
                arrayList3.add(j4Var4);
                viewGroup2 = viewGroup;
                arrayList = arrayList3;
                obj6 = obj9;
                i19 = i22;
                str17 = str24;
                length4 = i20;
                str18 = str4;
                str21 = str5;
                jSONArrayOptJSONArray2 = jSONArray;
                str3 = str23;
                obj5 = obj10;
            }
            viewGroup2.setTag(new j4(string, arrayList));
        }
    }

    public final LinearLayout w() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:74:0x03d8  */
    /* JADX WARN: Code duplicated, block: B:90:0x0405  */
    /* JADX WARN: Code duplicated, block: B:97:0x0426  */
    /* JADX WARN: Code duplicated, block: B:98:0x0428  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void w0() {
        String str;
        String str2;
        int iRgb;
        TextView textView = this.u;
        if (textView == null) {
            return;
        }
        n0 n0Var = n0.a;
        JSONObject jSONObjectOptJSONObject = n0.m.optJSONObject("engine");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = new JSONObject();
        }
        JSONObject jSONObjectOptJSONObject2 = n0.m.optJSONObject("live_summary");
        if (jSONObjectOptJSONObject2 == null) {
            jSONObjectOptJSONObject2 = new JSONObject();
        }
        String strOptString = n0.m.optString("running_region", "IND");
        String strOptString2 = jSONObjectOptJSONObject2.optString("team_name", "");
        if (e6.z(strOptString2)) {
            strOptString2 = "No Team";
        }
        String strOptString3 = jSONObjectOptJSONObject2.optString("guild_id", n0.m.optString("running_guild_id", n0.m.optString("active_guild_id", "SKIPPED")));
        String str3 = e6.z(strOptString3) ? "SKIPPED" : strOptString3;
        int iOptInt = jSONObjectOptJSONObject2.optInt("uptime_sec", jSONObjectOptJSONObject.optInt("uptime", 0));
        String str4 = String.format("%02d:%02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(iOptInt / 3600), Integer.valueOf((iOptInt / 60) % 60), Integer.valueOf(iOptInt % 60)}, 3));
        int iZ = z();
        int iOptInt2 = jSONObjectOptJSONObject2.optInt("total_bots", 4);
        if (iOptInt2 < 1) {
            iOptInt2 = 1;
        }
        int iOptInt3 = iZ > 0 ? iOptInt2 : jSONObjectOptJSONObject2.optInt("online_bots", 0);
        int iOptInt4 = jSONObjectOptJSONObject2.optInt("groups_created", 0);
        int iOptInt5 = jSONObjectOptJSONObject2.optInt("match_started", 0);
        int iOptInt6 = jSONObjectOptJSONObject2.optInt("match_complete", 0);
        int i = iOptInt2;
        int iOptInt7 = jSONObjectOptJSONObject2.optInt("grp_count", 0);
        int iOptInt8 = jSONObjectOptJSONObject2.optInt("fail_count", 0);
        String strOptString4 = jSONObjectOptJSONObject2.optString("squad_now", "Idle");
        int iOptInt9 = n0.m.isNull("running_team_id") ? -1 : n0.m.optInt("running_team_id", -1);
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject2.optJSONArray("bots");
        if (jSONArrayOptJSONArray == null) {
            jSONArrayOptJSONArray = new JSONArray();
        }
        String str5 = strOptString + "|" + str4 + "|" + str3 + "|" + strOptString2 + "|" + iOptInt5 + "|" + iOptInt6 + "|" + (iOptInt6 > 0 ? String.valueOf(iOptInt6) : iZ > 0 ? "0:".concat(E(u0(iZ, iOptInt))) : "0:IDLE") + "|" + iOptInt4 + "|" + iOptInt9 + "|" + iOptInt3 + "|" + iOptInt7 + "|" + iOptInt8 + "|" + strOptString4 + "|" + jSONArrayOptJSONArray;
        if (a1.b(textView.getTag(), str5)) {
            return;
        }
        textView.setTag(str5);
        JSONArray jSONArray = jSONArrayOptJSONArray;
        int iRgb2 = Color.rgb(65, 220, 235);
        int iRgb3 = Color.rgb(255, 195, 70);
        int iRgb4 = Color.rgb(56, 217, 255);
        int i2 = iOptInt3;
        int iRgb5 = Color.rgb(80, 235, 145);
        int iRgb6 = Color.rgb(190, 140, 255);
        Color.rgb(110, 165, 255);
        int iRgb7 = Color.rgb(255, 107, 134);
        int iRgb8 = Color.rgb(165, 155, 180);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        int i3 = iOptInt9;
        g(spannableStringBuilder, "GUILD GLORY PRO ", this.d, true);
        g(spannableStringBuilder, "· BOT ENGINE\n", iRgb3, true);
        g(spannableStringBuilder, "Region: ", iRgb8, false);
        a1.d(strOptString);
        g(spannableStringBuilder, strOptString, iRgb4, true);
        g(spannableStringBuilder, "   |   Up: ", iRgb8, false);
        g(spannableStringBuilder, str4.concat("\n"), this.d, false);
        g(spannableStringBuilder, "Guild : ", iRgb8, false);
        g(spannableStringBuilder, str3 + "  ·  " + strOptString2 + "\n", iRgb3, false);
        g(spannableStringBuilder, "──────────────────────────────\n", iRgb2, false);
        g(spannableStringBuilder, "LIVE SUMMARY\n", iRgb3, true);
        g(spannableStringBuilder, "  Match Started  : ", this.d, false);
        g(spannableStringBuilder, iOptInt5 + "\n", iRgb3, true);
        if (iOptInt6 > 0) {
            str = iOptInt6 + "\n";
        } else if (iZ > 0) {
            str = "0  (Min " + E(u0(iZ, iOptInt)) + " left)\n";
        } else {
            str = "0  (Min 09:00 wait)\n";
        }
        g(spannableStringBuilder, "  Match Complete : ", this.d, false);
        g(spannableStringBuilder, str, iOptInt6 > 0 ? iRgb5 : iRgb6, true);
        g(spannableStringBuilder, "  Groups Created : ", this.d, false);
        g(spannableStringBuilder, iOptInt4 + "\n", iRgb4, true);
        g(spannableStringBuilder, "──────────────────────────────\n", iRgb2, false);
        g(spannableStringBuilder, "SQUAD ACTIVITY\n", iRgb4, true);
        int iJ1 = i3 > 0 ? j1(i3) : -1;
        if (i3 > 0) {
            str2 = "[TEAM_" + iJ1 + "]";
        } else if (strOptString2.equals("No Team")) {
            str2 = "[IDLE]";
        } else {
            str2 = "[" + strOptString2 + " · IDLE]";
        }
        String str6 = "  ";
        g(spannableStringBuilder, "  " + str2 + "\n", this.d, true);
        g(spannableStringBuilder, "  On:", iRgb8, false);
        g(spannableStringBuilder, i2 + "/" + i + "  ", this.d, false);
        g(spannableStringBuilder, "Grp:", iRgb8, false);
        g(spannableStringBuilder, iOptInt7 + "/" + i + "  ", iRgb4, false);
        g(spannableStringBuilder, "Fail:", iRgb8, false);
        g(spannableStringBuilder, iOptInt8 + "/6\n", iOptInt8 > 0 ? iRgb7 : iRgb3, false);
        g(spannableStringBuilder, "  Now: ", iRgb8, false);
        g(spannableStringBuilder, strOptString4 + "\n", iRgb4, false);
        g(spannableStringBuilder, "──────────────────────────────\n", iRgb2, false);
        g(spannableStringBuilder, "BOTS LIVE STATUS\n", iRgb6, true);
        if (jSONArray.length() == 0) {
            g(spannableStringBuilder, "  Waiting for active team...", iRgb8, false);
        } else {
            int length = jSONArray.length();
            int i4 = 0;
            while (i4 < length) {
                JSONArray jSONArray2 = jSONArray;
                JSONObject jSONObject = jSONArray2.getJSONObject(i4);
                String strOptString5 = jSONObject.optString("uid", "—");
                int iOptInt10 = jSONObject.optInt("level", 2);
                String strOptString6 = jSONObject.optString("status", "OFFLINE");
                if (strOptString6 != null) {
                    switch (strOptString6.hashCode()) {
                        case -1958892973:
                            if (!strOptString6.equals("ONLINE")) {
                                iRgb = iRgb7;
                            } else {
                                iRgb = iRgb4;
                            }
                            break;
                        case -1608328905:
                            if (!strOptString6.equals("IN_TEAM")) {
                                iRgb = iRgb7;
                            } else {
                                iRgb = iRgb4;
                            }
                            break;
                        case -290559304:
                            if (!strOptString6.equals("CONNECTING")) {
                                iRgb = iRgb7;
                            } else {
                                iRgb = Color.rgb(255, 160, 90);
                            }
                            break;
                        case 269844762:
                            if (!strOptString6.equals("SEARCHING")) {
                                iRgb = iRgb7;
                            } else {
                                iRgb = iRgb3;
                            }
                            break;
                        case 1674845707:
                            if (!strOptString6.equals("IN_MATCH")) {
                                iRgb = iRgb7;
                            } else {
                                iRgb = iRgb5;
                            }
                            break;
                        case 2099433536:
                            if (!strOptString6.equals("STARTING")) {
                                iRgb = iRgb7;
                            } else {
                                iRgb = Color.rgb(255, 160, 90);
                            }
                            break;
                        default:
                            iRgb = iRgb7;
                            break;
                    }
                } else {
                    iRgb = iRgb7;
                }
                int i5 = i4 + 1;
                StringBuilder sb = new StringBuilder(str6);
                sb.append(i5);
                int i6 = length;
                sb.append(". ");
                g(spannableStringBuilder, sb.toString(), iRgb8, false);
                String str7 = str6;
                g(spannableStringBuilder, strOptString5 + " ", this.d, false);
                g(spannableStringBuilder, "Lv" + iOptInt10 + " ", iRgb3, false);
                a1.d(strOptString6);
                g(spannableStringBuilder, strOptString6, iRgb, true);
                if (i4 < jSONArray2.length() - 1) {
                    spannableStringBuilder.append((CharSequence) "\n");
                }
                jSONArray = jSONArray2;
                i4 = i5;
                length = i6;
                str6 = str7;
            }
        }
        textView.setText(spannableStringBuilder);
    }

    public final int x() {
        long j = this.U;
        if (j <= 0) {
            return 0;
        }
        int iCurrentTimeMillis = (int) ((j - System.currentTimeMillis()) / 1000);
        int i = iCurrentTimeMillis >= 0 ? iCurrentTimeMillis : 0;
        if (i <= 0) {
            this.U = 0L;
        }
        return i;
    }

    public final void x0() {
        LinearLayout linearLayoutR = r();
        linearLayoutR.setBackground(M(-8559966, 20));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        o.a aVar = o.a.a;
        String strF = o.a.f("logs_live_hdr", "LIVE MATCH LOGS");
        int i = this.c;
        linearLayout.addView(Y(strF, 12, i, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView = new TextView(this);
        textView.setText(o.a.f("logs_full_screen", "Full Screen"));
        textView.setTextSize(12.0f);
        int i2 = this.a;
        textView.setTextColor(i2);
        Typeface typeface = Typeface.DEFAULT_BOLD;
        textView.setTypeface(typeface);
        textView.setBackground(p(i, 8));
        textView.setPadding(B(10), B(4), B(10), B(4));
        textView.setOnClickListener(new w1(this, 10));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginEnd(B(6));
        linearLayout.addView(textView, layoutParams);
        TextView textView2 = new TextView(this);
        textView2.setText(o.a.f("btn_clear", "Clear"));
        textView2.setTextSize(12.0f);
        textView2.setTextColor(this.e);
        textView2.setTypeface(typeface);
        GradientDrawable gradientDrawableP = p(i2, 8);
        gradientDrawableP.setStroke(B(1), -11451810);
        textView2.setBackground(gradientDrawableP);
        textView2.setPadding(B(10), B(4), B(10), B(4));
        textView2.setOnClickListener(new w1(this, 11));
        linearLayout.addView(textView2);
        linearLayoutR.addView(linearLayout);
        F(linearLayoutR, 8);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setBackgroundColor(Color.rgb(16, 13, 24));
        scrollView.setNestedScrollingEnabled(true);
        TextView textViewY = Y("", 12, this.d, false);
        textViewY.setSingleLine(false);
        textViewY.setTypeface(Typeface.MONOSPACE);
        textViewY.setTextDirection(3);
        textViewY.setTextAlignment(5);
        textViewY.setPadding(B(12), B(10), B(12), B(10));
        scrollView.addView(textViewY, new LinearLayout.LayoutParams(-1, -2));
        this.u = textViewY;
        linearLayoutR.addView(scrollView, new LinearLayout.LayoutParams(-1, B(280)));
    }

    public final void y0() {
        View decorView = getWindow().getDecorView();
        a1.f("getDecorView(...)", decorView);
        i(decorView);
        this.i = w();
        L().setBackgroundColor(this.a);
        i(L());
        L().setOnApplyWindowInsetsListener(new v3());
        setContentView(L());
        L().requestApplyInsets();
        this.j = L();
    }

    public final FrameLayout z0(int i, int i2, int i3, int i4) {
        FrameLayout frameLayout = new FrameLayout(this);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{i2, Color.argb(36, 22, 16, 36)});
        gradientDrawable.setCornerRadius(B(10));
        gradientDrawable.setStroke(B(1), i3);
        frameLayout.setBackground(gradientDrawable);
        frameLayout.addView(new z3(this, i, 2), new FrameLayout.LayoutParams(B(18), B(18), 17));
        frameLayout.setLayoutParams(new LinearLayout.LayoutParams(B(i4), B(i4)));
        return frameLayout;
    }
}
