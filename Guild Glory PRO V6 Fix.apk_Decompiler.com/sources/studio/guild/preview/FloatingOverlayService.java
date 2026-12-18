package studio.guild.preview;

import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.Arrays;
import java.util.Iterator;
import kotlin.jvm.functions.Function0;
import o.a1;
import o.e6;
import o.j;
import o.l1;
import o.m;
import o.m4;
import o.n0;
import o.n4;
import o.o4;
import o.s0;
import org.json.JSONArray;
import org.json.JSONObject;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final class FloatingOverlayService extends Service {
    public static volatile boolean x;
    public WindowManager a;
    public LinearLayout b;
    public FrameLayout c;
    public WindowManager.LayoutParams d;
    public WindowManager.LayoutParams e;
    public View f;
    public TextView g;
    public TextView h;
    public TextView i;
    public TextView j;
    public TextView k;
    public TextView l;
    public Button m;
    public volatile boolean n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Handler f4o = new Handler(Looper.getMainLooper());
    public final j p = new j(this, 1);
    public final int q = Color.rgb(255, 187, 133);
    public final int r = Color.rgb(253, 245, 243);
    public final int s = Color.rgb(198, 180, 208);
    public final int t = Color.rgb(52, 227, 154);
    public final int u = Color.rgb(56, 217, 255);
    public final int v = Color.rgb(255, 198, 95);
    public final int w = Color.rgb(212, 168, 255);

    public static final TextView b(FloatingOverlayService floatingOverlayService, LinearLayout linearLayout, String str, String str2, int i, boolean z) {
        LinearLayout linearLayout2 = new LinearLayout(floatingOverlayService);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(0, floatingOverlayService.e(3), 0, floatingOverlayService.e(3));
        TextView textView = new TextView(floatingOverlayService);
        textView.setText(str);
        textView.setTextSize(10.5f);
        textView.setTextColor(floatingOverlayService.s);
        textView.setMaxLines(1);
        TextView textView2 = new TextView(floatingOverlayService);
        textView2.setText(str2);
        textView2.setTextSize(11.0f);
        textView2.setTextColor(i);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        textView2.setMaxLines(1);
        textView2.setGravity(8388613);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMarginEnd(floatingOverlayService.e(6));
        linearLayout2.addView(textView, layoutParams);
        linearLayout2.addView(textView2, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        if (z) {
            View view = new View(floatingOverlayService);
            view.setBackgroundColor(520093695);
            linearLayout.addView(view, new LinearLayout.LayoutParams(-1, 1));
        }
        return textView2;
    }

    public static final Button c(FloatingOverlayService floatingOverlayService, String str) {
        Button button = new Button(floatingOverlayService);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(10.5f);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        button.setTextColor(floatingOverlayService.r);
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setMinHeight(0);
        button.setMinimumHeight(0);
        button.setMaxLines(1);
        button.setPadding(floatingOverlayService.e(6), 0, floatingOverlayService.e(6), 0);
        button.setOnTouchListener(new s0(0));
        return button;
    }

    public static JSONObject f(JSONArray jSONArray, int i) {
        if (i <= 0) {
            return null;
        }
        int length = jSONArray.length();
        for (int i2 = 0; i2 < length; i2++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optInt("id", -1) == i) {
                return jSONObjectOptJSONObject;
            }
        }
        return null;
    }

    public static boolean g(JSONArray jSONArray, String str) {
        if (e6.z(str)) {
            return false;
        }
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null && a1.b(jSONObjectOptJSONObject.optString("guild_id"), str)) {
                return jSONObjectOptJSONObject.optBoolean("invalid", false) || jSONObjectOptJSONObject.optBoolean("rejoin_pending", false);
            }
        }
        return false;
    }

    public static int j(JSONObject jSONObject) {
        int iOptInt;
        int iOptInt2;
        int iOptInt3 = jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1);
        if (iOptInt3 > 0) {
            return iOptInt3;
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("teams");
        if (jSONArrayOptJSONArray == null) {
            jSONArrayOptJSONArray = new JSONArray();
        }
        String strOptString = jSONObject.optString("active_guild_id", "");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("live_summary");
        Integer numValueOf = Integer.valueOf(jSONObject.isNull("selected_team_id") ? -1 : jSONObject.optInt("selected_team_id", -1));
        n0 n0Var = n0.a;
        Iterator it = m.t(numValueOf, Integer.valueOf(n0.l), Integer.valueOf((jSONObjectOptJSONObject == null || jSONObjectOptJSONObject.isNull("team_id")) ? -1 : jSONObjectOptJSONObject.optInt("team_id", -1))).iterator();
        while (true) {
            int i = 0;
            if (it.hasNext()) {
                int iIntValue = ((Number) it.next()).intValue();
                if (iIntValue > 0) {
                    int length = jSONArrayOptJSONArray.length();
                    while (i < length) {
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject2.optInt("id", -1) == iIntValue && k(jSONObject, jSONObjectOptJSONObject2)) {
                            a1.d(strOptString);
                            if (e6.z(strOptString) || a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString)) {
                                return iIntValue;
                            }
                        }
                        i++;
                    }
                }
            } else {
                a1.d(strOptString);
                if (!e6.z(strOptString)) {
                    int length2 = jSONArrayOptJSONArray.length();
                    int i2 = 0;
                    while (true) {
                        if (i2 >= length2) {
                            break;
                        }
                        JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray.optJSONObject(i2);
                        if (jSONObjectOptJSONObject3 != null && a1.b(jSONObjectOptJSONObject3.optString("guild_id"), strOptString) && k(jSONObject, jSONObjectOptJSONObject3) && (iOptInt2 = jSONObjectOptJSONObject3.optInt("id", -1)) > 0) {
                            return iOptInt2;
                        }
                        i2++;
                    }
                }
                int length3 = jSONArrayOptJSONArray.length();
                while (true) {
                    if (i >= length3) {
                        return -1;
                    }
                    JSONObject jSONObjectOptJSONObject4 = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject4 != null && (iOptInt = jSONObjectOptJSONObject4.optInt("id", -1)) > 0 && k(jSONObject, jSONObjectOptJSONObject4)) {
                        return iOptInt;
                    }
                    i++;
                }
            }
        }
    }

    public static final boolean k(JSONObject jSONObject, JSONObject jSONObject2) {
        JSONArray jSONArrayOptJSONArray;
        if (jSONObject2.optBoolean("incomplete", false)) {
            return false;
        }
        String strOptString = jSONObject2.optString("guild_id", "");
        a1.f("optString(...)", strOptString);
        if (!e6.z(strOptString) && (jSONArrayOptJSONArray = jSONObject.optJSONArray("guilds")) != null) {
            int length = jSONArrayOptJSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null && a1.b(jSONObjectOptJSONObject.optString("guild_id"), strOptString)) {
                    if (!jSONObjectOptJSONObject.optBoolean("invalid", false) && !jSONObjectOptJSONObject.optBoolean("rejoin_pending", false)) {
                        break;
                    }
                    return false;
                }
            }
        }
        JSONArray jSONArrayOptJSONArray2 = jSONObject2.optJSONArray("members");
        return jSONArrayOptJSONArray2 == null || jSONArrayOptJSONArray2.length() >= 4;
    }

    public final void a(final ViewGroup viewGroup, final WindowManager.LayoutParams layoutParams, final Function0 function0) {
        final o4 o4Var = new o4();
        final o4 o4Var2 = new o4();
        final n4 n4Var = new n4();
        final n4 n4Var2 = new n4();
        final m4 m4Var = new m4();
        viewGroup.setOnTouchListener(new View.OnTouchListener() { // from class: o.t0
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                Function0 function1;
                ViewGroup viewGroup2 = viewGroup;
                boolean z = FloatingOverlayService.x;
                int action = motionEvent.getAction();
                o4 o4Var3 = o4Var;
                WindowManager.LayoutParams layoutParams2 = layoutParams;
                o4 o4Var4 = o4Var2;
                n4 n4Var3 = n4Var;
                n4 n4Var4 = n4Var2;
                m4 m4Var2 = m4Var;
                if (action == 0) {
                    o4Var3.a = layoutParams2.x;
                    o4Var4.a = layoutParams2.y;
                    n4Var3.a = motionEvent.getRawX();
                    n4Var4.a = motionEvent.getRawY();
                    m4Var2.a = false;
                } else if (action != 1) {
                    if (action != 2) {
                        return false;
                    }
                    int rawX = (int) (motionEvent.getRawX() - n4Var3.a);
                    int rawY = (int) (motionEvent.getRawY() - n4Var4.a);
                    int iAbs = Math.abs(rawX);
                    FloatingOverlayService floatingOverlayService = this;
                    if (iAbs > floatingOverlayService.e(4) || Math.abs(rawY) > floatingOverlayService.e(4)) {
                        m4Var2.a = true;
                    }
                    layoutParams2.x = o4Var3.a + rawX;
                    int i = o4Var4.a + rawY;
                    layoutParams2.y = i >= 0 ? i : 0;
                    try {
                        WindowManager windowManager = floatingOverlayService.a;
                        if (windowManager == null) {
                            a1.m("wm");
                            throw null;
                        }
                        windowManager.updateViewLayout(viewGroup2, layoutParams2);
                    } catch (Throwable unused) {
                    }
                } else if (!m4Var2.a && (function1 = function0) != null) {
                    function1.invoke();
                }
                return true;
            }
        });
    }

    public final LayerDrawable d(int i, int i2, int i3, int i4, int i5) {
        int i6 = i4;
        float fE = e(i6);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{i, i2});
        gradientDrawable.setCornerRadius(fE);
        gradientDrawable.setStroke(e(1), i3);
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{Color.argb(i5, 255, 255, 255), 0});
        gradientDrawable2.setCornerRadii(new float[]{fE, fE, fE, fE, e(4), e(4), e(4), e(4)});
        LayerDrawable layerDrawable = new LayerDrawable(new GradientDrawable[]{gradientDrawable, gradientDrawable2});
        int iE = e(1);
        int iE2 = e(1);
        int iE3 = e(1);
        if (i6 < 6) {
            i6 = 6;
        }
        layerDrawable.setLayerInset(1, iE, iE2, iE3, e(i6));
        return layerDrawable;
    }

    public final int e(int i) {
        return (int) ((i * getResources().getDisplayMetrics().density) + 0.5f);
    }

    public final LayerDrawable h() {
        return d(Color.argb(245, 42, 196, 126), Color.argb(245, 20, 134, 84), Color.argb(215, 118, 255, 194), 9, 64);
    }

    public final void i(ViewGroup viewGroup) {
        if (viewGroup == null || !viewGroup.isAttachedToWindow()) {
            return;
        }
        try {
            WindowManager windowManager = this.a;
            if (windowManager != null) {
                windowManager.removeView(viewGroup);
            } else {
                a1.m("wm");
                throw null;
            }
        } catch (Throwable unused) {
        }
    }

    public final void l() {
        WindowManager.LayoutParams layoutParams;
        i(this.c);
        LinearLayout linearLayout = this.b;
        if (linearLayout == null || (layoutParams = this.d) == null) {
            return;
        }
        if (!linearLayout.isAttachedToWindow()) {
            try {
                WindowManager windowManager = this.a;
                if (windowManager == null) {
                    a1.m("wm");
                    throw null;
                }
                windowManager.addView(linearLayout, layoutParams);
            } catch (Throwable unused) {
            }
        }
        n();
    }

    public final LayerDrawable m() {
        return d(Color.argb(245, 236, 78, 96), Color.argb(245, 168, 34, 56), Color.argb(215, 255, 148, 164), 9, 60);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:100:0x014a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:101:0x014c  */
    /* JADX WARN: Code duplicated, block: B:102:0x0151  */
    /* JADX WARN: Code duplicated, block: B:105:0x0156  */
    /* JADX WARN: Code duplicated, block: B:107:0x015b  */
    /* JADX WARN: Code duplicated, block: B:108:0x0162  */
    /* JADX WARN: Code duplicated, block: B:112:0x016c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:113:0x016e  */
    /* JADX WARN: Code duplicated, block: B:114:0x0173  */
    /* JADX WARN: Code duplicated, block: B:116:0x017a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:117:0x017c  */
    /* JADX WARN: Code duplicated, block: B:118:0x0183  */
    /* JADX WARN: Code duplicated, block: B:120:0x0189 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:121:0x018b  */
    /* JADX WARN: Code duplicated, block: B:122:0x0190  */
    /* JADX WARN: Code duplicated, block: B:124:0x0193  */
    /* JADX WARN: Code duplicated, block: B:126:0x019e  */
    /* JADX WARN: Code duplicated, block: B:128:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:129:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:131:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:132:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:134:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:136:0x01be  */
    /* JADX WARN: Code duplicated, block: B:138:0x01c6  */
    /* JADX WARN: Code duplicated, block: B:140:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:142:0x01d0 A[PHI: r10
      0x01d0: PHI (r10v7 int) = (r10v5 int), (r10v5 int), (r10v9 int) binds: [B:170:0x022c, B:168:0x0229, B:141:0x01ce] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:143:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:145:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:147:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:149:0x01ef  */
    /* JADX WARN: Code duplicated, block: B:153:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:155:0x0200  */
    /* JADX WARN: Code duplicated, block: B:156:0x0202  */
    /* JADX WARN: Code duplicated, block: B:159:0x020b  */
    /* JADX WARN: Code duplicated, block: B:162:0x0214  */
    /* JADX WARN: Code duplicated, block: B:164:0x021c  */
    /* JADX WARN: Code duplicated, block: B:168:0x0229 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:170:0x022c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:172:0x022f  */
    /* JADX WARN: Code duplicated, block: B:175:0x0235  */
    /* JADX WARN: Code duplicated, block: B:184:0x024a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:185:0x024c  */
    /* JADX WARN: Code duplicated, block: B:186:0x0253  */
    /* JADX WARN: Code duplicated, block: B:190:0x025e  */
    /* JADX WARN: Code duplicated, block: B:192:0x0261  */
    /* JADX WARN: Code duplicated, block: B:193:0x0263  */
    /* JADX WARN: Code duplicated, block: B:198:0x0270  */
    /* JADX WARN: Code duplicated, block: B:200:0x0273  */
    /* JADX WARN: Code duplicated, block: B:203:0x0284  */
    /* JADX WARN: Code duplicated, block: B:205:0x028d  */
    /* JADX WARN: Code duplicated, block: B:207:0x0295  */
    /* JADX WARN: Code duplicated, block: B:209:0x0299  */
    /* JADX WARN: Code duplicated, block: B:211:0x02a5  */
    /* JADX WARN: Code duplicated, block: B:216:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:219:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:223:0x02d5  */
    /* JADX WARN: Code duplicated, block: B:225:0x02f6  */
    /* JADX WARN: Code duplicated, block: B:226:0x0303 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:227:0x0305  */
    /* JADX WARN: Code duplicated, block: B:228:0x0312  */
    /* JADX WARN: Code duplicated, block: B:231:0x0318  */
    /* JADX WARN: Code duplicated, block: B:233:0x0321  */
    /* JADX WARN: Code duplicated, block: B:235:0x0328 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:236:0x032a  */
    /* JADX WARN: Code duplicated, block: B:237:0x032d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:238:0x032f  */
    /* JADX WARN: Code duplicated, block: B:239:0x0332  */
    /* JADX WARN: Code duplicated, block: B:242:0x033d  */
    /* JADX WARN: Code duplicated, block: B:243:0x033f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:244:0x0341  */
    /* JADX WARN: Code duplicated, block: B:245:0x0343  */
    /* JADX WARN: Code duplicated, block: B:248:0x034b  */
    /* JADX WARN: Code duplicated, block: B:250:0x0355  */
    /* JADX WARN: Code duplicated, block: B:252:0x0359  */
    /* JADX WARN: Code duplicated, block: B:254:0x0360  */
    /* JADX WARN: Code duplicated, block: B:256:0x036f  */
    /* JADX WARN: Code duplicated, block: B:257:0x0372  */
    /* JADX WARN: Code duplicated, block: B:259:0x0378  */
    /* JADX WARN: Code duplicated, block: B:260:0x037b  */
    /* JADX WARN: Code duplicated, block: B:263:0x0385  */
    /* JADX WARN: Code duplicated, block: B:265:0x038a  */
    /* JADX WARN: Code duplicated, block: B:269:0x0393  */
    /* JADX WARN: Code duplicated, block: B:271:0x0397  */
    /* JADX WARN: Code duplicated, block: B:272:0x03a2  */
    /* JADX WARN: Code duplicated, block: B:274:0x03a6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:275:0x03a8  */
    /* JADX WARN: Code duplicated, block: B:277:0x03c4  */
    /* JADX WARN: Code duplicated, block: B:279:0x03c8  */
    /* JADX WARN: Code duplicated, block: B:282:0x03ef  */
    /* JADX WARN: Code duplicated, block: B:285:0x03f4  */
    /* JADX WARN: Code duplicated, block: B:288:0x03f9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:289:0x03fb  */
    /* JADX WARN: Code duplicated, block: B:290:0x03fe  */
    /* JADX WARN: Code duplicated, block: B:292:0x041f  */
    /* JADX WARN: Code duplicated, block: B:294:0x0424  */
    /* JADX WARN: Code duplicated, block: B:296:0x0428  */
    /* JADX WARN: Code duplicated, block: B:299:0x0433  */
    /* JADX WARN: Code duplicated, block: B:301:0x043e  */
    /* JADX WARN: Code duplicated, block: B:303:0x0445  */
    /* JADX WARN: Code duplicated, block: B:305:0x0452  */
    /* JADX WARN: Code duplicated, block: B:307:0x0471  */
    /* JADX WARN: Code duplicated, block: B:308:0x0473 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:310:0x0478 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:311:0x047a  */
    /* JADX WARN: Code duplicated, block: B:312:0x047d  */
    /* JADX WARN: Code duplicated, block: B:315:0x0484  */
    /* JADX WARN: Code duplicated, block: B:324:0x0497  */
    /* JADX WARN: Code duplicated, block: B:327:0x04aa  */
    /* JADX WARN: Code duplicated, block: B:328:0x04ac A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:329:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:330:0x04b0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:331:0x04b2  */
    /* JADX WARN: Code duplicated, block: B:332:0x04b4  */
    /* JADX WARN: Code duplicated, block: B:335:0x04bc  */
    /* JADX WARN: Code duplicated, block: B:337:0x04c6  */
    /* JADX WARN: Code duplicated, block: B:339:0x04ca  */
    /* JADX WARN: Code duplicated, block: B:341:0x04d8  */
    /* JADX WARN: Code duplicated, block: B:343:0x04dd  */
    /* JADX WARN: Code duplicated, block: B:346:0x04e4  */
    /* JADX WARN: Code duplicated, block: B:351:0x04f0  */
    /* JADX WARN: Code duplicated, block: B:353:0x04f9  */
    /* JADX WARN: Code duplicated, block: B:355:0x0504  */
    /* JADX WARN: Code duplicated, block: B:357:0x050c  */
    /* JADX WARN: Code duplicated, block: B:358:0x0511  */
    /* JADX WARN: Code duplicated, block: B:360:0x0516  */
    /* JADX WARN: Code duplicated, block: B:362:0x051b  */
    /* JADX WARN: Code duplicated, block: B:364:0x0520  */
    /* JADX WARN: Code duplicated, block: B:366:0x0525  */
    /* JADX WARN: Code duplicated, block: B:369:0x052c  */
    /* JADX WARN: Code duplicated, block: B:371:0x0530  */
    /* JADX WARN: Code duplicated, block: B:373:0x0539  */
    /* JADX WARN: Code duplicated, block: B:375:0x0544  */
    /* JADX WARN: Code duplicated, block: B:377:0x054c  */
    /* JADX WARN: Code duplicated, block: B:378:0x0554  */
    /* JADX WARN: Code duplicated, block: B:380:0x0559  */
    /* JADX WARN: Code duplicated, block: B:382:0x055e  */
    /* JADX WARN: Code duplicated, block: B:384:0x0563  */
    /* JADX WARN: Code duplicated, block: B:386:0x0568  */
    /* JADX WARN: Code duplicated, block: B:390:0x0572  */
    /* JADX WARN: Code duplicated, block: B:392:0x057b  */
    /* JADX WARN: Code duplicated, block: B:394:0x0586  */
    /* JADX WARN: Code duplicated, block: B:396:0x058e  */
    /* JADX WARN: Code duplicated, block: B:397:0x0592  */
    /* JADX WARN: Code duplicated, block: B:399:0x0597  */
    /* JADX WARN: Code duplicated, block: B:401:0x059c  */
    /* JADX WARN: Code duplicated, block: B:403:0x05a1  */
    /* JADX WARN: Code duplicated, block: B:405:0x05a6  */
    /* JADX WARN: Code duplicated, block: B:407:0x05aa  */
    /* JADX WARN: Code duplicated, block: B:409:0x05b3  */
    /* JADX WARN: Code duplicated, block: B:411:0x05be  */
    /* JADX WARN: Code duplicated, block: B:413:0x05c6  */
    /* JADX WARN: Code duplicated, block: B:414:0x05cd  */
    /* JADX WARN: Code duplicated, block: B:416:0x05d2  */
    /* JADX WARN: Code duplicated, block: B:418:0x05d7  */
    /* JADX WARN: Code duplicated, block: B:420:0x05dc  */
    /* JADX WARN: Code duplicated, block: B:422:0x05e1  */
    /* JADX WARN: Code duplicated, block: B:424:0x05e6 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:425:0x05e7  */
    /* JADX WARN: Code duplicated, block: B:427:0x05ec  */
    /* JADX WARN: Code duplicated, block: B:429:0x05f1  */
    /* JADX WARN: Code duplicated, block: B:431:0x05f6  */
    /* JADX WARN: Code duplicated, block: B:433:0x05fd  */
    /* JADX WARN: Code duplicated, block: B:435:0x0602  */
    /* JADX WARN: Code duplicated, block: B:437:0x0609  */
    /* JADX WARN: Code duplicated, block: B:439:0x060e  */
    /* JADX WARN: Code duplicated, block: B:441:0x0613  */
    /* JADX WARN: Code duplicated, block: B:443:0x0618  */
    /* JADX WARN: Code duplicated, block: B:445:0x061d  */
    /* JADX WARN: Code duplicated, block: B:447:0x02d1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:448:0x02c1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:73:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:75:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:76:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:79:0x0103  */
    /* JADX WARN: Code duplicated, block: B:81:0x0108  */
    /* JADX WARN: Code duplicated, block: B:82:0x010d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:83:0x010f  */
    /* JADX WARN: Code duplicated, block: B:84:0x0114 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:85:0x0116  */
    /* JADX WARN: Code duplicated, block: B:86:0x011b  */
    /* JADX WARN: Code duplicated, block: B:89:0x0120  */
    /* JADX WARN: Code duplicated, block: B:91:0x012b  */
    /* JADX WARN: Code duplicated, block: B:92:0x0132  */
    /* JADX WARN: Code duplicated, block: B:95:0x013a  */
    /* JADX WARN: Code duplicated, block: B:97:0x013e  */
    /* JADX WARN: Code duplicated, block: B:98:0x0143 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:99:0x0145  */
    /* JADX WARN: Instruction removed from duplicated block: B:223:0x02d5, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:225:0x02f6, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:227:0x0305, please report this as an issue */
    public final void n() {
        String str;
        int i;
        int iOptInt;
        boolean z;
        int i2;
        int i3;
        int iOptInt2;
        int i4;
        int i5;
        int iOptInt3;
        int i6;
        int iOptInt4;
        int iOptInt5;
        int iOptInt6;
        int length;
        int i7;
        JSONArray jSONArrayOptJSONArray;
        int length2;
        int i8;
        int i9;
        JSONObject jSONObjectOptJSONObject;
        String strOptString;
        int i10;
        String strOptString2;
        int i11;
        JSONArray jSONArray;
        int i12;
        String string;
        String string2;
        TextView textView;
        TextView textView2;
        TextView textView3;
        int i13;
        String str2;
        View view;
        TextView textView4;
        String strValueOf;
        SharedPreferences sharedPreferences;
        int i14;
        long jCurrentTimeMillis;
        int iCurrentTimeMillis;
        int i15;
        TextView textView5;
        int i16;
        TextView textView6;
        TextView textView7;
        TextView textView8;
        TextView textView9;
        int i17;
        TextView textView10;
        int i18;
        String str3;
        boolean zG;
        String str4;
        Button button;
        Button button2;
        int iHashCode;
        Button button3;
        Button button4;
        Button button5;
        Button button6;
        Button button7;
        Button button8;
        Button button9;
        Button button10;
        Button button11;
        Button button12;
        Button button13;
        Button button14;
        Button button15;
        Button button16;
        Button button17;
        Button button18;
        String strOptString3;
        TextView textView11;
        View view2;
        View view3;
        int i19;
        int length3;
        int i20;
        JSONObject jSONObjectOptJSONObject2;
        String strOptString4;
        int iOptInt7;
        int i21;
        int iOptInt8;
        int iOptInt9;
        int iOptInt10;
        int iOptInt11;
        n0 n0Var = n0.a;
        JSONObject jSONObject = n0.m;
        JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("engine");
        JSONObject jSONObjectOptJSONObject4 = jSONObject.optJSONObject("live_summary");
        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("teams");
        if (jSONArrayOptJSONArray2 == null) {
            jSONArrayOptJSONArray2 = new JSONArray();
        }
        JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("guilds");
        if (jSONArrayOptJSONArray3 == null) {
            jSONArrayOptJSONArray3 = new JSONArray();
        }
        int iOptInt12 = jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1);
        int i22 = n0.i;
        boolean z2 = i22 > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7);
        boolean z3 = n0.j == 9;
        if (iOptInt12 > 0) {
            i22 = iOptInt12;
        } else if (!z2) {
            i22 = -1;
        }
        String strOptString5 = jSONObject.optString("active_guild_id", "");
        JSONObject jSONObjectF = f(jSONArrayOptJSONArray2, i22 > 0 ? i22 : j(jSONObject));
        int iOptInt13 = jSONObjectF != null ? jSONObjectF.optInt("id", -1) : i22;
        int iOptInt14 = (jSONObjectOptJSONObject4 == null || jSONObjectOptJSONObject4.isNull("team_id")) ? -1 : jSONObjectOptJSONObject4.optInt("team_id", -1);
        boolean z4 = jSONObjectOptJSONObject4 != null && ((iOptInt12 > 0 && iOptInt14 == iOptInt12) || ((iOptInt13 > 0 && iOptInt14 == iOptInt13) || (jSONObjectF == null && i22 <= 0)));
        if (z4) {
            a1.d(jSONObjectOptJSONObject4);
            str = strOptString5;
            iOptInt = Math.max(jSONObjectOptJSONObject4.optInt("match_started", 0), jSONObjectF != null ? jSONObjectF.optInt("matches_started", 0) : 0);
        } else {
            str = strOptString5;
            if (jSONObjectF != null) {
                iOptInt = jSONObjectF.optInt("matches_started", 0);
            } else {
                if (jSONObjectOptJSONObject4 == null) {
                    if (jSONObjectOptJSONObject3 != null) {
                        iOptInt = jSONObjectOptJSONObject3.optInt("matches_started", 0);
                    } else {
                        i = 0;
                    }
                    if (z4) {
                        a1.d(jSONObjectOptJSONObject4);
                        z = z3;
                        i2 = 0;
                        int iOptInt15 = jSONObjectOptJSONObject4.optInt("match_complete", 0);
                        if (jSONObjectF != null) {
                            iOptInt11 = jSONObjectF.optInt("matches_completed", 0);
                        } else {
                            iOptInt11 = 0;
                        }
                        iOptInt2 = Math.max(iOptInt15, iOptInt11);
                    } else {
                        z = z3;
                        i2 = 0;
                        if (jSONObjectF != null) {
                            iOptInt2 = jSONObjectF.optInt("matches_completed", 0);
                        } else {
                            if (jSONObjectOptJSONObject4 != null) {
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt2 = jSONObjectOptJSONObject3.optInt("matches_completed", 0);
                                } else {
                                    i3 = 0;
                                }
                                if (z4) {
                                    a1.d(jSONObjectOptJSONObject4);
                                    i4 = i;
                                    int iOptInt16 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
                                    if (jSONObjectF != null) {
                                        iOptInt10 = jSONObjectF.optInt("groups_created", i2);
                                    } else {
                                        iOptInt10 = i2;
                                    }
                                    iOptInt3 = Math.max(iOptInt16, iOptInt10);
                                } else {
                                    i4 = i;
                                    if (jSONObjectF != null) {
                                        iOptInt3 = jSONObjectF.optInt("groups_created", i2);
                                    } else {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            if (jSONObjectOptJSONObject3 != null) {
                                                iOptInt3 = jSONObjectOptJSONObject3.optInt("groups_created", i2);
                                            } else {
                                                i5 = i2;
                                            }
                                            if (z4) {
                                                if (jSONObjectF != null) {
                                                    iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                                                } else {
                                                    i6 = i5;
                                                    if (jSONObjectOptJSONObject4 != null) {
                                                        if (jSONObjectOptJSONObject3 != null) {
                                                            iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                                        } else {
                                                            iOptInt5 = 0;
                                                        }
                                                        iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                                        iOptInt4 = iOptInt6;
                                                    } else if (jSONObjectOptJSONObject3 != null) {
                                                        iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                                    } else {
                                                        iOptInt4 = 0;
                                                    }
                                                }
                                                if (z4) {
                                                    a1.d(jSONObjectOptJSONObject4);
                                                    if (jSONObjectOptJSONObject4.has("total_bots")) {
                                                        iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                                        if (iOptInt7 < 1) {
                                                            i21 = 1;
                                                        } else {
                                                            i21 = iOptInt7;
                                                        }
                                                        if (i22 > 0) {
                                                            iOptInt8 = i21;
                                                        } else {
                                                            iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                                        }
                                                        int i23 = i21;
                                                        length = iOptInt8;
                                                        i7 = i23;
                                                    } else {
                                                        length = 4;
                                                        if (jSONObjectF != null) {
                                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                            if (jSONArrayOptJSONArray != null) {
                                                                length = jSONArrayOptJSONArray.length();
                                                                if (length < 1) {
                                                                    length = 1;
                                                                }
                                                                if (i22 > 0) {
                                                                    length2 = jSONArrayOptJSONArray.length();
                                                                    int i24 = length;
                                                                    i8 = 0;
                                                                    i9 = 0;
                                                                    while (i8 < length2) {
                                                                        int i25 = length2;
                                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                                        JSONArray jSONArray2 = jSONArrayOptJSONArray;
                                                                        if (jSONObjectOptJSONObject != null || (strOptString = jSONObjectOptJSONObject.optString("status", "")) == null) {
                                                                            strOptString = "";
                                                                        }
                                                                        switch (strOptString) {
                                                                            case "ONLINE":
                                                                            case "IN_TEAM":
                                                                            case "SEARCHING":
                                                                            case "IN_MATCH":
                                                                                i10 = 1;
                                                                                i9++;
                                                                                break;
                                                                            default:
                                                                                i10 = 1;
                                                                                break;
                                                                        }
                                                                        i8 += i10;
                                                                        length2 = i25;
                                                                        jSONArrayOptJSONArray = jSONArray2;
                                                                    }
                                                                    length = i9;
                                                                    i7 = i24;
                                                                }
                                                            } else if (i22 > 0) {
                                                                i7 = 4;
                                                                length = 0;
                                                            }
                                                            i7 = length;
                                                        } else if (i22 > 0) {
                                                            i7 = length;
                                                        } else {
                                                            i7 = 4;
                                                            length = 0;
                                                        }
                                                    }
                                                } else {
                                                    length = 4;
                                                    if (jSONObjectF != null) {
                                                        jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                        if (jSONArrayOptJSONArray != null) {
                                                            length = jSONArrayOptJSONArray.length();
                                                            if (length < 1) {
                                                                length = 1;
                                                            }
                                                            if (i22 > 0) {
                                                                length2 = jSONArrayOptJSONArray.length();
                                                                int i26 = length;
                                                                i8 = 0;
                                                                i9 = 0;
                                                                while (i8 < length2) {
                                                                    int i27 = length2;
                                                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                                    JSONArray jSONArray3 = jSONArrayOptJSONArray;
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        strOptString = "";
                                                                    } else {
                                                                        strOptString = "";
                                                                    }
                                                                    switch (strOptString) {
                                                                        case -1958892973:
                                                                            if (strOptString.equals("ONLINE")) {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            } else {
                                                                                i10 = 1;
                                                                            }
                                                                            break;
                                                                        case -1608328905:
                                                                            if (strOptString.equals("IN_TEAM")) {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            } else {
                                                                                i10 = 1;
                                                                            }
                                                                            break;
                                                                        case 269844762:
                                                                            if (strOptString.equals("SEARCHING")) {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            } else {
                                                                                i10 = 1;
                                                                            }
                                                                            break;
                                                                        case 1674845707:
                                                                            if (strOptString.equals("IN_MATCH")) {
                                                                                i10 = 1;
                                                                            } else {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            }
                                                                            break;
                                                                        default:
                                                                            i10 = 1;
                                                                            break;
                                                                    }
                                                                    i8 += i10;
                                                                    length2 = i27;
                                                                    jSONArrayOptJSONArray = jSONArray3;
                                                                }
                                                                length = i9;
                                                                i7 = i26;
                                                            }
                                                        } else if (i22 > 0) {
                                                            i7 = 4;
                                                            length = 0;
                                                        }
                                                        i7 = length;
                                                    } else if (i22 > 0) {
                                                        i7 = length;
                                                    } else {
                                                        i7 = 4;
                                                        length = 0;
                                                    }
                                                }
                                                if (jSONObjectF != null || (strOptString4 = jSONObjectF.optString("guild_id", "")) == null) {
                                                    if (iOptInt12 > 0) {
                                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                                    } else {
                                                        strOptString2 = "";
                                                    }
                                                    a1.d(strOptString2);
                                                    if (e6.z(strOptString2)) {
                                                        strOptString2 = null;
                                                    }
                                                    if (strOptString2 == null) {
                                                        if (jSONObjectOptJSONObject4 != null || (strOptString2 = jSONObjectOptJSONObject4.optString("guild_id", "")) == null || e6.z(strOptString2)) {
                                                            strOptString2 = null;
                                                        }
                                                        if (strOptString2 == null) {
                                                            strOptString2 = str;
                                                        }
                                                    }
                                                } else {
                                                    if (e6.z(strOptString4)) {
                                                        strOptString4 = null;
                                                    }
                                                    if (strOptString4 == null) {
                                                        if (iOptInt12 > 0) {
                                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                                        } else {
                                                            strOptString2 = "";
                                                        }
                                                        a1.d(strOptString2);
                                                        if (e6.z(strOptString2)) {
                                                            strOptString2 = null;
                                                        }
                                                        if (strOptString2 == null) {
                                                            if (jSONObjectOptJSONObject4 != null) {
                                                                strOptString2 = null;
                                                            } else {
                                                                strOptString2 = null;
                                                            }
                                                            if (strOptString2 == null) {
                                                                strOptString2 = str;
                                                            }
                                                        }
                                                    } else {
                                                        strOptString2 = strOptString4;
                                                    }
                                                }
                                                a1.d(strOptString2);
                                                i11 = i7;
                                                if (!e6.z(strOptString2)) {
                                                    length3 = jSONArrayOptJSONArray3.length();
                                                    i12 = length;
                                                    i20 = 0;
                                                    while (true) {
                                                        if (i20 < length3) {
                                                            int i28 = length3;
                                                            jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                                            if (jSONObjectOptJSONObject2 == null) {
                                                                jSONArray = jSONArrayOptJSONArray3;
                                                            } else {
                                                                jSONArray = jSONArrayOptJSONArray3;
                                                                if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                                    String strOptString6 = jSONObjectOptJSONObject2.optString("name", "");
                                                                    a1.f("optString(...)", strOptString6);
                                                                    string = e6.F(strOptString6).toString();
                                                                    if (string.length() > 0) {
                                                                    }
                                                                }
                                                            }
                                                            i20++;
                                                            length3 = i28;
                                                            jSONArrayOptJSONArray3 = jSONArray;
                                                        } else {
                                                            jSONArray = jSONArrayOptJSONArray3;
                                                        }
                                                        if (jSONObjectF != null) {
                                                            String strOptString7 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                            a1.f("optString(...)", strOptString7);
                                                            string2 = e6.F(strOptString7).toString();
                                                            if (e6.z(string2)) {
                                                                string2 = "Team " + iOptInt13;
                                                            }
                                                        } else if (i22 > 0) {
                                                            string2 = "Team " + i22;
                                                        } else {
                                                            string2 = "No Team";
                                                        }
                                                        textView = this.g;
                                                        if (textView != null) {
                                                            a1.m("guildTxt");
                                                            throw null;
                                                        }
                                                        textView.setText(string);
                                                        textView2 = this.h;
                                                        if (textView2 != null) {
                                                            a1.m("teamTxt");
                                                            throw null;
                                                        }
                                                        textView2.setText(string2);
                                                        textView3 = this.h;
                                                        if (textView3 != null) {
                                                            a1.m("teamTxt");
                                                            throw null;
                                                        }
                                                        if (iOptInt12 > 0) {
                                                            i13 = this.t;
                                                        } else if (z2) {
                                                            i13 = this.v;
                                                        } else {
                                                            i13 = this.u;
                                                        }
                                                        textView3.setTextColor(i13);
                                                        if (iOptInt12 > 0) {
                                                            str2 = "RUN";
                                                        } else if (z2) {
                                                            str2 = "START";
                                                        } else {
                                                            str2 = "IDLE";
                                                        }
                                                        view = this.f;
                                                        if (view != null) {
                                                            a1.m("statusDot");
                                                            throw null;
                                                        }
                                                        if (!a1.b(view.getTag(), str2)) {
                                                            view2 = this.f;
                                                            if (view2 != null) {
                                                                a1.m("statusDot");
                                                                throw null;
                                                            }
                                                            view2.setTag(str2);
                                                            view3 = this.f;
                                                            if (view3 != null) {
                                                                a1.m("statusDot");
                                                                throw null;
                                                            }
                                                            GradientDrawable gradientDrawable = new GradientDrawable();
                                                            gradientDrawable.setShape(1);
                                                            if (str2.equals("RUN")) {
                                                                i19 = this.t;
                                                            } else if (str2.equals("START")) {
                                                                i19 = this.v;
                                                            } else {
                                                                i19 = this.s;
                                                            }
                                                            gradientDrawable.setColor(i19);
                                                            view3.setBackground(gradientDrawable);
                                                        }
                                                        if (i3 > 0) {
                                                            textView11 = this.j;
                                                            if (textView11 != null) {
                                                                a1.m("completedValTxt");
                                                                throw null;
                                                            }
                                                            textView11.setTextColor(this.t);
                                                            strValueOf = String.valueOf(i3);
                                                        } else if (i22 > 0) {
                                                            sharedPreferences = getSharedPreferences("preview", 0);
                                                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                            if (i14 == i22 || jCurrentTimeMillis <= 0) {
                                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                            }
                                                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                            if (iCurrentTimeMillis < 0) {
                                                                iCurrentTimeMillis = 0;
                                                            }
                                                            i15 = 540 - iCurrentTimeMillis;
                                                            if (i15 < 0) {
                                                                i15 = 0;
                                                            }
                                                            textView5 = this.j;
                                                            if (textView5 != null) {
                                                                a1.m("completedValTxt");
                                                                throw null;
                                                            }
                                                            if (i15 > 0) {
                                                                i16 = this.w;
                                                            } else {
                                                                i16 = this.v;
                                                            }
                                                            textView5.setTextColor(i16);
                                                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                                        } else {
                                                            textView4 = this.j;
                                                            if (textView4 != null) {
                                                                a1.m("completedValTxt");
                                                                throw null;
                                                            }
                                                            textView4.setTextColor(this.s);
                                                            strValueOf = "0 (Min 09:00)";
                                                        }
                                                        textView6 = this.i;
                                                        if (textView6 != null) {
                                                            a1.m("startedValTxt");
                                                            throw null;
                                                        }
                                                        textView6.setText(String.valueOf(i4));
                                                        textView7 = this.j;
                                                        if (textView7 != null) {
                                                            a1.m("completedValTxt");
                                                            throw null;
                                                        }
                                                        textView7.setText(strValueOf);
                                                        textView8 = this.k;
                                                        if (textView8 != null) {
                                                            a1.m("groupsValTxt");
                                                            throw null;
                                                        }
                                                        textView8.setText(String.valueOf(i6));
                                                        textView9 = this.l;
                                                        if (textView9 != null) {
                                                            a1.m("onlineValTxt");
                                                            throw null;
                                                        }
                                                        StringBuilder sb = new StringBuilder();
                                                        i17 = i12;
                                                        sb.append(i17);
                                                        sb.append("/");
                                                        sb.append(i11);
                                                        textView9.setText(sb.toString());
                                                        textView10 = this.l;
                                                        if (textView10 != null) {
                                                            a1.m("onlineValTxt");
                                                            throw null;
                                                        }
                                                        if (i22 <= 0 && i17 >= i11) {
                                                            i18 = this.t;
                                                        } else if (i17 > 0) {
                                                            i18 = this.u;
                                                        } else {
                                                            i18 = this.s;
                                                        }
                                                        textView10.setTextColor(i18);
                                                        if (jSONObjectF != null || (strOptString3 = jSONObjectF.optString("guild_id", "")) == null) {
                                                            str3 = str;
                                                        } else {
                                                            if (e6.z(strOptString3)) {
                                                                strOptString3 = null;
                                                            }
                                                            if (strOptString3 == null) {
                                                                str3 = str;
                                                            } else {
                                                                str3 = strOptString3;
                                                            }
                                                        }
                                                        a1.d(str3);
                                                        zG = g(jSONArray, str3);
                                                        if (z) {
                                                            str4 = "STOPPING";
                                                        } else if (i22 > 0) {
                                                            str4 = "STOP";
                                                        } else if (zG) {
                                                            str4 = "LOCKED";
                                                        } else {
                                                            str4 = "PLAY";
                                                        }
                                                        button = this.m;
                                                        if (button != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        if (a1.b(button.getTag(), str4)) {
                                                        }
                                                        button2 = this.m;
                                                        if (button2 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button2.setTag(str4);
                                                        iHashCode = str4.hashCode();
                                                        if (iHashCode != -2044123382) {
                                                            if (iHashCode != -1796691852) {
                                                                if (iHashCode == 2555906 && str4.equals("STOP")) {
                                                                    button15 = this.m;
                                                                    if (button15 != null) {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                    button15.setText("■ Stop");
                                                                    button16 = this.m;
                                                                    if (button16 != null) {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                    button16.setBackground(m());
                                                                    button17 = this.m;
                                                                    if (button17 != null) {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                    button17.setEnabled(true);
                                                                    button18 = this.m;
                                                                    if (button18 != null) {
                                                                        button18.setAlpha(1.0f);
                                                                        return;
                                                                    } else {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                }
                                                            } else if (str4.equals("STOPPING")) {
                                                                button11 = this.m;
                                                                if (button11 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button11.setText("Stopping...");
                                                                button12 = this.m;
                                                                if (button12 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button12.setBackground(m());
                                                                button13 = this.m;
                                                                if (button13 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button13.setEnabled(false);
                                                                button14 = this.m;
                                                                if (button14 != null) {
                                                                    button14.setAlpha(0.65f);
                                                                    return;
                                                                } else {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                            }
                                                        } else if (str4.equals("LOCKED")) {
                                                            button3 = this.m;
                                                            if (button3 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button3.setText("Guild Locked");
                                                            button4 = this.m;
                                                            if (button4 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button4.setBackground(m());
                                                            button5 = this.m;
                                                            if (button5 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button5.setEnabled(false);
                                                            button6 = this.m;
                                                            if (button6 != null) {
                                                                button6.setAlpha(0.42f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                        button7 = this.m;
                                                        if (button7 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button7.setText("▶ Play");
                                                        button8 = this.m;
                                                        if (button8 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button8.setBackground(h());
                                                        button9 = this.m;
                                                        if (button9 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button9.setEnabled(true);
                                                        button10 = this.m;
                                                        if (button10 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button10.setAlpha(1.0f);
                                                    }
                                                }
                                                jSONArray = jSONArrayOptJSONArray3;
                                                i12 = length;
                                                if (e6.z(strOptString2)) {
                                                    strOptString2 = "No Guild";
                                                }
                                                string = strOptString2;
                                                if (jSONObjectF != null) {
                                                    String strOptString8 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                    a1.f("optString(...)", strOptString8);
                                                    string2 = e6.F(strOptString8).toString();
                                                    if (e6.z(string2)) {
                                                        string2 = "Team " + iOptInt13;
                                                    }
                                                } else if (i22 > 0) {
                                                    string2 = "Team " + i22;
                                                } else {
                                                    string2 = "No Team";
                                                }
                                                textView = this.g;
                                                if (textView != null) {
                                                    a1.m("guildTxt");
                                                    throw null;
                                                }
                                                textView.setText(string);
                                                textView2 = this.h;
                                                if (textView2 != null) {
                                                    a1.m("teamTxt");
                                                    throw null;
                                                }
                                                textView2.setText(string2);
                                                textView3 = this.h;
                                                if (textView3 != null) {
                                                    a1.m("teamTxt");
                                                    throw null;
                                                }
                                                if (iOptInt12 > 0) {
                                                    i13 = this.t;
                                                } else if (z2) {
                                                    i13 = this.v;
                                                } else {
                                                    i13 = this.u;
                                                }
                                                textView3.setTextColor(i13);
                                                if (iOptInt12 > 0) {
                                                    str2 = "RUN";
                                                } else if (z2) {
                                                    str2 = "START";
                                                } else {
                                                    str2 = "IDLE";
                                                }
                                                view = this.f;
                                                if (view != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                if (!a1.b(view.getTag(), str2)) {
                                                    view2 = this.f;
                                                    if (view2 != null) {
                                                        a1.m("statusDot");
                                                        throw null;
                                                    }
                                                    view2.setTag(str2);
                                                    view3 = this.f;
                                                    if (view3 != null) {
                                                        a1.m("statusDot");
                                                        throw null;
                                                    }
                                                    GradientDrawable gradientDrawable2 = new GradientDrawable();
                                                    gradientDrawable2.setShape(1);
                                                    if (str2.equals("RUN")) {
                                                        i19 = this.t;
                                                    } else if (str2.equals("START")) {
                                                        i19 = this.v;
                                                    } else {
                                                        i19 = this.s;
                                                    }
                                                    gradientDrawable2.setColor(i19);
                                                    view3.setBackground(gradientDrawable2);
                                                }
                                                if (i3 > 0) {
                                                    textView11 = this.j;
                                                    if (textView11 != null) {
                                                        a1.m("completedValTxt");
                                                        throw null;
                                                    }
                                                    textView11.setTextColor(this.t);
                                                    strValueOf = String.valueOf(i3);
                                                } else if (i22 > 0) {
                                                    sharedPreferences = getSharedPreferences("preview", 0);
                                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                    if (i14 == i22) {
                                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                    } else {
                                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                    }
                                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                    if (iCurrentTimeMillis < 0) {
                                                        iCurrentTimeMillis = 0;
                                                    }
                                                    i15 = 540 - iCurrentTimeMillis;
                                                    if (i15 < 0) {
                                                        i15 = 0;
                                                    }
                                                    textView5 = this.j;
                                                    if (textView5 != null) {
                                                        a1.m("completedValTxt");
                                                        throw null;
                                                    }
                                                    if (i15 > 0) {
                                                        i16 = this.w;
                                                    } else {
                                                        i16 = this.v;
                                                    }
                                                    textView5.setTextColor(i16);
                                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                                } else {
                                                    textView4 = this.j;
                                                    if (textView4 != null) {
                                                        a1.m("completedValTxt");
                                                        throw null;
                                                    }
                                                    textView4.setTextColor(this.s);
                                                    strValueOf = "0 (Min 09:00)";
                                                }
                                                textView6 = this.i;
                                                if (textView6 != null) {
                                                    a1.m("startedValTxt");
                                                    throw null;
                                                }
                                                textView6.setText(String.valueOf(i4));
                                                textView7 = this.j;
                                                if (textView7 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView7.setText(strValueOf);
                                                textView8 = this.k;
                                                if (textView8 != null) {
                                                    a1.m("groupsValTxt");
                                                    throw null;
                                                }
                                                textView8.setText(String.valueOf(i6));
                                                textView9 = this.l;
                                                if (textView9 != null) {
                                                    a1.m("onlineValTxt");
                                                    throw null;
                                                }
                                                StringBuilder sb2 = new StringBuilder();
                                                i17 = i12;
                                                sb2.append(i17);
                                                sb2.append("/");
                                                sb2.append(i11);
                                                textView9.setText(sb2.toString());
                                                textView10 = this.l;
                                                if (textView10 != null) {
                                                    a1.m("onlineValTxt");
                                                    throw null;
                                                }
                                                if (i22 <= 0) {
                                                    if (i17 > 0) {
                                                        i18 = this.u;
                                                    } else {
                                                        i18 = this.s;
                                                    }
                                                } else if (i17 > 0) {
                                                    i18 = this.u;
                                                } else {
                                                    i18 = this.s;
                                                }
                                                textView10.setTextColor(i18);
                                                if (jSONObjectF != null) {
                                                    str3 = str;
                                                } else {
                                                    str3 = str;
                                                }
                                                a1.d(str3);
                                                zG = g(jSONArray, str3);
                                                if (z) {
                                                    str4 = "STOPPING";
                                                } else if (i22 > 0) {
                                                    str4 = "STOP";
                                                } else if (zG) {
                                                    str4 = "LOCKED";
                                                } else {
                                                    str4 = "PLAY";
                                                }
                                                button = this.m;
                                                if (button != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                if (a1.b(button.getTag(), str4)) {
                                                    button2 = this.m;
                                                    if (button2 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button2.setTag(str4);
                                                    iHashCode = str4.hashCode();
                                                    if (iHashCode != -2044123382) {
                                                        if (iHashCode != -1796691852) {
                                                            if (iHashCode == 2555906) {
                                                                button15 = this.m;
                                                                if (button15 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button15.setText("■ Stop");
                                                                button16 = this.m;
                                                                if (button16 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button16.setBackground(m());
                                                                button17 = this.m;
                                                                if (button17 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button17.setEnabled(true);
                                                                button18 = this.m;
                                                                if (button18 != null) {
                                                                    button18.setAlpha(1.0f);
                                                                    return;
                                                                } else {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                            }
                                                        } else if (str4.equals("STOPPING")) {
                                                            button11 = this.m;
                                                            if (button11 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button11.setText("Stopping...");
                                                            button12 = this.m;
                                                            if (button12 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button12.setBackground(m());
                                                            button13 = this.m;
                                                            if (button13 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button13.setEnabled(false);
                                                            button14 = this.m;
                                                            if (button14 != null) {
                                                                button14.setAlpha(0.65f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                    } else if (str4.equals("LOCKED")) {
                                                        button3 = this.m;
                                                        if (button3 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button3.setText("Guild Locked");
                                                        button4 = this.m;
                                                        if (button4 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button4.setBackground(m());
                                                        button5 = this.m;
                                                        if (button5 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button5.setEnabled(false);
                                                        button6 = this.m;
                                                        if (button6 != null) {
                                                            button6.setAlpha(0.42f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                    button7 = this.m;
                                                    if (button7 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button7.setText("▶ Play");
                                                    button8 = this.m;
                                                    if (button8 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button8.setBackground(h());
                                                    button9 = this.m;
                                                    if (button9 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button9.setEnabled(true);
                                                    button10 = this.m;
                                                    if (button10 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button10.setAlpha(1.0f);
                                                }
                                            }
                                            a1.d(jSONObjectOptJSONObject4);
                                            if (jSONObjectF != null) {
                                                iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                                            } else {
                                                iOptInt9 = i2;
                                            }
                                            iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                                            i6 = i5;
                                            iOptInt4 = iOptInt6;
                                            if (z4) {
                                                a1.d(jSONObjectOptJSONObject4);
                                                if (jSONObjectOptJSONObject4.has("total_bots")) {
                                                    iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                                    if (iOptInt7 < 1) {
                                                        i21 = 1;
                                                    } else {
                                                        i21 = iOptInt7;
                                                    }
                                                    if (i22 > 0) {
                                                        iOptInt8 = i21;
                                                    } else {
                                                        iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                                    }
                                                    int i29 = i21;
                                                    length = iOptInt8;
                                                    i7 = i29;
                                                } else {
                                                    length = 4;
                                                    if (jSONObjectF != null) {
                                                        jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                        if (jSONArrayOptJSONArray != null) {
                                                            length = jSONArrayOptJSONArray.length();
                                                            if (length < 1) {
                                                                length = 1;
                                                            }
                                                            if (i22 > 0) {
                                                                length2 = jSONArrayOptJSONArray.length();
                                                                int i210 = length;
                                                                i8 = 0;
                                                                i9 = 0;
                                                                while (i8 < length2) {
                                                                    int i211 = length2;
                                                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                                    JSONArray jSONArray4 = jSONArrayOptJSONArray;
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        strOptString = "";
                                                                    } else {
                                                                        strOptString = "";
                                                                    }
                                                                    switch (strOptString) {
                                                                        case -1958892973:
                                                                            if (strOptString.equals("ONLINE")) {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            } else {
                                                                                i10 = 1;
                                                                            }
                                                                            break;
                                                                        case -1608328905:
                                                                            if (strOptString.equals("IN_TEAM")) {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            } else {
                                                                                i10 = 1;
                                                                            }
                                                                            break;
                                                                        case 269844762:
                                                                            if (strOptString.equals("SEARCHING")) {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            } else {
                                                                                i10 = 1;
                                                                            }
                                                                            break;
                                                                        case 1674845707:
                                                                            if (strOptString.equals("IN_MATCH")) {
                                                                                i10 = 1;
                                                                            } else {
                                                                                i10 = 1;
                                                                                i9++;
                                                                            }
                                                                            break;
                                                                        default:
                                                                            i10 = 1;
                                                                            break;
                                                                    }
                                                                    i8 += i10;
                                                                    length2 = i211;
                                                                    jSONArrayOptJSONArray = jSONArray4;
                                                                }
                                                                length = i9;
                                                                i7 = i210;
                                                            }
                                                        } else if (i22 > 0) {
                                                            i7 = 4;
                                                            length = 0;
                                                        }
                                                        i7 = length;
                                                    } else if (i22 > 0) {
                                                        i7 = length;
                                                    } else {
                                                        i7 = 4;
                                                        length = 0;
                                                    }
                                                }
                                            } else {
                                                length = 4;
                                                if (jSONObjectF != null) {
                                                    jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                    if (jSONArrayOptJSONArray != null) {
                                                        length = jSONArrayOptJSONArray.length();
                                                        if (length < 1) {
                                                            length = 1;
                                                        }
                                                        if (i22 > 0) {
                                                            length2 = jSONArrayOptJSONArray.length();
                                                            int i212 = length;
                                                            i8 = 0;
                                                            i9 = 0;
                                                            while (i8 < length2) {
                                                                int i213 = length2;
                                                                jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                                JSONArray jSONArray5 = jSONArrayOptJSONArray;
                                                                if (jSONObjectOptJSONObject != null) {
                                                                    strOptString = "";
                                                                } else {
                                                                    strOptString = "";
                                                                }
                                                                switch (strOptString) {
                                                                    case -1958892973:
                                                                        if (strOptString.equals("ONLINE")) {
                                                                            i10 = 1;
                                                                            i9++;
                                                                        } else {
                                                                            i10 = 1;
                                                                        }
                                                                        break;
                                                                    case -1608328905:
                                                                        if (strOptString.equals("IN_TEAM")) {
                                                                            i10 = 1;
                                                                            i9++;
                                                                        } else {
                                                                            i10 = 1;
                                                                        }
                                                                        break;
                                                                    case 269844762:
                                                                        if (strOptString.equals("SEARCHING")) {
                                                                            i10 = 1;
                                                                            i9++;
                                                                        } else {
                                                                            i10 = 1;
                                                                        }
                                                                        break;
                                                                    case 1674845707:
                                                                        if (strOptString.equals("IN_MATCH")) {
                                                                            i10 = 1;
                                                                        } else {
                                                                            i10 = 1;
                                                                            i9++;
                                                                        }
                                                                        break;
                                                                    default:
                                                                        i10 = 1;
                                                                        break;
                                                                }
                                                                i8 += i10;
                                                                length2 = i213;
                                                                jSONArrayOptJSONArray = jSONArray5;
                                                            }
                                                            length = i9;
                                                            i7 = i212;
                                                        }
                                                    } else if (i22 > 0) {
                                                        i7 = 4;
                                                        length = 0;
                                                    }
                                                    i7 = length;
                                                } else if (i22 > 0) {
                                                    i7 = length;
                                                } else {
                                                    i7 = 4;
                                                    length = 0;
                                                }
                                            }
                                            if (jSONObjectF != null) {
                                                if (iOptInt12 > 0) {
                                                    strOptString2 = jSONObject.optString("running_guild_id", "");
                                                } else {
                                                    strOptString2 = "";
                                                }
                                                a1.d(strOptString2);
                                                if (e6.z(strOptString2)) {
                                                    strOptString2 = null;
                                                }
                                                if (strOptString2 == null) {
                                                    if (jSONObjectOptJSONObject4 != null) {
                                                        strOptString2 = null;
                                                    } else {
                                                        strOptString2 = null;
                                                    }
                                                    if (strOptString2 == null) {
                                                        strOptString2 = str;
                                                    }
                                                }
                                            } else {
                                                if (iOptInt12 > 0) {
                                                    strOptString2 = jSONObject.optString("running_guild_id", "");
                                                } else {
                                                    strOptString2 = "";
                                                }
                                                a1.d(strOptString2);
                                                if (e6.z(strOptString2)) {
                                                    strOptString2 = null;
                                                }
                                                if (strOptString2 == null) {
                                                    if (jSONObjectOptJSONObject4 != null) {
                                                        strOptString2 = null;
                                                    } else {
                                                        strOptString2 = null;
                                                    }
                                                    if (strOptString2 == null) {
                                                        strOptString2 = str;
                                                    }
                                                }
                                            }
                                            a1.d(strOptString2);
                                            i11 = i7;
                                            if (!e6.z(strOptString2)) {
                                                length3 = jSONArrayOptJSONArray3.length();
                                                i12 = length;
                                                i20 = 0;
                                                while (true) {
                                                    if (i20 < length3) {
                                                        int i214 = length3;
                                                        jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                                        if (jSONObjectOptJSONObject2 == null) {
                                                            jSONArray = jSONArrayOptJSONArray3;
                                                        } else {
                                                            jSONArray = jSONArrayOptJSONArray3;
                                                            if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                                String strOptString9 = jSONObjectOptJSONObject2.optString("name", "");
                                                                a1.f("optString(...)", strOptString9);
                                                                string = e6.F(strOptString9).toString();
                                                                if (string.length() > 0) {
                                                                }
                                                            }
                                                        }
                                                        i20++;
                                                        length3 = i214;
                                                        jSONArrayOptJSONArray3 = jSONArray;
                                                    } else {
                                                        jSONArray = jSONArrayOptJSONArray3;
                                                    }
                                                    if (jSONObjectF != null) {
                                                        String strOptString10 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                        a1.f("optString(...)", strOptString10);
                                                        string2 = e6.F(strOptString10).toString();
                                                        if (e6.z(string2)) {
                                                            string2 = "Team " + iOptInt13;
                                                        }
                                                    } else if (i22 > 0) {
                                                        string2 = "Team " + i22;
                                                    } else {
                                                        string2 = "No Team";
                                                    }
                                                    textView = this.g;
                                                    if (textView != null) {
                                                        a1.m("guildTxt");
                                                        throw null;
                                                    }
                                                    textView.setText(string);
                                                    textView2 = this.h;
                                                    if (textView2 != null) {
                                                        a1.m("teamTxt");
                                                        throw null;
                                                    }
                                                    textView2.setText(string2);
                                                    textView3 = this.h;
                                                    if (textView3 != null) {
                                                        a1.m("teamTxt");
                                                        throw null;
                                                    }
                                                    if (iOptInt12 > 0) {
                                                        i13 = this.t;
                                                    } else if (z2) {
                                                        i13 = this.v;
                                                    } else {
                                                        i13 = this.u;
                                                    }
                                                    textView3.setTextColor(i13);
                                                    if (iOptInt12 > 0) {
                                                        str2 = "RUN";
                                                    } else if (z2) {
                                                        str2 = "START";
                                                    } else {
                                                        str2 = "IDLE";
                                                    }
                                                    view = this.f;
                                                    if (view != null) {
                                                        a1.m("statusDot");
                                                        throw null;
                                                    }
                                                    if (!a1.b(view.getTag(), str2)) {
                                                        view2 = this.f;
                                                        if (view2 != null) {
                                                            a1.m("statusDot");
                                                            throw null;
                                                        }
                                                        view2.setTag(str2);
                                                        view3 = this.f;
                                                        if (view3 != null) {
                                                            a1.m("statusDot");
                                                            throw null;
                                                        }
                                                        GradientDrawable gradientDrawable3 = new GradientDrawable();
                                                        gradientDrawable3.setShape(1);
                                                        if (str2.equals("RUN")) {
                                                            i19 = this.t;
                                                        } else if (str2.equals("START")) {
                                                            i19 = this.v;
                                                        } else {
                                                            i19 = this.s;
                                                        }
                                                        gradientDrawable3.setColor(i19);
                                                        view3.setBackground(gradientDrawable3);
                                                    }
                                                    if (i3 > 0) {
                                                        textView11 = this.j;
                                                        if (textView11 != null) {
                                                            a1.m("completedValTxt");
                                                            throw null;
                                                        }
                                                        textView11.setTextColor(this.t);
                                                        strValueOf = String.valueOf(i3);
                                                    } else if (i22 > 0) {
                                                        sharedPreferences = getSharedPreferences("preview", 0);
                                                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                        if (i14 == i22) {
                                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                        } else {
                                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                        }
                                                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                        if (iCurrentTimeMillis < 0) {
                                                            iCurrentTimeMillis = 0;
                                                        }
                                                        i15 = 540 - iCurrentTimeMillis;
                                                        if (i15 < 0) {
                                                            i15 = 0;
                                                        }
                                                        textView5 = this.j;
                                                        if (textView5 != null) {
                                                            a1.m("completedValTxt");
                                                            throw null;
                                                        }
                                                        if (i15 > 0) {
                                                            i16 = this.w;
                                                        } else {
                                                            i16 = this.v;
                                                        }
                                                        textView5.setTextColor(i16);
                                                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                                    } else {
                                                        textView4 = this.j;
                                                        if (textView4 != null) {
                                                            a1.m("completedValTxt");
                                                            throw null;
                                                        }
                                                        textView4.setTextColor(this.s);
                                                        strValueOf = "0 (Min 09:00)";
                                                    }
                                                    textView6 = this.i;
                                                    if (textView6 != null) {
                                                        a1.m("startedValTxt");
                                                        throw null;
                                                    }
                                                    textView6.setText(String.valueOf(i4));
                                                    textView7 = this.j;
                                                    if (textView7 != null) {
                                                        a1.m("completedValTxt");
                                                        throw null;
                                                    }
                                                    textView7.setText(strValueOf);
                                                    textView8 = this.k;
                                                    if (textView8 != null) {
                                                        a1.m("groupsValTxt");
                                                        throw null;
                                                    }
                                                    textView8.setText(String.valueOf(i6));
                                                    textView9 = this.l;
                                                    if (textView9 != null) {
                                                        a1.m("onlineValTxt");
                                                        throw null;
                                                    }
                                                    StringBuilder sb3 = new StringBuilder();
                                                    i17 = i12;
                                                    sb3.append(i17);
                                                    sb3.append("/");
                                                    sb3.append(i11);
                                                    textView9.setText(sb3.toString());
                                                    textView10 = this.l;
                                                    if (textView10 != null) {
                                                        a1.m("onlineValTxt");
                                                        throw null;
                                                    }
                                                    if (i22 <= 0) {
                                                        if (i17 > 0) {
                                                            i18 = this.u;
                                                        } else {
                                                            i18 = this.s;
                                                        }
                                                    } else if (i17 > 0) {
                                                        i18 = this.u;
                                                    } else {
                                                        i18 = this.s;
                                                    }
                                                    textView10.setTextColor(i18);
                                                    if (jSONObjectF != null) {
                                                        str3 = str;
                                                    } else {
                                                        str3 = str;
                                                    }
                                                    a1.d(str3);
                                                    zG = g(jSONArray, str3);
                                                    if (z) {
                                                        str4 = "STOPPING";
                                                    } else if (i22 > 0) {
                                                        str4 = "STOP";
                                                    } else if (zG) {
                                                        str4 = "LOCKED";
                                                    } else {
                                                        str4 = "PLAY";
                                                    }
                                                    button = this.m;
                                                    if (button != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    if (a1.b(button.getTag(), str4)) {
                                                        button2 = this.m;
                                                        if (button2 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button2.setTag(str4);
                                                        iHashCode = str4.hashCode();
                                                        if (iHashCode != -2044123382) {
                                                            if (iHashCode != -1796691852) {
                                                                if (iHashCode == 2555906) {
                                                                    button15 = this.m;
                                                                    if (button15 != null) {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                    button15.setText("■ Stop");
                                                                    button16 = this.m;
                                                                    if (button16 != null) {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                    button16.setBackground(m());
                                                                    button17 = this.m;
                                                                    if (button17 != null) {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                    button17.setEnabled(true);
                                                                    button18 = this.m;
                                                                    if (button18 != null) {
                                                                        button18.setAlpha(1.0f);
                                                                        return;
                                                                    } else {
                                                                        a1.m("toggleBtn");
                                                                        throw null;
                                                                    }
                                                                }
                                                            } else if (str4.equals("STOPPING")) {
                                                                button11 = this.m;
                                                                if (button11 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button11.setText("Stopping...");
                                                                button12 = this.m;
                                                                if (button12 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button12.setBackground(m());
                                                                button13 = this.m;
                                                                if (button13 != null) {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                                button13.setEnabled(false);
                                                                button14 = this.m;
                                                                if (button14 != null) {
                                                                    button14.setAlpha(0.65f);
                                                                    return;
                                                                } else {
                                                                    a1.m("toggleBtn");
                                                                    throw null;
                                                                }
                                                            }
                                                        } else if (str4.equals("LOCKED")) {
                                                            button3 = this.m;
                                                            if (button3 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button3.setText("Guild Locked");
                                                            button4 = this.m;
                                                            if (button4 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button4.setBackground(m());
                                                            button5 = this.m;
                                                            if (button5 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button5.setEnabled(false);
                                                            button6 = this.m;
                                                            if (button6 != null) {
                                                                button6.setAlpha(0.42f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                        button7 = this.m;
                                                        if (button7 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button7.setText("▶ Play");
                                                        button8 = this.m;
                                                        if (button8 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button8.setBackground(h());
                                                        button9 = this.m;
                                                        if (button9 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button9.setEnabled(true);
                                                        button10 = this.m;
                                                        if (button10 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button10.setAlpha(1.0f);
                                                    }
                                                }
                                            }
                                            jSONArray = jSONArrayOptJSONArray3;
                                            i12 = length;
                                            if (e6.z(strOptString2)) {
                                                strOptString2 = "No Guild";
                                            }
                                            string = strOptString2;
                                            if (jSONObjectF != null) {
                                                String strOptString11 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                a1.f("optString(...)", strOptString11);
                                                string2 = e6.F(strOptString11).toString();
                                                if (e6.z(string2)) {
                                                    string2 = "Team " + iOptInt13;
                                                }
                                            } else if (i22 > 0) {
                                                string2 = "Team " + i22;
                                            } else {
                                                string2 = "No Team";
                                            }
                                            textView = this.g;
                                            if (textView != null) {
                                                a1.m("guildTxt");
                                                throw null;
                                            }
                                            textView.setText(string);
                                            textView2 = this.h;
                                            if (textView2 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            textView2.setText(string2);
                                            textView3 = this.h;
                                            if (textView3 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            if (iOptInt12 > 0) {
                                                i13 = this.t;
                                            } else if (z2) {
                                                i13 = this.v;
                                            } else {
                                                i13 = this.u;
                                            }
                                            textView3.setTextColor(i13);
                                            if (iOptInt12 > 0) {
                                                str2 = "RUN";
                                            } else if (z2) {
                                                str2 = "START";
                                            } else {
                                                str2 = "IDLE";
                                            }
                                            view = this.f;
                                            if (view != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            if (!a1.b(view.getTag(), str2)) {
                                                view2 = this.f;
                                                if (view2 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                view2.setTag(str2);
                                                view3 = this.f;
                                                if (view3 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                GradientDrawable gradientDrawable4 = new GradientDrawable();
                                                gradientDrawable4.setShape(1);
                                                if (str2.equals("RUN")) {
                                                    i19 = this.t;
                                                } else if (str2.equals("START")) {
                                                    i19 = this.v;
                                                } else {
                                                    i19 = this.s;
                                                }
                                                gradientDrawable4.setColor(i19);
                                                view3.setBackground(gradientDrawable4);
                                            }
                                            if (i3 > 0) {
                                                textView11 = this.j;
                                                if (textView11 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView11.setTextColor(this.t);
                                                strValueOf = String.valueOf(i3);
                                            } else if (i22 > 0) {
                                                sharedPreferences = getSharedPreferences("preview", 0);
                                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                if (i14 == i22) {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                } else {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                }
                                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                if (iCurrentTimeMillis < 0) {
                                                    iCurrentTimeMillis = 0;
                                                }
                                                i15 = 540 - iCurrentTimeMillis;
                                                if (i15 < 0) {
                                                    i15 = 0;
                                                }
                                                textView5 = this.j;
                                                if (textView5 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                if (i15 > 0) {
                                                    i16 = this.w;
                                                } else {
                                                    i16 = this.v;
                                                }
                                                textView5.setTextColor(i16);
                                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                            } else {
                                                textView4 = this.j;
                                                if (textView4 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView4.setTextColor(this.s);
                                                strValueOf = "0 (Min 09:00)";
                                            }
                                            textView6 = this.i;
                                            if (textView6 != null) {
                                                a1.m("startedValTxt");
                                                throw null;
                                            }
                                            textView6.setText(String.valueOf(i4));
                                            textView7 = this.j;
                                            if (textView7 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView7.setText(strValueOf);
                                            textView8 = this.k;
                                            if (textView8 != null) {
                                                a1.m("groupsValTxt");
                                                throw null;
                                            }
                                            textView8.setText(String.valueOf(i6));
                                            textView9 = this.l;
                                            if (textView9 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            StringBuilder sb4 = new StringBuilder();
                                            i17 = i12;
                                            sb4.append(i17);
                                            sb4.append("/");
                                            sb4.append(i11);
                                            textView9.setText(sb4.toString());
                                            textView10 = this.l;
                                            if (textView10 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            if (i22 <= 0) {
                                                if (i17 > 0) {
                                                    i18 = this.u;
                                                } else {
                                                    i18 = this.s;
                                                }
                                            } else if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                            textView10.setTextColor(i18);
                                            if (jSONObjectF != null) {
                                                str3 = str;
                                            } else {
                                                str3 = str;
                                            }
                                            a1.d(str3);
                                            zG = g(jSONArray, str3);
                                            if (z) {
                                                str4 = "STOPPING";
                                            } else if (i22 > 0) {
                                                str4 = "STOP";
                                            } else if (zG) {
                                                str4 = "LOCKED";
                                            } else {
                                                str4 = "PLAY";
                                            }
                                            button = this.m;
                                            if (button != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            if (a1.b(button.getTag(), str4)) {
                                                button2 = this.m;
                                                if (button2 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button2.setTag(str4);
                                                iHashCode = str4.hashCode();
                                                if (iHashCode != -2044123382) {
                                                    if (iHashCode != -1796691852) {
                                                        if (iHashCode == 2555906) {
                                                            button15 = this.m;
                                                            if (button15 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button15.setText("■ Stop");
                                                            button16 = this.m;
                                                            if (button16 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button16.setBackground(m());
                                                            button17 = this.m;
                                                            if (button17 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button17.setEnabled(true);
                                                            button18 = this.m;
                                                            if (button18 != null) {
                                                                button18.setAlpha(1.0f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                    } else if (str4.equals("STOPPING")) {
                                                        button11 = this.m;
                                                        if (button11 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button11.setText("Stopping...");
                                                        button12 = this.m;
                                                        if (button12 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button12.setBackground(m());
                                                        button13 = this.m;
                                                        if (button13 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button13.setEnabled(false);
                                                        button14 = this.m;
                                                        if (button14 != null) {
                                                            button14.setAlpha(0.65f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("LOCKED")) {
                                                    button3 = this.m;
                                                    if (button3 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button3.setText("Guild Locked");
                                                    button4 = this.m;
                                                    if (button4 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button4.setBackground(m());
                                                    button5 = this.m;
                                                    if (button5 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button5.setEnabled(false);
                                                    button6 = this.m;
                                                    if (button6 != null) {
                                                        button6.setAlpha(0.42f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                                button7 = this.m;
                                                if (button7 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button7.setText("▶ Play");
                                                button8 = this.m;
                                                if (button8 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button8.setBackground(h());
                                                button9 = this.m;
                                                if (button9 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button9.setEnabled(true);
                                                button10 = this.m;
                                                if (button10 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button10.setAlpha(1.0f);
                                            }
                                        }
                                        iOptInt3 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
                                    }
                                }
                                i5 = iOptInt3;
                                if (z4) {
                                    if (jSONObjectF != null) {
                                        iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                                    } else {
                                        i6 = i5;
                                        if (jSONObjectOptJSONObject4 != null) {
                                            if (jSONObjectOptJSONObject3 != null) {
                                                iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                            } else {
                                                iOptInt5 = 0;
                                            }
                                            iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                            iOptInt4 = iOptInt6;
                                        } else if (jSONObjectOptJSONObject3 != null) {
                                            iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                        } else {
                                            iOptInt4 = 0;
                                        }
                                    }
                                    if (z4) {
                                        a1.d(jSONObjectOptJSONObject4);
                                        if (jSONObjectOptJSONObject4.has("total_bots")) {
                                            iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                            if (iOptInt7 < 1) {
                                                i21 = 1;
                                            } else {
                                                i21 = iOptInt7;
                                            }
                                            if (i22 > 0) {
                                                iOptInt8 = i21;
                                            } else {
                                                iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                            }
                                            int i215 = i21;
                                            length = iOptInt8;
                                            i7 = i215;
                                        } else {
                                            length = 4;
                                            if (jSONObjectF != null) {
                                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                if (jSONArrayOptJSONArray != null) {
                                                    length = jSONArrayOptJSONArray.length();
                                                    if (length < 1) {
                                                        length = 1;
                                                    }
                                                    if (i22 > 0) {
                                                        length2 = jSONArrayOptJSONArray.length();
                                                        int i216 = length;
                                                        i8 = 0;
                                                        i9 = 0;
                                                        while (i8 < length2) {
                                                            int i217 = length2;
                                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                            JSONArray jSONArray6 = jSONArrayOptJSONArray;
                                                            if (jSONObjectOptJSONObject != null) {
                                                                strOptString = "";
                                                            } else {
                                                                strOptString = "";
                                                            }
                                                            switch (strOptString) {
                                                                case -1958892973:
                                                                    if (strOptString.equals("ONLINE")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case -1608328905:
                                                                    if (strOptString.equals("IN_TEAM")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case 269844762:
                                                                    if (strOptString.equals("SEARCHING")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case 1674845707:
                                                                    if (strOptString.equals("IN_MATCH")) {
                                                                        i10 = 1;
                                                                    } else {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    }
                                                                    break;
                                                                default:
                                                                    i10 = 1;
                                                                    break;
                                                            }
                                                            i8 += i10;
                                                            length2 = i217;
                                                            jSONArrayOptJSONArray = jSONArray6;
                                                        }
                                                        length = i9;
                                                        i7 = i216;
                                                    }
                                                } else if (i22 > 0) {
                                                    i7 = 4;
                                                    length = 0;
                                                }
                                                i7 = length;
                                            } else if (i22 > 0) {
                                                i7 = length;
                                            } else {
                                                i7 = 4;
                                                length = 0;
                                            }
                                        }
                                    } else {
                                        length = 4;
                                        if (jSONObjectF != null) {
                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                if (length < 1) {
                                                    length = 1;
                                                }
                                                if (i22 > 0) {
                                                    length2 = jSONArrayOptJSONArray.length();
                                                    int i218 = length;
                                                    i8 = 0;
                                                    i9 = 0;
                                                    while (i8 < length2) {
                                                        int i219 = length2;
                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                        JSONArray jSONArray7 = jSONArrayOptJSONArray;
                                                        if (jSONObjectOptJSONObject != null) {
                                                            strOptString = "";
                                                        } else {
                                                            strOptString = "";
                                                        }
                                                        switch (strOptString) {
                                                            case -1958892973:
                                                                if (strOptString.equals("ONLINE")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case -1608328905:
                                                                if (strOptString.equals("IN_TEAM")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 269844762:
                                                                if (strOptString.equals("SEARCHING")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 1674845707:
                                                                if (strOptString.equals("IN_MATCH")) {
                                                                    i10 = 1;
                                                                } else {
                                                                    i10 = 1;
                                                                    i9++;
                                                                }
                                                                break;
                                                            default:
                                                                i10 = 1;
                                                                break;
                                                        }
                                                        i8 += i10;
                                                        length2 = i219;
                                                        jSONArrayOptJSONArray = jSONArray7;
                                                    }
                                                    length = i9;
                                                    i7 = i218;
                                                }
                                            } else if (i22 > 0) {
                                                i7 = 4;
                                                length = 0;
                                            }
                                            i7 = length;
                                        } else if (i22 > 0) {
                                            i7 = length;
                                        } else {
                                            i7 = 4;
                                            length = 0;
                                        }
                                    }
                                    if (jSONObjectF != null) {
                                        if (iOptInt12 > 0) {
                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                        } else {
                                            strOptString2 = "";
                                        }
                                        a1.d(strOptString2);
                                        if (e6.z(strOptString2)) {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            if (strOptString2 == null) {
                                                strOptString2 = str;
                                            }
                                        }
                                    } else {
                                        if (iOptInt12 > 0) {
                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                        } else {
                                            strOptString2 = "";
                                        }
                                        a1.d(strOptString2);
                                        if (e6.z(strOptString2)) {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            if (strOptString2 == null) {
                                                strOptString2 = str;
                                            }
                                        }
                                    }
                                    a1.d(strOptString2);
                                    i11 = i7;
                                    if (!e6.z(strOptString2)) {
                                        length3 = jSONArrayOptJSONArray3.length();
                                        i12 = length;
                                        i20 = 0;
                                        while (true) {
                                            if (i20 < length3) {
                                                int i2110 = length3;
                                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                                if (jSONObjectOptJSONObject2 == null) {
                                                    jSONArray = jSONArrayOptJSONArray3;
                                                } else {
                                                    jSONArray = jSONArrayOptJSONArray3;
                                                    if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                        String strOptString12 = jSONObjectOptJSONObject2.optString("name", "");
                                                        a1.f("optString(...)", strOptString12);
                                                        string = e6.F(strOptString12).toString();
                                                        if (string.length() > 0) {
                                                        }
                                                    }
                                                }
                                                i20++;
                                                length3 = i2110;
                                                jSONArrayOptJSONArray3 = jSONArray;
                                            } else {
                                                jSONArray = jSONArrayOptJSONArray3;
                                            }
                                            if (jSONObjectF != null) {
                                                String strOptString13 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                a1.f("optString(...)", strOptString13);
                                                string2 = e6.F(strOptString13).toString();
                                                if (e6.z(string2)) {
                                                    string2 = "Team " + iOptInt13;
                                                }
                                            } else if (i22 > 0) {
                                                string2 = "Team " + i22;
                                            } else {
                                                string2 = "No Team";
                                            }
                                            textView = this.g;
                                            if (textView != null) {
                                                a1.m("guildTxt");
                                                throw null;
                                            }
                                            textView.setText(string);
                                            textView2 = this.h;
                                            if (textView2 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            textView2.setText(string2);
                                            textView3 = this.h;
                                            if (textView3 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            if (iOptInt12 > 0) {
                                                i13 = this.t;
                                            } else if (z2) {
                                                i13 = this.v;
                                            } else {
                                                i13 = this.u;
                                            }
                                            textView3.setTextColor(i13);
                                            if (iOptInt12 > 0) {
                                                str2 = "RUN";
                                            } else if (z2) {
                                                str2 = "START";
                                            } else {
                                                str2 = "IDLE";
                                            }
                                            view = this.f;
                                            if (view != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            if (!a1.b(view.getTag(), str2)) {
                                                view2 = this.f;
                                                if (view2 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                view2.setTag(str2);
                                                view3 = this.f;
                                                if (view3 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                GradientDrawable gradientDrawable5 = new GradientDrawable();
                                                gradientDrawable5.setShape(1);
                                                if (str2.equals("RUN")) {
                                                    i19 = this.t;
                                                } else if (str2.equals("START")) {
                                                    i19 = this.v;
                                                } else {
                                                    i19 = this.s;
                                                }
                                                gradientDrawable5.setColor(i19);
                                                view3.setBackground(gradientDrawable5);
                                            }
                                            if (i3 > 0) {
                                                textView11 = this.j;
                                                if (textView11 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView11.setTextColor(this.t);
                                                strValueOf = String.valueOf(i3);
                                            } else if (i22 > 0) {
                                                sharedPreferences = getSharedPreferences("preview", 0);
                                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                if (i14 == i22) {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                } else {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                }
                                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                if (iCurrentTimeMillis < 0) {
                                                    iCurrentTimeMillis = 0;
                                                }
                                                i15 = 540 - iCurrentTimeMillis;
                                                if (i15 < 0) {
                                                    i15 = 0;
                                                }
                                                textView5 = this.j;
                                                if (textView5 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                if (i15 > 0) {
                                                    i16 = this.w;
                                                } else {
                                                    i16 = this.v;
                                                }
                                                textView5.setTextColor(i16);
                                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                            } else {
                                                textView4 = this.j;
                                                if (textView4 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView4.setTextColor(this.s);
                                                strValueOf = "0 (Min 09:00)";
                                            }
                                            textView6 = this.i;
                                            if (textView6 != null) {
                                                a1.m("startedValTxt");
                                                throw null;
                                            }
                                            textView6.setText(String.valueOf(i4));
                                            textView7 = this.j;
                                            if (textView7 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView7.setText(strValueOf);
                                            textView8 = this.k;
                                            if (textView8 != null) {
                                                a1.m("groupsValTxt");
                                                throw null;
                                            }
                                            textView8.setText(String.valueOf(i6));
                                            textView9 = this.l;
                                            if (textView9 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            StringBuilder sb5 = new StringBuilder();
                                            i17 = i12;
                                            sb5.append(i17);
                                            sb5.append("/");
                                            sb5.append(i11);
                                            textView9.setText(sb5.toString());
                                            textView10 = this.l;
                                            if (textView10 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            if (i22 <= 0) {
                                                if (i17 > 0) {
                                                    i18 = this.u;
                                                } else {
                                                    i18 = this.s;
                                                }
                                            } else if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                            textView10.setTextColor(i18);
                                            if (jSONObjectF != null) {
                                                str3 = str;
                                            } else {
                                                str3 = str;
                                            }
                                            a1.d(str3);
                                            zG = g(jSONArray, str3);
                                            if (z) {
                                                str4 = "STOPPING";
                                            } else if (i22 > 0) {
                                                str4 = "STOP";
                                            } else if (zG) {
                                                str4 = "LOCKED";
                                            } else {
                                                str4 = "PLAY";
                                            }
                                            button = this.m;
                                            if (button != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            if (a1.b(button.getTag(), str4)) {
                                                button2 = this.m;
                                                if (button2 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button2.setTag(str4);
                                                iHashCode = str4.hashCode();
                                                if (iHashCode != -2044123382) {
                                                    if (iHashCode != -1796691852) {
                                                        if (iHashCode == 2555906) {
                                                            button15 = this.m;
                                                            if (button15 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button15.setText("■ Stop");
                                                            button16 = this.m;
                                                            if (button16 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button16.setBackground(m());
                                                            button17 = this.m;
                                                            if (button17 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button17.setEnabled(true);
                                                            button18 = this.m;
                                                            if (button18 != null) {
                                                                button18.setAlpha(1.0f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                    } else if (str4.equals("STOPPING")) {
                                                        button11 = this.m;
                                                        if (button11 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button11.setText("Stopping...");
                                                        button12 = this.m;
                                                        if (button12 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button12.setBackground(m());
                                                        button13 = this.m;
                                                        if (button13 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button13.setEnabled(false);
                                                        button14 = this.m;
                                                        if (button14 != null) {
                                                            button14.setAlpha(0.65f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("LOCKED")) {
                                                    button3 = this.m;
                                                    if (button3 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button3.setText("Guild Locked");
                                                    button4 = this.m;
                                                    if (button4 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button4.setBackground(m());
                                                    button5 = this.m;
                                                    if (button5 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button5.setEnabled(false);
                                                    button6 = this.m;
                                                    if (button6 != null) {
                                                        button6.setAlpha(0.42f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                                button7 = this.m;
                                                if (button7 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button7.setText("▶ Play");
                                                button8 = this.m;
                                                if (button8 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button8.setBackground(h());
                                                button9 = this.m;
                                                if (button9 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button9.setEnabled(true);
                                                button10 = this.m;
                                                if (button10 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button10.setAlpha(1.0f);
                                            }
                                        }
                                    }
                                    jSONArray = jSONArrayOptJSONArray3;
                                    i12 = length;
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = "No Guild";
                                    }
                                    string = strOptString2;
                                    if (jSONObjectF != null) {
                                        String strOptString14 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                        a1.f("optString(...)", strOptString14);
                                        string2 = e6.F(strOptString14).toString();
                                        if (e6.z(string2)) {
                                            string2 = "Team " + iOptInt13;
                                        }
                                    } else if (i22 > 0) {
                                        string2 = "Team " + i22;
                                    } else {
                                        string2 = "No Team";
                                    }
                                    textView = this.g;
                                    if (textView != null) {
                                        a1.m("guildTxt");
                                        throw null;
                                    }
                                    textView.setText(string);
                                    textView2 = this.h;
                                    if (textView2 != null) {
                                        a1.m("teamTxt");
                                        throw null;
                                    }
                                    textView2.setText(string2);
                                    textView3 = this.h;
                                    if (textView3 != null) {
                                        a1.m("teamTxt");
                                        throw null;
                                    }
                                    if (iOptInt12 > 0) {
                                        i13 = this.t;
                                    } else if (z2) {
                                        i13 = this.v;
                                    } else {
                                        i13 = this.u;
                                    }
                                    textView3.setTextColor(i13);
                                    if (iOptInt12 > 0) {
                                        str2 = "RUN";
                                    } else if (z2) {
                                        str2 = "START";
                                    } else {
                                        str2 = "IDLE";
                                    }
                                    view = this.f;
                                    if (view != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    if (!a1.b(view.getTag(), str2)) {
                                        view2 = this.f;
                                        if (view2 != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        view2.setTag(str2);
                                        view3 = this.f;
                                        if (view3 != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        GradientDrawable gradientDrawable6 = new GradientDrawable();
                                        gradientDrawable6.setShape(1);
                                        if (str2.equals("RUN")) {
                                            i19 = this.t;
                                        } else if (str2.equals("START")) {
                                            i19 = this.v;
                                        } else {
                                            i19 = this.s;
                                        }
                                        gradientDrawable6.setColor(i19);
                                        view3.setBackground(gradientDrawable6);
                                    }
                                    if (i3 > 0) {
                                        textView11 = this.j;
                                        if (textView11 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView11.setTextColor(this.t);
                                        strValueOf = String.valueOf(i3);
                                    } else if (i22 > 0) {
                                        sharedPreferences = getSharedPreferences("preview", 0);
                                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                        if (i14 == i22) {
                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                        } else {
                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                        }
                                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                        if (iCurrentTimeMillis < 0) {
                                            iCurrentTimeMillis = 0;
                                        }
                                        i15 = 540 - iCurrentTimeMillis;
                                        if (i15 < 0) {
                                            i15 = 0;
                                        }
                                        textView5 = this.j;
                                        if (textView5 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        if (i15 > 0) {
                                            i16 = this.w;
                                        } else {
                                            i16 = this.v;
                                        }
                                        textView5.setTextColor(i16);
                                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                    } else {
                                        textView4 = this.j;
                                        if (textView4 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView4.setTextColor(this.s);
                                        strValueOf = "0 (Min 09:00)";
                                    }
                                    textView6 = this.i;
                                    if (textView6 != null) {
                                        a1.m("startedValTxt");
                                        throw null;
                                    }
                                    textView6.setText(String.valueOf(i4));
                                    textView7 = this.j;
                                    if (textView7 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView7.setText(strValueOf);
                                    textView8 = this.k;
                                    if (textView8 != null) {
                                        a1.m("groupsValTxt");
                                        throw null;
                                    }
                                    textView8.setText(String.valueOf(i6));
                                    textView9 = this.l;
                                    if (textView9 != null) {
                                        a1.m("onlineValTxt");
                                        throw null;
                                    }
                                    StringBuilder sb6 = new StringBuilder();
                                    i17 = i12;
                                    sb6.append(i17);
                                    sb6.append("/");
                                    sb6.append(i11);
                                    textView9.setText(sb6.toString());
                                    textView10 = this.l;
                                    if (textView10 != null) {
                                        a1.m("onlineValTxt");
                                        throw null;
                                    }
                                    if (i22 <= 0) {
                                        if (i17 > 0) {
                                            i18 = this.u;
                                        } else {
                                            i18 = this.s;
                                        }
                                    } else if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                    textView10.setTextColor(i18);
                                    if (jSONObjectF != null) {
                                        str3 = str;
                                    } else {
                                        str3 = str;
                                    }
                                    a1.d(str3);
                                    zG = g(jSONArray, str3);
                                    if (z) {
                                        str4 = "STOPPING";
                                    } else if (i22 > 0) {
                                        str4 = "STOP";
                                    } else if (zG) {
                                        str4 = "LOCKED";
                                    } else {
                                        str4 = "PLAY";
                                    }
                                    button = this.m;
                                    if (button != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    if (a1.b(button.getTag(), str4)) {
                                        button2 = this.m;
                                        if (button2 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button2.setTag(str4);
                                        iHashCode = str4.hashCode();
                                        if (iHashCode != -2044123382) {
                                            if (iHashCode != -1796691852) {
                                                if (iHashCode == 2555906) {
                                                    button15 = this.m;
                                                    if (button15 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button15.setText("■ Stop");
                                                    button16 = this.m;
                                                    if (button16 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button16.setBackground(m());
                                                    button17 = this.m;
                                                    if (button17 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button17.setEnabled(true);
                                                    button18 = this.m;
                                                    if (button18 != null) {
                                                        button18.setAlpha(1.0f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                            } else if (str4.equals("STOPPING")) {
                                                button11 = this.m;
                                                if (button11 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button11.setText("Stopping...");
                                                button12 = this.m;
                                                if (button12 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button12.setBackground(m());
                                                button13 = this.m;
                                                if (button13 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button13.setEnabled(false);
                                                button14 = this.m;
                                                if (button14 != null) {
                                                    button14.setAlpha(0.65f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("LOCKED")) {
                                            button3 = this.m;
                                            if (button3 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button3.setText("Guild Locked");
                                            button4 = this.m;
                                            if (button4 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button4.setBackground(m());
                                            button5 = this.m;
                                            if (button5 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button5.setEnabled(false);
                                            button6 = this.m;
                                            if (button6 != null) {
                                                button6.setAlpha(0.42f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                        button7 = this.m;
                                        if (button7 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button7.setText("▶ Play");
                                        button8 = this.m;
                                        if (button8 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button8.setBackground(h());
                                        button9 = this.m;
                                        if (button9 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button9.setEnabled(true);
                                        button10 = this.m;
                                        if (button10 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button10.setAlpha(1.0f);
                                    }
                                }
                                a1.d(jSONObjectOptJSONObject4);
                                if (jSONObjectF != null) {
                                    iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                                } else {
                                    iOptInt9 = i2;
                                }
                                iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                                i6 = i5;
                                iOptInt4 = iOptInt6;
                                if (z4) {
                                    a1.d(jSONObjectOptJSONObject4);
                                    if (jSONObjectOptJSONObject4.has("total_bots")) {
                                        iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                        if (iOptInt7 < 1) {
                                            i21 = 1;
                                        } else {
                                            i21 = iOptInt7;
                                        }
                                        if (i22 > 0) {
                                            iOptInt8 = i21;
                                        } else {
                                            iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                        }
                                        int i2111 = i21;
                                        length = iOptInt8;
                                        i7 = i2111;
                                    } else {
                                        length = 4;
                                        if (jSONObjectF != null) {
                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                if (length < 1) {
                                                    length = 1;
                                                }
                                                if (i22 > 0) {
                                                    length2 = jSONArrayOptJSONArray.length();
                                                    int i2112 = length;
                                                    i8 = 0;
                                                    i9 = 0;
                                                    while (i8 < length2) {
                                                        int i2113 = length2;
                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                        JSONArray jSONArray8 = jSONArrayOptJSONArray;
                                                        if (jSONObjectOptJSONObject != null) {
                                                            strOptString = "";
                                                        } else {
                                                            strOptString = "";
                                                        }
                                                        switch (strOptString) {
                                                            case -1958892973:
                                                                if (strOptString.equals("ONLINE")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case -1608328905:
                                                                if (strOptString.equals("IN_TEAM")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 269844762:
                                                                if (strOptString.equals("SEARCHING")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 1674845707:
                                                                if (strOptString.equals("IN_MATCH")) {
                                                                    i10 = 1;
                                                                } else {
                                                                    i10 = 1;
                                                                    i9++;
                                                                }
                                                                break;
                                                            default:
                                                                i10 = 1;
                                                                break;
                                                        }
                                                        i8 += i10;
                                                        length2 = i2113;
                                                        jSONArrayOptJSONArray = jSONArray8;
                                                    }
                                                    length = i9;
                                                    i7 = i2112;
                                                }
                                            } else if (i22 > 0) {
                                                i7 = 4;
                                                length = 0;
                                            }
                                            i7 = length;
                                        } else if (i22 > 0) {
                                            i7 = length;
                                        } else {
                                            i7 = 4;
                                            length = 0;
                                        }
                                    }
                                } else {
                                    length = 4;
                                    if (jSONObjectF != null) {
                                        jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                        if (jSONArrayOptJSONArray != null) {
                                            length = jSONArrayOptJSONArray.length();
                                            if (length < 1) {
                                                length = 1;
                                            }
                                            if (i22 > 0) {
                                                length2 = jSONArrayOptJSONArray.length();
                                                int i2114 = length;
                                                i8 = 0;
                                                i9 = 0;
                                                while (i8 < length2) {
                                                    int i2115 = length2;
                                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                    JSONArray jSONArray9 = jSONArrayOptJSONArray;
                                                    if (jSONObjectOptJSONObject != null) {
                                                        strOptString = "";
                                                    } else {
                                                        strOptString = "";
                                                    }
                                                    switch (strOptString) {
                                                        case -1958892973:
                                                            if (strOptString.equals("ONLINE")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case -1608328905:
                                                            if (strOptString.equals("IN_TEAM")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case 269844762:
                                                            if (strOptString.equals("SEARCHING")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case 1674845707:
                                                            if (strOptString.equals("IN_MATCH")) {
                                                                i10 = 1;
                                                            } else {
                                                                i10 = 1;
                                                                i9++;
                                                            }
                                                            break;
                                                        default:
                                                            i10 = 1;
                                                            break;
                                                    }
                                                    i8 += i10;
                                                    length2 = i2115;
                                                    jSONArrayOptJSONArray = jSONArray9;
                                                }
                                                length = i9;
                                                i7 = i2114;
                                            }
                                        } else if (i22 > 0) {
                                            i7 = 4;
                                            length = 0;
                                        }
                                        i7 = length;
                                    } else if (i22 > 0) {
                                        i7 = length;
                                    } else {
                                        i7 = 4;
                                        length = 0;
                                    }
                                }
                                if (jSONObjectF != null) {
                                    if (iOptInt12 > 0) {
                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                    } else {
                                        strOptString2 = "";
                                    }
                                    a1.d(strOptString2);
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            strOptString2 = null;
                                        } else {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            strOptString2 = str;
                                        }
                                    }
                                } else {
                                    if (iOptInt12 > 0) {
                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                    } else {
                                        strOptString2 = "";
                                    }
                                    a1.d(strOptString2);
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            strOptString2 = null;
                                        } else {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            strOptString2 = str;
                                        }
                                    }
                                }
                                a1.d(strOptString2);
                                i11 = i7;
                                if (!e6.z(strOptString2)) {
                                    length3 = jSONArrayOptJSONArray3.length();
                                    i12 = length;
                                    i20 = 0;
                                    while (true) {
                                        if (i20 < length3) {
                                            int i2116 = length3;
                                            jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                            if (jSONObjectOptJSONObject2 == null) {
                                                jSONArray = jSONArrayOptJSONArray3;
                                            } else {
                                                jSONArray = jSONArrayOptJSONArray3;
                                                if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                    String strOptString15 = jSONObjectOptJSONObject2.optString("name", "");
                                                    a1.f("optString(...)", strOptString15);
                                                    string = e6.F(strOptString15).toString();
                                                    if (string.length() > 0) {
                                                    }
                                                }
                                            }
                                            i20++;
                                            length3 = i2116;
                                            jSONArrayOptJSONArray3 = jSONArray;
                                        } else {
                                            jSONArray = jSONArrayOptJSONArray3;
                                        }
                                        if (jSONObjectF != null) {
                                            String strOptString16 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                            a1.f("optString(...)", strOptString16);
                                            string2 = e6.F(strOptString16).toString();
                                            if (e6.z(string2)) {
                                                string2 = "Team " + iOptInt13;
                                            }
                                        } else if (i22 > 0) {
                                            string2 = "Team " + i22;
                                        } else {
                                            string2 = "No Team";
                                        }
                                        textView = this.g;
                                        if (textView != null) {
                                            a1.m("guildTxt");
                                            throw null;
                                        }
                                        textView.setText(string);
                                        textView2 = this.h;
                                        if (textView2 != null) {
                                            a1.m("teamTxt");
                                            throw null;
                                        }
                                        textView2.setText(string2);
                                        textView3 = this.h;
                                        if (textView3 != null) {
                                            a1.m("teamTxt");
                                            throw null;
                                        }
                                        if (iOptInt12 > 0) {
                                            i13 = this.t;
                                        } else if (z2) {
                                            i13 = this.v;
                                        } else {
                                            i13 = this.u;
                                        }
                                        textView3.setTextColor(i13);
                                        if (iOptInt12 > 0) {
                                            str2 = "RUN";
                                        } else if (z2) {
                                            str2 = "START";
                                        } else {
                                            str2 = "IDLE";
                                        }
                                        view = this.f;
                                        if (view != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        if (!a1.b(view.getTag(), str2)) {
                                            view2 = this.f;
                                            if (view2 != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            view2.setTag(str2);
                                            view3 = this.f;
                                            if (view3 != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            GradientDrawable gradientDrawable7 = new GradientDrawable();
                                            gradientDrawable7.setShape(1);
                                            if (str2.equals("RUN")) {
                                                i19 = this.t;
                                            } else if (str2.equals("START")) {
                                                i19 = this.v;
                                            } else {
                                                i19 = this.s;
                                            }
                                            gradientDrawable7.setColor(i19);
                                            view3.setBackground(gradientDrawable7);
                                        }
                                        if (i3 > 0) {
                                            textView11 = this.j;
                                            if (textView11 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView11.setTextColor(this.t);
                                            strValueOf = String.valueOf(i3);
                                        } else if (i22 > 0) {
                                            sharedPreferences = getSharedPreferences("preview", 0);
                                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                            if (i14 == i22) {
                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                            } else {
                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                            }
                                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                            if (iCurrentTimeMillis < 0) {
                                                iCurrentTimeMillis = 0;
                                            }
                                            i15 = 540 - iCurrentTimeMillis;
                                            if (i15 < 0) {
                                                i15 = 0;
                                            }
                                            textView5 = this.j;
                                            if (textView5 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            if (i15 > 0) {
                                                i16 = this.w;
                                            } else {
                                                i16 = this.v;
                                            }
                                            textView5.setTextColor(i16);
                                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                        } else {
                                            textView4 = this.j;
                                            if (textView4 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView4.setTextColor(this.s);
                                            strValueOf = "0 (Min 09:00)";
                                        }
                                        textView6 = this.i;
                                        if (textView6 != null) {
                                            a1.m("startedValTxt");
                                            throw null;
                                        }
                                        textView6.setText(String.valueOf(i4));
                                        textView7 = this.j;
                                        if (textView7 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView7.setText(strValueOf);
                                        textView8 = this.k;
                                        if (textView8 != null) {
                                            a1.m("groupsValTxt");
                                            throw null;
                                        }
                                        textView8.setText(String.valueOf(i6));
                                        textView9 = this.l;
                                        if (textView9 != null) {
                                            a1.m("onlineValTxt");
                                            throw null;
                                        }
                                        StringBuilder sb7 = new StringBuilder();
                                        i17 = i12;
                                        sb7.append(i17);
                                        sb7.append("/");
                                        sb7.append(i11);
                                        textView9.setText(sb7.toString());
                                        textView10 = this.l;
                                        if (textView10 != null) {
                                            a1.m("onlineValTxt");
                                            throw null;
                                        }
                                        if (i22 <= 0) {
                                            if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                        } else if (i17 > 0) {
                                            i18 = this.u;
                                        } else {
                                            i18 = this.s;
                                        }
                                        textView10.setTextColor(i18);
                                        if (jSONObjectF != null) {
                                            str3 = str;
                                        } else {
                                            str3 = str;
                                        }
                                        a1.d(str3);
                                        zG = g(jSONArray, str3);
                                        if (z) {
                                            str4 = "STOPPING";
                                        } else if (i22 > 0) {
                                            str4 = "STOP";
                                        } else if (zG) {
                                            str4 = "LOCKED";
                                        } else {
                                            str4 = "PLAY";
                                        }
                                        button = this.m;
                                        if (button != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        if (a1.b(button.getTag(), str4)) {
                                            button2 = this.m;
                                            if (button2 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button2.setTag(str4);
                                            iHashCode = str4.hashCode();
                                            if (iHashCode != -2044123382) {
                                                if (iHashCode != -1796691852) {
                                                    if (iHashCode == 2555906) {
                                                        button15 = this.m;
                                                        if (button15 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button15.setText("■ Stop");
                                                        button16 = this.m;
                                                        if (button16 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button16.setBackground(m());
                                                        button17 = this.m;
                                                        if (button17 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button17.setEnabled(true);
                                                        button18 = this.m;
                                                        if (button18 != null) {
                                                            button18.setAlpha(1.0f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("STOPPING")) {
                                                    button11 = this.m;
                                                    if (button11 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button11.setText("Stopping...");
                                                    button12 = this.m;
                                                    if (button12 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button12.setBackground(m());
                                                    button13 = this.m;
                                                    if (button13 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button13.setEnabled(false);
                                                    button14 = this.m;
                                                    if (button14 != null) {
                                                        button14.setAlpha(0.65f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                            } else if (str4.equals("LOCKED")) {
                                                button3 = this.m;
                                                if (button3 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button3.setText("Guild Locked");
                                                button4 = this.m;
                                                if (button4 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button4.setBackground(m());
                                                button5 = this.m;
                                                if (button5 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button5.setEnabled(false);
                                                button6 = this.m;
                                                if (button6 != null) {
                                                    button6.setAlpha(0.42f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                            button7 = this.m;
                                            if (button7 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button7.setText("▶ Play");
                                            button8 = this.m;
                                            if (button8 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button8.setBackground(h());
                                            button9 = this.m;
                                            if (button9 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button9.setEnabled(true);
                                            button10 = this.m;
                                            if (button10 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button10.setAlpha(1.0f);
                                        }
                                    }
                                }
                                jSONArray = jSONArrayOptJSONArray3;
                                i12 = length;
                                if (e6.z(strOptString2)) {
                                    strOptString2 = "No Guild";
                                }
                                string = strOptString2;
                                if (jSONObjectF != null) {
                                    String strOptString17 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                    a1.f("optString(...)", strOptString17);
                                    string2 = e6.F(strOptString17).toString();
                                    if (e6.z(string2)) {
                                        string2 = "Team " + iOptInt13;
                                    }
                                } else if (i22 > 0) {
                                    string2 = "Team " + i22;
                                } else {
                                    string2 = "No Team";
                                }
                                textView = this.g;
                                if (textView != null) {
                                    a1.m("guildTxt");
                                    throw null;
                                }
                                textView.setText(string);
                                textView2 = this.h;
                                if (textView2 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                textView2.setText(string2);
                                textView3 = this.h;
                                if (textView3 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                if (iOptInt12 > 0) {
                                    i13 = this.t;
                                } else if (z2) {
                                    i13 = this.v;
                                } else {
                                    i13 = this.u;
                                }
                                textView3.setTextColor(i13);
                                if (iOptInt12 > 0) {
                                    str2 = "RUN";
                                } else if (z2) {
                                    str2 = "START";
                                } else {
                                    str2 = "IDLE";
                                }
                                view = this.f;
                                if (view != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                if (!a1.b(view.getTag(), str2)) {
                                    view2 = this.f;
                                    if (view2 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    view2.setTag(str2);
                                    view3 = this.f;
                                    if (view3 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    GradientDrawable gradientDrawable8 = new GradientDrawable();
                                    gradientDrawable8.setShape(1);
                                    if (str2.equals("RUN")) {
                                        i19 = this.t;
                                    } else if (str2.equals("START")) {
                                        i19 = this.v;
                                    } else {
                                        i19 = this.s;
                                    }
                                    gradientDrawable8.setColor(i19);
                                    view3.setBackground(gradientDrawable8);
                                }
                                if (i3 > 0) {
                                    textView11 = this.j;
                                    if (textView11 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView11.setTextColor(this.t);
                                    strValueOf = String.valueOf(i3);
                                } else if (i22 > 0) {
                                    sharedPreferences = getSharedPreferences("preview", 0);
                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                    if (i14 == i22) {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    }
                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                    if (iCurrentTimeMillis < 0) {
                                        iCurrentTimeMillis = 0;
                                    }
                                    i15 = 540 - iCurrentTimeMillis;
                                    if (i15 < 0) {
                                        i15 = 0;
                                    }
                                    textView5 = this.j;
                                    if (textView5 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    if (i15 > 0) {
                                        i16 = this.w;
                                    } else {
                                        i16 = this.v;
                                    }
                                    textView5.setTextColor(i16);
                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                } else {
                                    textView4 = this.j;
                                    if (textView4 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView4.setTextColor(this.s);
                                    strValueOf = "0 (Min 09:00)";
                                }
                                textView6 = this.i;
                                if (textView6 != null) {
                                    a1.m("startedValTxt");
                                    throw null;
                                }
                                textView6.setText(String.valueOf(i4));
                                textView7 = this.j;
                                if (textView7 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView7.setText(strValueOf);
                                textView8 = this.k;
                                if (textView8 != null) {
                                    a1.m("groupsValTxt");
                                    throw null;
                                }
                                textView8.setText(String.valueOf(i6));
                                textView9 = this.l;
                                if (textView9 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                StringBuilder sb8 = new StringBuilder();
                                i17 = i12;
                                sb8.append(i17);
                                sb8.append("/");
                                sb8.append(i11);
                                textView9.setText(sb8.toString());
                                textView10 = this.l;
                                if (textView10 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                if (i22 <= 0) {
                                    if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                } else if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                                textView10.setTextColor(i18);
                                if (jSONObjectF != null) {
                                    str3 = str;
                                } else {
                                    str3 = str;
                                }
                                a1.d(str3);
                                zG = g(jSONArray, str3);
                                if (z) {
                                    str4 = "STOPPING";
                                } else if (i22 > 0) {
                                    str4 = "STOP";
                                } else if (zG) {
                                    str4 = "LOCKED";
                                } else {
                                    str4 = "PLAY";
                                }
                                button = this.m;
                                if (button != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                if (a1.b(button.getTag(), str4)) {
                                    button2 = this.m;
                                    if (button2 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button2.setTag(str4);
                                    iHashCode = str4.hashCode();
                                    if (iHashCode != -2044123382) {
                                        if (iHashCode != -1796691852) {
                                            if (iHashCode == 2555906) {
                                                button15 = this.m;
                                                if (button15 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button15.setText("■ Stop");
                                                button16 = this.m;
                                                if (button16 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button16.setBackground(m());
                                                button17 = this.m;
                                                if (button17 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button17.setEnabled(true);
                                                button18 = this.m;
                                                if (button18 != null) {
                                                    button18.setAlpha(1.0f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("STOPPING")) {
                                            button11 = this.m;
                                            if (button11 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button11.setText("Stopping...");
                                            button12 = this.m;
                                            if (button12 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button12.setBackground(m());
                                            button13 = this.m;
                                            if (button13 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button13.setEnabled(false);
                                            button14 = this.m;
                                            if (button14 != null) {
                                                button14.setAlpha(0.65f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("LOCKED")) {
                                        button3 = this.m;
                                        if (button3 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button3.setText("Guild Locked");
                                        button4 = this.m;
                                        if (button4 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button4.setBackground(m());
                                        button5 = this.m;
                                        if (button5 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button5.setEnabled(false);
                                        button6 = this.m;
                                        if (button6 != null) {
                                            button6.setAlpha(0.42f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                    button7 = this.m;
                                    if (button7 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button7.setText("▶ Play");
                                    button8 = this.m;
                                    if (button8 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button8.setBackground(h());
                                    button9 = this.m;
                                    if (button9 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button9.setEnabled(true);
                                    button10 = this.m;
                                    if (button10 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button10.setAlpha(1.0f);
                                }
                            }
                            iOptInt2 = jSONObjectOptJSONObject4.optInt("match_complete", 0);
                        }
                    }
                    i3 = iOptInt2;
                    if (z4) {
                        a1.d(jSONObjectOptJSONObject4);
                        i4 = i;
                        int iOptInt17 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
                        if (jSONObjectF != null) {
                            iOptInt10 = jSONObjectF.optInt("groups_created", i2);
                        } else {
                            iOptInt10 = i2;
                        }
                        iOptInt3 = Math.max(iOptInt17, iOptInt10);
                    } else {
                        i4 = i;
                        if (jSONObjectF != null) {
                            iOptInt3 = jSONObjectF.optInt("groups_created", i2);
                        } else {
                            if (jSONObjectOptJSONObject4 != null) {
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt3 = jSONObjectOptJSONObject3.optInt("groups_created", i2);
                                } else {
                                    i5 = i2;
                                }
                                if (z4) {
                                    if (jSONObjectF != null) {
                                        iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                                    } else {
                                        i6 = i5;
                                        if (jSONObjectOptJSONObject4 != null) {
                                            if (jSONObjectOptJSONObject3 != null) {
                                                iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                            } else {
                                                iOptInt5 = 0;
                                            }
                                            iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                            iOptInt4 = iOptInt6;
                                        } else if (jSONObjectOptJSONObject3 != null) {
                                            iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                        } else {
                                            iOptInt4 = 0;
                                        }
                                    }
                                    if (z4) {
                                        a1.d(jSONObjectOptJSONObject4);
                                        if (jSONObjectOptJSONObject4.has("total_bots")) {
                                            iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                            if (iOptInt7 < 1) {
                                                i21 = 1;
                                            } else {
                                                i21 = iOptInt7;
                                            }
                                            if (i22 > 0) {
                                                iOptInt8 = i21;
                                            } else {
                                                iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                            }
                                            int i2117 = i21;
                                            length = iOptInt8;
                                            i7 = i2117;
                                        } else {
                                            length = 4;
                                            if (jSONObjectF != null) {
                                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                if (jSONArrayOptJSONArray != null) {
                                                    length = jSONArrayOptJSONArray.length();
                                                    if (length < 1) {
                                                        length = 1;
                                                    }
                                                    if (i22 > 0) {
                                                        length2 = jSONArrayOptJSONArray.length();
                                                        int i2118 = length;
                                                        i8 = 0;
                                                        i9 = 0;
                                                        while (i8 < length2) {
                                                            int i2119 = length2;
                                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                            JSONArray jSONArray10 = jSONArrayOptJSONArray;
                                                            if (jSONObjectOptJSONObject != null) {
                                                                strOptString = "";
                                                            } else {
                                                                strOptString = "";
                                                            }
                                                            switch (strOptString) {
                                                                case -1958892973:
                                                                    if (strOptString.equals("ONLINE")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case -1608328905:
                                                                    if (strOptString.equals("IN_TEAM")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case 269844762:
                                                                    if (strOptString.equals("SEARCHING")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case 1674845707:
                                                                    if (strOptString.equals("IN_MATCH")) {
                                                                        i10 = 1;
                                                                    } else {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    }
                                                                    break;
                                                                default:
                                                                    i10 = 1;
                                                                    break;
                                                            }
                                                            i8 += i10;
                                                            length2 = i2119;
                                                            jSONArrayOptJSONArray = jSONArray10;
                                                        }
                                                        length = i9;
                                                        i7 = i2118;
                                                    }
                                                } else if (i22 > 0) {
                                                    i7 = 4;
                                                    length = 0;
                                                }
                                                i7 = length;
                                            } else if (i22 > 0) {
                                                i7 = length;
                                            } else {
                                                i7 = 4;
                                                length = 0;
                                            }
                                        }
                                    } else {
                                        length = 4;
                                        if (jSONObjectF != null) {
                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                if (length < 1) {
                                                    length = 1;
                                                }
                                                if (i22 > 0) {
                                                    length2 = jSONArrayOptJSONArray.length();
                                                    int i21110 = length;
                                                    i8 = 0;
                                                    i9 = 0;
                                                    while (i8 < length2) {
                                                        int i21111 = length2;
                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                        JSONArray jSONArray11 = jSONArrayOptJSONArray;
                                                        if (jSONObjectOptJSONObject != null) {
                                                            strOptString = "";
                                                        } else {
                                                            strOptString = "";
                                                        }
                                                        switch (strOptString) {
                                                            case -1958892973:
                                                                if (strOptString.equals("ONLINE")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case -1608328905:
                                                                if (strOptString.equals("IN_TEAM")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 269844762:
                                                                if (strOptString.equals("SEARCHING")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 1674845707:
                                                                if (strOptString.equals("IN_MATCH")) {
                                                                    i10 = 1;
                                                                } else {
                                                                    i10 = 1;
                                                                    i9++;
                                                                }
                                                                break;
                                                            default:
                                                                i10 = 1;
                                                                break;
                                                        }
                                                        i8 += i10;
                                                        length2 = i21111;
                                                        jSONArrayOptJSONArray = jSONArray11;
                                                    }
                                                    length = i9;
                                                    i7 = i21110;
                                                }
                                            } else if (i22 > 0) {
                                                i7 = 4;
                                                length = 0;
                                            }
                                            i7 = length;
                                        } else if (i22 > 0) {
                                            i7 = length;
                                        } else {
                                            i7 = 4;
                                            length = 0;
                                        }
                                    }
                                    if (jSONObjectF != null) {
                                        if (iOptInt12 > 0) {
                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                        } else {
                                            strOptString2 = "";
                                        }
                                        a1.d(strOptString2);
                                        if (e6.z(strOptString2)) {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            if (strOptString2 == null) {
                                                strOptString2 = str;
                                            }
                                        }
                                    } else {
                                        if (iOptInt12 > 0) {
                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                        } else {
                                            strOptString2 = "";
                                        }
                                        a1.d(strOptString2);
                                        if (e6.z(strOptString2)) {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            if (strOptString2 == null) {
                                                strOptString2 = str;
                                            }
                                        }
                                    }
                                    a1.d(strOptString2);
                                    i11 = i7;
                                    if (!e6.z(strOptString2)) {
                                        length3 = jSONArrayOptJSONArray3.length();
                                        i12 = length;
                                        i20 = 0;
                                        while (true) {
                                            if (i20 < length3) {
                                                int i21112 = length3;
                                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                                if (jSONObjectOptJSONObject2 == null) {
                                                    jSONArray = jSONArrayOptJSONArray3;
                                                } else {
                                                    jSONArray = jSONArrayOptJSONArray3;
                                                    if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                        String strOptString18 = jSONObjectOptJSONObject2.optString("name", "");
                                                        a1.f("optString(...)", strOptString18);
                                                        string = e6.F(strOptString18).toString();
                                                        if (string.length() > 0) {
                                                        }
                                                    }
                                                }
                                                i20++;
                                                length3 = i21112;
                                                jSONArrayOptJSONArray3 = jSONArray;
                                            } else {
                                                jSONArray = jSONArrayOptJSONArray3;
                                            }
                                            if (jSONObjectF != null) {
                                                String strOptString19 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                a1.f("optString(...)", strOptString19);
                                                string2 = e6.F(strOptString19).toString();
                                                if (e6.z(string2)) {
                                                    string2 = "Team " + iOptInt13;
                                                }
                                            } else if (i22 > 0) {
                                                string2 = "Team " + i22;
                                            } else {
                                                string2 = "No Team";
                                            }
                                            textView = this.g;
                                            if (textView != null) {
                                                a1.m("guildTxt");
                                                throw null;
                                            }
                                            textView.setText(string);
                                            textView2 = this.h;
                                            if (textView2 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            textView2.setText(string2);
                                            textView3 = this.h;
                                            if (textView3 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            if (iOptInt12 > 0) {
                                                i13 = this.t;
                                            } else if (z2) {
                                                i13 = this.v;
                                            } else {
                                                i13 = this.u;
                                            }
                                            textView3.setTextColor(i13);
                                            if (iOptInt12 > 0) {
                                                str2 = "RUN";
                                            } else if (z2) {
                                                str2 = "START";
                                            } else {
                                                str2 = "IDLE";
                                            }
                                            view = this.f;
                                            if (view != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            if (!a1.b(view.getTag(), str2)) {
                                                view2 = this.f;
                                                if (view2 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                view2.setTag(str2);
                                                view3 = this.f;
                                                if (view3 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                GradientDrawable gradientDrawable9 = new GradientDrawable();
                                                gradientDrawable9.setShape(1);
                                                if (str2.equals("RUN")) {
                                                    i19 = this.t;
                                                } else if (str2.equals("START")) {
                                                    i19 = this.v;
                                                } else {
                                                    i19 = this.s;
                                                }
                                                gradientDrawable9.setColor(i19);
                                                view3.setBackground(gradientDrawable9);
                                            }
                                            if (i3 > 0) {
                                                textView11 = this.j;
                                                if (textView11 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView11.setTextColor(this.t);
                                                strValueOf = String.valueOf(i3);
                                            } else if (i22 > 0) {
                                                sharedPreferences = getSharedPreferences("preview", 0);
                                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                if (i14 == i22) {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                } else {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                }
                                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                if (iCurrentTimeMillis < 0) {
                                                    iCurrentTimeMillis = 0;
                                                }
                                                i15 = 540 - iCurrentTimeMillis;
                                                if (i15 < 0) {
                                                    i15 = 0;
                                                }
                                                textView5 = this.j;
                                                if (textView5 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                if (i15 > 0) {
                                                    i16 = this.w;
                                                } else {
                                                    i16 = this.v;
                                                }
                                                textView5.setTextColor(i16);
                                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                            } else {
                                                textView4 = this.j;
                                                if (textView4 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView4.setTextColor(this.s);
                                                strValueOf = "0 (Min 09:00)";
                                            }
                                            textView6 = this.i;
                                            if (textView6 != null) {
                                                a1.m("startedValTxt");
                                                throw null;
                                            }
                                            textView6.setText(String.valueOf(i4));
                                            textView7 = this.j;
                                            if (textView7 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView7.setText(strValueOf);
                                            textView8 = this.k;
                                            if (textView8 != null) {
                                                a1.m("groupsValTxt");
                                                throw null;
                                            }
                                            textView8.setText(String.valueOf(i6));
                                            textView9 = this.l;
                                            if (textView9 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            StringBuilder sb9 = new StringBuilder();
                                            i17 = i12;
                                            sb9.append(i17);
                                            sb9.append("/");
                                            sb9.append(i11);
                                            textView9.setText(sb9.toString());
                                            textView10 = this.l;
                                            if (textView10 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            if (i22 <= 0) {
                                                if (i17 > 0) {
                                                    i18 = this.u;
                                                } else {
                                                    i18 = this.s;
                                                }
                                            } else if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                            textView10.setTextColor(i18);
                                            if (jSONObjectF != null) {
                                                str3 = str;
                                            } else {
                                                str3 = str;
                                            }
                                            a1.d(str3);
                                            zG = g(jSONArray, str3);
                                            if (z) {
                                                str4 = "STOPPING";
                                            } else if (i22 > 0) {
                                                str4 = "STOP";
                                            } else if (zG) {
                                                str4 = "LOCKED";
                                            } else {
                                                str4 = "PLAY";
                                            }
                                            button = this.m;
                                            if (button != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            if (a1.b(button.getTag(), str4)) {
                                                button2 = this.m;
                                                if (button2 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button2.setTag(str4);
                                                iHashCode = str4.hashCode();
                                                if (iHashCode != -2044123382) {
                                                    if (iHashCode != -1796691852) {
                                                        if (iHashCode == 2555906) {
                                                            button15 = this.m;
                                                            if (button15 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button15.setText("■ Stop");
                                                            button16 = this.m;
                                                            if (button16 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button16.setBackground(m());
                                                            button17 = this.m;
                                                            if (button17 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button17.setEnabled(true);
                                                            button18 = this.m;
                                                            if (button18 != null) {
                                                                button18.setAlpha(1.0f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                    } else if (str4.equals("STOPPING")) {
                                                        button11 = this.m;
                                                        if (button11 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button11.setText("Stopping...");
                                                        button12 = this.m;
                                                        if (button12 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button12.setBackground(m());
                                                        button13 = this.m;
                                                        if (button13 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button13.setEnabled(false);
                                                        button14 = this.m;
                                                        if (button14 != null) {
                                                            button14.setAlpha(0.65f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("LOCKED")) {
                                                    button3 = this.m;
                                                    if (button3 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button3.setText("Guild Locked");
                                                    button4 = this.m;
                                                    if (button4 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button4.setBackground(m());
                                                    button5 = this.m;
                                                    if (button5 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button5.setEnabled(false);
                                                    button6 = this.m;
                                                    if (button6 != null) {
                                                        button6.setAlpha(0.42f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                                button7 = this.m;
                                                if (button7 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button7.setText("▶ Play");
                                                button8 = this.m;
                                                if (button8 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button8.setBackground(h());
                                                button9 = this.m;
                                                if (button9 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button9.setEnabled(true);
                                                button10 = this.m;
                                                if (button10 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button10.setAlpha(1.0f);
                                            }
                                        }
                                    }
                                    jSONArray = jSONArrayOptJSONArray3;
                                    i12 = length;
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = "No Guild";
                                    }
                                    string = strOptString2;
                                    if (jSONObjectF != null) {
                                        String strOptString110 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                        a1.f("optString(...)", strOptString110);
                                        string2 = e6.F(strOptString110).toString();
                                        if (e6.z(string2)) {
                                            string2 = "Team " + iOptInt13;
                                        }
                                    } else if (i22 > 0) {
                                        string2 = "Team " + i22;
                                    } else {
                                        string2 = "No Team";
                                    }
                                    textView = this.g;
                                    if (textView != null) {
                                        a1.m("guildTxt");
                                        throw null;
                                    }
                                    textView.setText(string);
                                    textView2 = this.h;
                                    if (textView2 != null) {
                                        a1.m("teamTxt");
                                        throw null;
                                    }
                                    textView2.setText(string2);
                                    textView3 = this.h;
                                    if (textView3 != null) {
                                        a1.m("teamTxt");
                                        throw null;
                                    }
                                    if (iOptInt12 > 0) {
                                        i13 = this.t;
                                    } else if (z2) {
                                        i13 = this.v;
                                    } else {
                                        i13 = this.u;
                                    }
                                    textView3.setTextColor(i13);
                                    if (iOptInt12 > 0) {
                                        str2 = "RUN";
                                    } else if (z2) {
                                        str2 = "START";
                                    } else {
                                        str2 = "IDLE";
                                    }
                                    view = this.f;
                                    if (view != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    if (!a1.b(view.getTag(), str2)) {
                                        view2 = this.f;
                                        if (view2 != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        view2.setTag(str2);
                                        view3 = this.f;
                                        if (view3 != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        GradientDrawable gradientDrawable10 = new GradientDrawable();
                                        gradientDrawable10.setShape(1);
                                        if (str2.equals("RUN")) {
                                            i19 = this.t;
                                        } else if (str2.equals("START")) {
                                            i19 = this.v;
                                        } else {
                                            i19 = this.s;
                                        }
                                        gradientDrawable10.setColor(i19);
                                        view3.setBackground(gradientDrawable10);
                                    }
                                    if (i3 > 0) {
                                        textView11 = this.j;
                                        if (textView11 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView11.setTextColor(this.t);
                                        strValueOf = String.valueOf(i3);
                                    } else if (i22 > 0) {
                                        sharedPreferences = getSharedPreferences("preview", 0);
                                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                        if (i14 == i22) {
                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                        } else {
                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                        }
                                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                        if (iCurrentTimeMillis < 0) {
                                            iCurrentTimeMillis = 0;
                                        }
                                        i15 = 540 - iCurrentTimeMillis;
                                        if (i15 < 0) {
                                            i15 = 0;
                                        }
                                        textView5 = this.j;
                                        if (textView5 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        if (i15 > 0) {
                                            i16 = this.w;
                                        } else {
                                            i16 = this.v;
                                        }
                                        textView5.setTextColor(i16);
                                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                    } else {
                                        textView4 = this.j;
                                        if (textView4 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView4.setTextColor(this.s);
                                        strValueOf = "0 (Min 09:00)";
                                    }
                                    textView6 = this.i;
                                    if (textView6 != null) {
                                        a1.m("startedValTxt");
                                        throw null;
                                    }
                                    textView6.setText(String.valueOf(i4));
                                    textView7 = this.j;
                                    if (textView7 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView7.setText(strValueOf);
                                    textView8 = this.k;
                                    if (textView8 != null) {
                                        a1.m("groupsValTxt");
                                        throw null;
                                    }
                                    textView8.setText(String.valueOf(i6));
                                    textView9 = this.l;
                                    if (textView9 != null) {
                                        a1.m("onlineValTxt");
                                        throw null;
                                    }
                                    StringBuilder sb10 = new StringBuilder();
                                    i17 = i12;
                                    sb10.append(i17);
                                    sb10.append("/");
                                    sb10.append(i11);
                                    textView9.setText(sb10.toString());
                                    textView10 = this.l;
                                    if (textView10 != null) {
                                        a1.m("onlineValTxt");
                                        throw null;
                                    }
                                    if (i22 <= 0) {
                                        if (i17 > 0) {
                                            i18 = this.u;
                                        } else {
                                            i18 = this.s;
                                        }
                                    } else if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                    textView10.setTextColor(i18);
                                    if (jSONObjectF != null) {
                                        str3 = str;
                                    } else {
                                        str3 = str;
                                    }
                                    a1.d(str3);
                                    zG = g(jSONArray, str3);
                                    if (z) {
                                        str4 = "STOPPING";
                                    } else if (i22 > 0) {
                                        str4 = "STOP";
                                    } else if (zG) {
                                        str4 = "LOCKED";
                                    } else {
                                        str4 = "PLAY";
                                    }
                                    button = this.m;
                                    if (button != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    if (a1.b(button.getTag(), str4)) {
                                        button2 = this.m;
                                        if (button2 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button2.setTag(str4);
                                        iHashCode = str4.hashCode();
                                        if (iHashCode != -2044123382) {
                                            if (iHashCode != -1796691852) {
                                                if (iHashCode == 2555906) {
                                                    button15 = this.m;
                                                    if (button15 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button15.setText("■ Stop");
                                                    button16 = this.m;
                                                    if (button16 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button16.setBackground(m());
                                                    button17 = this.m;
                                                    if (button17 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button17.setEnabled(true);
                                                    button18 = this.m;
                                                    if (button18 != null) {
                                                        button18.setAlpha(1.0f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                            } else if (str4.equals("STOPPING")) {
                                                button11 = this.m;
                                                if (button11 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button11.setText("Stopping...");
                                                button12 = this.m;
                                                if (button12 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button12.setBackground(m());
                                                button13 = this.m;
                                                if (button13 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button13.setEnabled(false);
                                                button14 = this.m;
                                                if (button14 != null) {
                                                    button14.setAlpha(0.65f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("LOCKED")) {
                                            button3 = this.m;
                                            if (button3 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button3.setText("Guild Locked");
                                            button4 = this.m;
                                            if (button4 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button4.setBackground(m());
                                            button5 = this.m;
                                            if (button5 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button5.setEnabled(false);
                                            button6 = this.m;
                                            if (button6 != null) {
                                                button6.setAlpha(0.42f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                        button7 = this.m;
                                        if (button7 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button7.setText("▶ Play");
                                        button8 = this.m;
                                        if (button8 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button8.setBackground(h());
                                        button9 = this.m;
                                        if (button9 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button9.setEnabled(true);
                                        button10 = this.m;
                                        if (button10 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button10.setAlpha(1.0f);
                                    }
                                }
                                a1.d(jSONObjectOptJSONObject4);
                                if (jSONObjectF != null) {
                                    iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                                } else {
                                    iOptInt9 = i2;
                                }
                                iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                                i6 = i5;
                                iOptInt4 = iOptInt6;
                                if (z4) {
                                    a1.d(jSONObjectOptJSONObject4);
                                    if (jSONObjectOptJSONObject4.has("total_bots")) {
                                        iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                        if (iOptInt7 < 1) {
                                            i21 = 1;
                                        } else {
                                            i21 = iOptInt7;
                                        }
                                        if (i22 > 0) {
                                            iOptInt8 = i21;
                                        } else {
                                            iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                        }
                                        int i21113 = i21;
                                        length = iOptInt8;
                                        i7 = i21113;
                                    } else {
                                        length = 4;
                                        if (jSONObjectF != null) {
                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                if (length < 1) {
                                                    length = 1;
                                                }
                                                if (i22 > 0) {
                                                    length2 = jSONArrayOptJSONArray.length();
                                                    int i21114 = length;
                                                    i8 = 0;
                                                    i9 = 0;
                                                    while (i8 < length2) {
                                                        int i21115 = length2;
                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                        JSONArray jSONArray12 = jSONArrayOptJSONArray;
                                                        if (jSONObjectOptJSONObject != null) {
                                                            strOptString = "";
                                                        } else {
                                                            strOptString = "";
                                                        }
                                                        switch (strOptString) {
                                                            case -1958892973:
                                                                if (strOptString.equals("ONLINE")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case -1608328905:
                                                                if (strOptString.equals("IN_TEAM")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 269844762:
                                                                if (strOptString.equals("SEARCHING")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 1674845707:
                                                                if (strOptString.equals("IN_MATCH")) {
                                                                    i10 = 1;
                                                                } else {
                                                                    i10 = 1;
                                                                    i9++;
                                                                }
                                                                break;
                                                            default:
                                                                i10 = 1;
                                                                break;
                                                        }
                                                        i8 += i10;
                                                        length2 = i21115;
                                                        jSONArrayOptJSONArray = jSONArray12;
                                                    }
                                                    length = i9;
                                                    i7 = i21114;
                                                }
                                            } else if (i22 > 0) {
                                                i7 = 4;
                                                length = 0;
                                            }
                                            i7 = length;
                                        } else if (i22 > 0) {
                                            i7 = length;
                                        } else {
                                            i7 = 4;
                                            length = 0;
                                        }
                                    }
                                } else {
                                    length = 4;
                                    if (jSONObjectF != null) {
                                        jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                        if (jSONArrayOptJSONArray != null) {
                                            length = jSONArrayOptJSONArray.length();
                                            if (length < 1) {
                                                length = 1;
                                            }
                                            if (i22 > 0) {
                                                length2 = jSONArrayOptJSONArray.length();
                                                int i21116 = length;
                                                i8 = 0;
                                                i9 = 0;
                                                while (i8 < length2) {
                                                    int i21117 = length2;
                                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                    JSONArray jSONArray13 = jSONArrayOptJSONArray;
                                                    if (jSONObjectOptJSONObject != null) {
                                                        strOptString = "";
                                                    } else {
                                                        strOptString = "";
                                                    }
                                                    switch (strOptString) {
                                                        case -1958892973:
                                                            if (strOptString.equals("ONLINE")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case -1608328905:
                                                            if (strOptString.equals("IN_TEAM")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case 269844762:
                                                            if (strOptString.equals("SEARCHING")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case 1674845707:
                                                            if (strOptString.equals("IN_MATCH")) {
                                                                i10 = 1;
                                                            } else {
                                                                i10 = 1;
                                                                i9++;
                                                            }
                                                            break;
                                                        default:
                                                            i10 = 1;
                                                            break;
                                                    }
                                                    i8 += i10;
                                                    length2 = i21117;
                                                    jSONArrayOptJSONArray = jSONArray13;
                                                }
                                                length = i9;
                                                i7 = i21116;
                                            }
                                        } else if (i22 > 0) {
                                            i7 = 4;
                                            length = 0;
                                        }
                                        i7 = length;
                                    } else if (i22 > 0) {
                                        i7 = length;
                                    } else {
                                        i7 = 4;
                                        length = 0;
                                    }
                                }
                                if (jSONObjectF != null) {
                                    if (iOptInt12 > 0) {
                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                    } else {
                                        strOptString2 = "";
                                    }
                                    a1.d(strOptString2);
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            strOptString2 = null;
                                        } else {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            strOptString2 = str;
                                        }
                                    }
                                } else {
                                    if (iOptInt12 > 0) {
                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                    } else {
                                        strOptString2 = "";
                                    }
                                    a1.d(strOptString2);
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            strOptString2 = null;
                                        } else {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            strOptString2 = str;
                                        }
                                    }
                                }
                                a1.d(strOptString2);
                                i11 = i7;
                                if (!e6.z(strOptString2)) {
                                    length3 = jSONArrayOptJSONArray3.length();
                                    i12 = length;
                                    i20 = 0;
                                    while (true) {
                                        if (i20 < length3) {
                                            int i21118 = length3;
                                            jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                            if (jSONObjectOptJSONObject2 == null) {
                                                jSONArray = jSONArrayOptJSONArray3;
                                            } else {
                                                jSONArray = jSONArrayOptJSONArray3;
                                                if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                    String strOptString111 = jSONObjectOptJSONObject2.optString("name", "");
                                                    a1.f("optString(...)", strOptString111);
                                                    string = e6.F(strOptString111).toString();
                                                    if (string.length() > 0) {
                                                    }
                                                }
                                            }
                                            i20++;
                                            length3 = i21118;
                                            jSONArrayOptJSONArray3 = jSONArray;
                                        } else {
                                            jSONArray = jSONArrayOptJSONArray3;
                                        }
                                        if (jSONObjectF != null) {
                                            String strOptString112 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                            a1.f("optString(...)", strOptString112);
                                            string2 = e6.F(strOptString112).toString();
                                            if (e6.z(string2)) {
                                                string2 = "Team " + iOptInt13;
                                            }
                                        } else if (i22 > 0) {
                                            string2 = "Team " + i22;
                                        } else {
                                            string2 = "No Team";
                                        }
                                        textView = this.g;
                                        if (textView != null) {
                                            a1.m("guildTxt");
                                            throw null;
                                        }
                                        textView.setText(string);
                                        textView2 = this.h;
                                        if (textView2 != null) {
                                            a1.m("teamTxt");
                                            throw null;
                                        }
                                        textView2.setText(string2);
                                        textView3 = this.h;
                                        if (textView3 != null) {
                                            a1.m("teamTxt");
                                            throw null;
                                        }
                                        if (iOptInt12 > 0) {
                                            i13 = this.t;
                                        } else if (z2) {
                                            i13 = this.v;
                                        } else {
                                            i13 = this.u;
                                        }
                                        textView3.setTextColor(i13);
                                        if (iOptInt12 > 0) {
                                            str2 = "RUN";
                                        } else if (z2) {
                                            str2 = "START";
                                        } else {
                                            str2 = "IDLE";
                                        }
                                        view = this.f;
                                        if (view != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        if (!a1.b(view.getTag(), str2)) {
                                            view2 = this.f;
                                            if (view2 != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            view2.setTag(str2);
                                            view3 = this.f;
                                            if (view3 != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            GradientDrawable gradientDrawable11 = new GradientDrawable();
                                            gradientDrawable11.setShape(1);
                                            if (str2.equals("RUN")) {
                                                i19 = this.t;
                                            } else if (str2.equals("START")) {
                                                i19 = this.v;
                                            } else {
                                                i19 = this.s;
                                            }
                                            gradientDrawable11.setColor(i19);
                                            view3.setBackground(gradientDrawable11);
                                        }
                                        if (i3 > 0) {
                                            textView11 = this.j;
                                            if (textView11 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView11.setTextColor(this.t);
                                            strValueOf = String.valueOf(i3);
                                        } else if (i22 > 0) {
                                            sharedPreferences = getSharedPreferences("preview", 0);
                                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                            if (i14 == i22) {
                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                            } else {
                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                            }
                                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                            if (iCurrentTimeMillis < 0) {
                                                iCurrentTimeMillis = 0;
                                            }
                                            i15 = 540 - iCurrentTimeMillis;
                                            if (i15 < 0) {
                                                i15 = 0;
                                            }
                                            textView5 = this.j;
                                            if (textView5 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            if (i15 > 0) {
                                                i16 = this.w;
                                            } else {
                                                i16 = this.v;
                                            }
                                            textView5.setTextColor(i16);
                                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                        } else {
                                            textView4 = this.j;
                                            if (textView4 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView4.setTextColor(this.s);
                                            strValueOf = "0 (Min 09:00)";
                                        }
                                        textView6 = this.i;
                                        if (textView6 != null) {
                                            a1.m("startedValTxt");
                                            throw null;
                                        }
                                        textView6.setText(String.valueOf(i4));
                                        textView7 = this.j;
                                        if (textView7 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView7.setText(strValueOf);
                                        textView8 = this.k;
                                        if (textView8 != null) {
                                            a1.m("groupsValTxt");
                                            throw null;
                                        }
                                        textView8.setText(String.valueOf(i6));
                                        textView9 = this.l;
                                        if (textView9 != null) {
                                            a1.m("onlineValTxt");
                                            throw null;
                                        }
                                        StringBuilder sb11 = new StringBuilder();
                                        i17 = i12;
                                        sb11.append(i17);
                                        sb11.append("/");
                                        sb11.append(i11);
                                        textView9.setText(sb11.toString());
                                        textView10 = this.l;
                                        if (textView10 != null) {
                                            a1.m("onlineValTxt");
                                            throw null;
                                        }
                                        if (i22 <= 0) {
                                            if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                        } else if (i17 > 0) {
                                            i18 = this.u;
                                        } else {
                                            i18 = this.s;
                                        }
                                        textView10.setTextColor(i18);
                                        if (jSONObjectF != null) {
                                            str3 = str;
                                        } else {
                                            str3 = str;
                                        }
                                        a1.d(str3);
                                        zG = g(jSONArray, str3);
                                        if (z) {
                                            str4 = "STOPPING";
                                        } else if (i22 > 0) {
                                            str4 = "STOP";
                                        } else if (zG) {
                                            str4 = "LOCKED";
                                        } else {
                                            str4 = "PLAY";
                                        }
                                        button = this.m;
                                        if (button != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        if (a1.b(button.getTag(), str4)) {
                                            button2 = this.m;
                                            if (button2 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button2.setTag(str4);
                                            iHashCode = str4.hashCode();
                                            if (iHashCode != -2044123382) {
                                                if (iHashCode != -1796691852) {
                                                    if (iHashCode == 2555906) {
                                                        button15 = this.m;
                                                        if (button15 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button15.setText("■ Stop");
                                                        button16 = this.m;
                                                        if (button16 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button16.setBackground(m());
                                                        button17 = this.m;
                                                        if (button17 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button17.setEnabled(true);
                                                        button18 = this.m;
                                                        if (button18 != null) {
                                                            button18.setAlpha(1.0f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("STOPPING")) {
                                                    button11 = this.m;
                                                    if (button11 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button11.setText("Stopping...");
                                                    button12 = this.m;
                                                    if (button12 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button12.setBackground(m());
                                                    button13 = this.m;
                                                    if (button13 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button13.setEnabled(false);
                                                    button14 = this.m;
                                                    if (button14 != null) {
                                                        button14.setAlpha(0.65f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                            } else if (str4.equals("LOCKED")) {
                                                button3 = this.m;
                                                if (button3 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button3.setText("Guild Locked");
                                                button4 = this.m;
                                                if (button4 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button4.setBackground(m());
                                                button5 = this.m;
                                                if (button5 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button5.setEnabled(false);
                                                button6 = this.m;
                                                if (button6 != null) {
                                                    button6.setAlpha(0.42f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                            button7 = this.m;
                                            if (button7 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button7.setText("▶ Play");
                                            button8 = this.m;
                                            if (button8 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button8.setBackground(h());
                                            button9 = this.m;
                                            if (button9 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button9.setEnabled(true);
                                            button10 = this.m;
                                            if (button10 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button10.setAlpha(1.0f);
                                        }
                                    }
                                }
                                jSONArray = jSONArrayOptJSONArray3;
                                i12 = length;
                                if (e6.z(strOptString2)) {
                                    strOptString2 = "No Guild";
                                }
                                string = strOptString2;
                                if (jSONObjectF != null) {
                                    String strOptString113 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                    a1.f("optString(...)", strOptString113);
                                    string2 = e6.F(strOptString113).toString();
                                    if (e6.z(string2)) {
                                        string2 = "Team " + iOptInt13;
                                    }
                                } else if (i22 > 0) {
                                    string2 = "Team " + i22;
                                } else {
                                    string2 = "No Team";
                                }
                                textView = this.g;
                                if (textView != null) {
                                    a1.m("guildTxt");
                                    throw null;
                                }
                                textView.setText(string);
                                textView2 = this.h;
                                if (textView2 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                textView2.setText(string2);
                                textView3 = this.h;
                                if (textView3 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                if (iOptInt12 > 0) {
                                    i13 = this.t;
                                } else if (z2) {
                                    i13 = this.v;
                                } else {
                                    i13 = this.u;
                                }
                                textView3.setTextColor(i13);
                                if (iOptInt12 > 0) {
                                    str2 = "RUN";
                                } else if (z2) {
                                    str2 = "START";
                                } else {
                                    str2 = "IDLE";
                                }
                                view = this.f;
                                if (view != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                if (!a1.b(view.getTag(), str2)) {
                                    view2 = this.f;
                                    if (view2 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    view2.setTag(str2);
                                    view3 = this.f;
                                    if (view3 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    GradientDrawable gradientDrawable12 = new GradientDrawable();
                                    gradientDrawable12.setShape(1);
                                    if (str2.equals("RUN")) {
                                        i19 = this.t;
                                    } else if (str2.equals("START")) {
                                        i19 = this.v;
                                    } else {
                                        i19 = this.s;
                                    }
                                    gradientDrawable12.setColor(i19);
                                    view3.setBackground(gradientDrawable12);
                                }
                                if (i3 > 0) {
                                    textView11 = this.j;
                                    if (textView11 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView11.setTextColor(this.t);
                                    strValueOf = String.valueOf(i3);
                                } else if (i22 > 0) {
                                    sharedPreferences = getSharedPreferences("preview", 0);
                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                    if (i14 == i22) {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    }
                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                    if (iCurrentTimeMillis < 0) {
                                        iCurrentTimeMillis = 0;
                                    }
                                    i15 = 540 - iCurrentTimeMillis;
                                    if (i15 < 0) {
                                        i15 = 0;
                                    }
                                    textView5 = this.j;
                                    if (textView5 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    if (i15 > 0) {
                                        i16 = this.w;
                                    } else {
                                        i16 = this.v;
                                    }
                                    textView5.setTextColor(i16);
                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                } else {
                                    textView4 = this.j;
                                    if (textView4 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView4.setTextColor(this.s);
                                    strValueOf = "0 (Min 09:00)";
                                }
                                textView6 = this.i;
                                if (textView6 != null) {
                                    a1.m("startedValTxt");
                                    throw null;
                                }
                                textView6.setText(String.valueOf(i4));
                                textView7 = this.j;
                                if (textView7 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView7.setText(strValueOf);
                                textView8 = this.k;
                                if (textView8 != null) {
                                    a1.m("groupsValTxt");
                                    throw null;
                                }
                                textView8.setText(String.valueOf(i6));
                                textView9 = this.l;
                                if (textView9 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                StringBuilder sb12 = new StringBuilder();
                                i17 = i12;
                                sb12.append(i17);
                                sb12.append("/");
                                sb12.append(i11);
                                textView9.setText(sb12.toString());
                                textView10 = this.l;
                                if (textView10 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                if (i22 <= 0) {
                                    if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                } else if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                                textView10.setTextColor(i18);
                                if (jSONObjectF != null) {
                                    str3 = str;
                                } else {
                                    str3 = str;
                                }
                                a1.d(str3);
                                zG = g(jSONArray, str3);
                                if (z) {
                                    str4 = "STOPPING";
                                } else if (i22 > 0) {
                                    str4 = "STOP";
                                } else if (zG) {
                                    str4 = "LOCKED";
                                } else {
                                    str4 = "PLAY";
                                }
                                button = this.m;
                                if (button != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                if (a1.b(button.getTag(), str4)) {
                                    button2 = this.m;
                                    if (button2 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button2.setTag(str4);
                                    iHashCode = str4.hashCode();
                                    if (iHashCode != -2044123382) {
                                        if (iHashCode != -1796691852) {
                                            if (iHashCode == 2555906) {
                                                button15 = this.m;
                                                if (button15 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button15.setText("■ Stop");
                                                button16 = this.m;
                                                if (button16 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button16.setBackground(m());
                                                button17 = this.m;
                                                if (button17 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button17.setEnabled(true);
                                                button18 = this.m;
                                                if (button18 != null) {
                                                    button18.setAlpha(1.0f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("STOPPING")) {
                                            button11 = this.m;
                                            if (button11 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button11.setText("Stopping...");
                                            button12 = this.m;
                                            if (button12 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button12.setBackground(m());
                                            button13 = this.m;
                                            if (button13 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button13.setEnabled(false);
                                            button14 = this.m;
                                            if (button14 != null) {
                                                button14.setAlpha(0.65f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("LOCKED")) {
                                        button3 = this.m;
                                        if (button3 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button3.setText("Guild Locked");
                                        button4 = this.m;
                                        if (button4 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button4.setBackground(m());
                                        button5 = this.m;
                                        if (button5 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button5.setEnabled(false);
                                        button6 = this.m;
                                        if (button6 != null) {
                                            button6.setAlpha(0.42f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                    button7 = this.m;
                                    if (button7 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button7.setText("▶ Play");
                                    button8 = this.m;
                                    if (button8 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button8.setBackground(h());
                                    button9 = this.m;
                                    if (button9 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button9.setEnabled(true);
                                    button10 = this.m;
                                    if (button10 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button10.setAlpha(1.0f);
                                }
                            }
                            iOptInt3 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
                        }
                    }
                    i5 = iOptInt3;
                    if (z4) {
                        if (jSONObjectF != null) {
                            iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                        } else {
                            i6 = i5;
                            if (jSONObjectOptJSONObject4 != null) {
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                } else {
                                    iOptInt5 = 0;
                                }
                                iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                iOptInt4 = iOptInt6;
                            } else if (jSONObjectOptJSONObject3 != null) {
                                iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                            } else {
                                iOptInt4 = 0;
                            }
                        }
                        if (z4) {
                            a1.d(jSONObjectOptJSONObject4);
                            if (jSONObjectOptJSONObject4.has("total_bots")) {
                                iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                if (iOptInt7 < 1) {
                                    i21 = 1;
                                } else {
                                    i21 = iOptInt7;
                                }
                                if (i22 > 0) {
                                    iOptInt8 = i21;
                                } else {
                                    iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                }
                                int i21119 = i21;
                                length = iOptInt8;
                                i7 = i21119;
                            } else {
                                length = 4;
                                if (jSONObjectF != null) {
                                    jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                    if (jSONArrayOptJSONArray != null) {
                                        length = jSONArrayOptJSONArray.length();
                                        if (length < 1) {
                                            length = 1;
                                        }
                                        if (i22 > 0) {
                                            length2 = jSONArrayOptJSONArray.length();
                                            int i211110 = length;
                                            i8 = 0;
                                            i9 = 0;
                                            while (i8 < length2) {
                                                int i211111 = length2;
                                                jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                JSONArray jSONArray14 = jSONArrayOptJSONArray;
                                                if (jSONObjectOptJSONObject != null) {
                                                    strOptString = "";
                                                } else {
                                                    strOptString = "";
                                                }
                                                switch (strOptString) {
                                                    case -1958892973:
                                                        if (strOptString.equals("ONLINE")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case -1608328905:
                                                        if (strOptString.equals("IN_TEAM")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case 269844762:
                                                        if (strOptString.equals("SEARCHING")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case 1674845707:
                                                        if (strOptString.equals("IN_MATCH")) {
                                                            i10 = 1;
                                                        } else {
                                                            i10 = 1;
                                                            i9++;
                                                        }
                                                        break;
                                                    default:
                                                        i10 = 1;
                                                        break;
                                                }
                                                i8 += i10;
                                                length2 = i211111;
                                                jSONArrayOptJSONArray = jSONArray14;
                                            }
                                            length = i9;
                                            i7 = i211110;
                                        }
                                    } else if (i22 > 0) {
                                        i7 = 4;
                                        length = 0;
                                    }
                                    i7 = length;
                                } else if (i22 > 0) {
                                    i7 = length;
                                } else {
                                    i7 = 4;
                                    length = 0;
                                }
                            }
                        } else {
                            length = 4;
                            if (jSONObjectF != null) {
                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    if (length < 1) {
                                        length = 1;
                                    }
                                    if (i22 > 0) {
                                        length2 = jSONArrayOptJSONArray.length();
                                        int i211112 = length;
                                        i8 = 0;
                                        i9 = 0;
                                        while (i8 < length2) {
                                            int i211113 = length2;
                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                            JSONArray jSONArray15 = jSONArrayOptJSONArray;
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString = "";
                                            } else {
                                                strOptString = "";
                                            }
                                            switch (strOptString) {
                                                case -1958892973:
                                                    if (strOptString.equals("ONLINE")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case -1608328905:
                                                    if (strOptString.equals("IN_TEAM")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 269844762:
                                                    if (strOptString.equals("SEARCHING")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 1674845707:
                                                    if (strOptString.equals("IN_MATCH")) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 1;
                                                        i9++;
                                                    }
                                                    break;
                                                default:
                                                    i10 = 1;
                                                    break;
                                            }
                                            i8 += i10;
                                            length2 = i211113;
                                            jSONArrayOptJSONArray = jSONArray15;
                                        }
                                        length = i9;
                                        i7 = i211112;
                                    }
                                } else if (i22 > 0) {
                                    i7 = 4;
                                    length = 0;
                                }
                                i7 = length;
                            } else if (i22 > 0) {
                                i7 = length;
                            } else {
                                i7 = 4;
                                length = 0;
                            }
                        }
                        if (jSONObjectF != null) {
                            if (iOptInt12 > 0) {
                                strOptString2 = jSONObject.optString("running_guild_id", "");
                            } else {
                                strOptString2 = "";
                            }
                            a1.d(strOptString2);
                            if (e6.z(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                if (jSONObjectOptJSONObject4 != null) {
                                    strOptString2 = null;
                                } else {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = str;
                                }
                            }
                        } else {
                            if (iOptInt12 > 0) {
                                strOptString2 = jSONObject.optString("running_guild_id", "");
                            } else {
                                strOptString2 = "";
                            }
                            a1.d(strOptString2);
                            if (e6.z(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                if (jSONObjectOptJSONObject4 != null) {
                                    strOptString2 = null;
                                } else {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = str;
                                }
                            }
                        }
                        a1.d(strOptString2);
                        i11 = i7;
                        if (!e6.z(strOptString2)) {
                            length3 = jSONArrayOptJSONArray3.length();
                            i12 = length;
                            i20 = 0;
                            while (true) {
                                if (i20 < length3) {
                                    int i211114 = length3;
                                    jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                    if (jSONObjectOptJSONObject2 == null) {
                                        jSONArray = jSONArrayOptJSONArray3;
                                    } else {
                                        jSONArray = jSONArrayOptJSONArray3;
                                        if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                            String strOptString114 = jSONObjectOptJSONObject2.optString("name", "");
                                            a1.f("optString(...)", strOptString114);
                                            string = e6.F(strOptString114).toString();
                                            if (string.length() > 0) {
                                            }
                                        }
                                    }
                                    i20++;
                                    length3 = i211114;
                                    jSONArrayOptJSONArray3 = jSONArray;
                                } else {
                                    jSONArray = jSONArrayOptJSONArray3;
                                }
                                if (jSONObjectF != null) {
                                    String strOptString115 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                    a1.f("optString(...)", strOptString115);
                                    string2 = e6.F(strOptString115).toString();
                                    if (e6.z(string2)) {
                                        string2 = "Team " + iOptInt13;
                                    }
                                } else if (i22 > 0) {
                                    string2 = "Team " + i22;
                                } else {
                                    string2 = "No Team";
                                }
                                textView = this.g;
                                if (textView != null) {
                                    a1.m("guildTxt");
                                    throw null;
                                }
                                textView.setText(string);
                                textView2 = this.h;
                                if (textView2 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                textView2.setText(string2);
                                textView3 = this.h;
                                if (textView3 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                if (iOptInt12 > 0) {
                                    i13 = this.t;
                                } else if (z2) {
                                    i13 = this.v;
                                } else {
                                    i13 = this.u;
                                }
                                textView3.setTextColor(i13);
                                if (iOptInt12 > 0) {
                                    str2 = "RUN";
                                } else if (z2) {
                                    str2 = "START";
                                } else {
                                    str2 = "IDLE";
                                }
                                view = this.f;
                                if (view != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                if (!a1.b(view.getTag(), str2)) {
                                    view2 = this.f;
                                    if (view2 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    view2.setTag(str2);
                                    view3 = this.f;
                                    if (view3 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    GradientDrawable gradientDrawable13 = new GradientDrawable();
                                    gradientDrawable13.setShape(1);
                                    if (str2.equals("RUN")) {
                                        i19 = this.t;
                                    } else if (str2.equals("START")) {
                                        i19 = this.v;
                                    } else {
                                        i19 = this.s;
                                    }
                                    gradientDrawable13.setColor(i19);
                                    view3.setBackground(gradientDrawable13);
                                }
                                if (i3 > 0) {
                                    textView11 = this.j;
                                    if (textView11 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView11.setTextColor(this.t);
                                    strValueOf = String.valueOf(i3);
                                } else if (i22 > 0) {
                                    sharedPreferences = getSharedPreferences("preview", 0);
                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                    if (i14 == i22) {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    }
                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                    if (iCurrentTimeMillis < 0) {
                                        iCurrentTimeMillis = 0;
                                    }
                                    i15 = 540 - iCurrentTimeMillis;
                                    if (i15 < 0) {
                                        i15 = 0;
                                    }
                                    textView5 = this.j;
                                    if (textView5 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    if (i15 > 0) {
                                        i16 = this.w;
                                    } else {
                                        i16 = this.v;
                                    }
                                    textView5.setTextColor(i16);
                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                } else {
                                    textView4 = this.j;
                                    if (textView4 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView4.setTextColor(this.s);
                                    strValueOf = "0 (Min 09:00)";
                                }
                                textView6 = this.i;
                                if (textView6 != null) {
                                    a1.m("startedValTxt");
                                    throw null;
                                }
                                textView6.setText(String.valueOf(i4));
                                textView7 = this.j;
                                if (textView7 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView7.setText(strValueOf);
                                textView8 = this.k;
                                if (textView8 != null) {
                                    a1.m("groupsValTxt");
                                    throw null;
                                }
                                textView8.setText(String.valueOf(i6));
                                textView9 = this.l;
                                if (textView9 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                StringBuilder sb13 = new StringBuilder();
                                i17 = i12;
                                sb13.append(i17);
                                sb13.append("/");
                                sb13.append(i11);
                                textView9.setText(sb13.toString());
                                textView10 = this.l;
                                if (textView10 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                if (i22 <= 0) {
                                    if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                } else if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                                textView10.setTextColor(i18);
                                if (jSONObjectF != null) {
                                    str3 = str;
                                } else {
                                    str3 = str;
                                }
                                a1.d(str3);
                                zG = g(jSONArray, str3);
                                if (z) {
                                    str4 = "STOPPING";
                                } else if (i22 > 0) {
                                    str4 = "STOP";
                                } else if (zG) {
                                    str4 = "LOCKED";
                                } else {
                                    str4 = "PLAY";
                                }
                                button = this.m;
                                if (button != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                if (a1.b(button.getTag(), str4)) {
                                    button2 = this.m;
                                    if (button2 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button2.setTag(str4);
                                    iHashCode = str4.hashCode();
                                    if (iHashCode != -2044123382) {
                                        if (iHashCode != -1796691852) {
                                            if (iHashCode == 2555906) {
                                                button15 = this.m;
                                                if (button15 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button15.setText("■ Stop");
                                                button16 = this.m;
                                                if (button16 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button16.setBackground(m());
                                                button17 = this.m;
                                                if (button17 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button17.setEnabled(true);
                                                button18 = this.m;
                                                if (button18 != null) {
                                                    button18.setAlpha(1.0f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("STOPPING")) {
                                            button11 = this.m;
                                            if (button11 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button11.setText("Stopping...");
                                            button12 = this.m;
                                            if (button12 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button12.setBackground(m());
                                            button13 = this.m;
                                            if (button13 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button13.setEnabled(false);
                                            button14 = this.m;
                                            if (button14 != null) {
                                                button14.setAlpha(0.65f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("LOCKED")) {
                                        button3 = this.m;
                                        if (button3 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button3.setText("Guild Locked");
                                        button4 = this.m;
                                        if (button4 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button4.setBackground(m());
                                        button5 = this.m;
                                        if (button5 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button5.setEnabled(false);
                                        button6 = this.m;
                                        if (button6 != null) {
                                            button6.setAlpha(0.42f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                    button7 = this.m;
                                    if (button7 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button7.setText("▶ Play");
                                    button8 = this.m;
                                    if (button8 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button8.setBackground(h());
                                    button9 = this.m;
                                    if (button9 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button9.setEnabled(true);
                                    button10 = this.m;
                                    if (button10 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button10.setAlpha(1.0f);
                                }
                            }
                        }
                        jSONArray = jSONArrayOptJSONArray3;
                        i12 = length;
                        if (e6.z(strOptString2)) {
                            strOptString2 = "No Guild";
                        }
                        string = strOptString2;
                        if (jSONObjectF != null) {
                            String strOptString116 = jSONObjectF.optString("name", "Team " + iOptInt13);
                            a1.f("optString(...)", strOptString116);
                            string2 = e6.F(strOptString116).toString();
                            if (e6.z(string2)) {
                                string2 = "Team " + iOptInt13;
                            }
                        } else if (i22 > 0) {
                            string2 = "Team " + i22;
                        } else {
                            string2 = "No Team";
                        }
                        textView = this.g;
                        if (textView != null) {
                            a1.m("guildTxt");
                            throw null;
                        }
                        textView.setText(string);
                        textView2 = this.h;
                        if (textView2 != null) {
                            a1.m("teamTxt");
                            throw null;
                        }
                        textView2.setText(string2);
                        textView3 = this.h;
                        if (textView3 != null) {
                            a1.m("teamTxt");
                            throw null;
                        }
                        if (iOptInt12 > 0) {
                            i13 = this.t;
                        } else if (z2) {
                            i13 = this.v;
                        } else {
                            i13 = this.u;
                        }
                        textView3.setTextColor(i13);
                        if (iOptInt12 > 0) {
                            str2 = "RUN";
                        } else if (z2) {
                            str2 = "START";
                        } else {
                            str2 = "IDLE";
                        }
                        view = this.f;
                        if (view != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        if (!a1.b(view.getTag(), str2)) {
                            view2 = this.f;
                            if (view2 != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            view2.setTag(str2);
                            view3 = this.f;
                            if (view3 != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            GradientDrawable gradientDrawable14 = new GradientDrawable();
                            gradientDrawable14.setShape(1);
                            if (str2.equals("RUN")) {
                                i19 = this.t;
                            } else if (str2.equals("START")) {
                                i19 = this.v;
                            } else {
                                i19 = this.s;
                            }
                            gradientDrawable14.setColor(i19);
                            view3.setBackground(gradientDrawable14);
                        }
                        if (i3 > 0) {
                            textView11 = this.j;
                            if (textView11 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView11.setTextColor(this.t);
                            strValueOf = String.valueOf(i3);
                        } else if (i22 > 0) {
                            sharedPreferences = getSharedPreferences("preview", 0);
                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                            if (i14 == i22) {
                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                            } else {
                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                            }
                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                            if (iCurrentTimeMillis < 0) {
                                iCurrentTimeMillis = 0;
                            }
                            i15 = 540 - iCurrentTimeMillis;
                            if (i15 < 0) {
                                i15 = 0;
                            }
                            textView5 = this.j;
                            if (textView5 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            if (i15 > 0) {
                                i16 = this.w;
                            } else {
                                i16 = this.v;
                            }
                            textView5.setTextColor(i16);
                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                        } else {
                            textView4 = this.j;
                            if (textView4 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView4.setTextColor(this.s);
                            strValueOf = "0 (Min 09:00)";
                        }
                        textView6 = this.i;
                        if (textView6 != null) {
                            a1.m("startedValTxt");
                            throw null;
                        }
                        textView6.setText(String.valueOf(i4));
                        textView7 = this.j;
                        if (textView7 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView7.setText(strValueOf);
                        textView8 = this.k;
                        if (textView8 != null) {
                            a1.m("groupsValTxt");
                            throw null;
                        }
                        textView8.setText(String.valueOf(i6));
                        textView9 = this.l;
                        if (textView9 != null) {
                            a1.m("onlineValTxt");
                            throw null;
                        }
                        StringBuilder sb14 = new StringBuilder();
                        i17 = i12;
                        sb14.append(i17);
                        sb14.append("/");
                        sb14.append(i11);
                        textView9.setText(sb14.toString());
                        textView10 = this.l;
                        if (textView10 != null) {
                            a1.m("onlineValTxt");
                            throw null;
                        }
                        if (i22 <= 0) {
                            if (i17 > 0) {
                                i18 = this.u;
                            } else {
                                i18 = this.s;
                            }
                        } else if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                        textView10.setTextColor(i18);
                        if (jSONObjectF != null) {
                            str3 = str;
                        } else {
                            str3 = str;
                        }
                        a1.d(str3);
                        zG = g(jSONArray, str3);
                        if (z) {
                            str4 = "STOPPING";
                        } else if (i22 > 0) {
                            str4 = "STOP";
                        } else if (zG) {
                            str4 = "LOCKED";
                        } else {
                            str4 = "PLAY";
                        }
                        button = this.m;
                        if (button != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        if (a1.b(button.getTag(), str4)) {
                            button2 = this.m;
                            if (button2 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button2.setTag(str4);
                            iHashCode = str4.hashCode();
                            if (iHashCode != -2044123382) {
                                if (iHashCode != -1796691852) {
                                    if (iHashCode == 2555906) {
                                        button15 = this.m;
                                        if (button15 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button15.setText("■ Stop");
                                        button16 = this.m;
                                        if (button16 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button16.setBackground(m());
                                        button17 = this.m;
                                        if (button17 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button17.setEnabled(true);
                                        button18 = this.m;
                                        if (button18 != null) {
                                            button18.setAlpha(1.0f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                } else if (str4.equals("STOPPING")) {
                                    button11 = this.m;
                                    if (button11 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button11.setText("Stopping...");
                                    button12 = this.m;
                                    if (button12 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button12.setBackground(m());
                                    button13 = this.m;
                                    if (button13 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button13.setEnabled(false);
                                    button14 = this.m;
                                    if (button14 != null) {
                                        button14.setAlpha(0.65f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("LOCKED")) {
                                button3 = this.m;
                                if (button3 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button3.setText("Guild Locked");
                                button4 = this.m;
                                if (button4 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button4.setBackground(m());
                                button5 = this.m;
                                if (button5 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button5.setEnabled(false);
                                button6 = this.m;
                                if (button6 != null) {
                                    button6.setAlpha(0.42f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                            button7 = this.m;
                            if (button7 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button7.setText("▶ Play");
                            button8 = this.m;
                            if (button8 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button8.setBackground(h());
                            button9 = this.m;
                            if (button9 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button9.setEnabled(true);
                            button10 = this.m;
                            if (button10 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button10.setAlpha(1.0f);
                        }
                    }
                    a1.d(jSONObjectOptJSONObject4);
                    if (jSONObjectF != null) {
                        iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                    } else {
                        iOptInt9 = i2;
                    }
                    iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                    i6 = i5;
                    iOptInt4 = iOptInt6;
                    if (z4) {
                        a1.d(jSONObjectOptJSONObject4);
                        if (jSONObjectOptJSONObject4.has("total_bots")) {
                            iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                            if (iOptInt7 < 1) {
                                i21 = 1;
                            } else {
                                i21 = iOptInt7;
                            }
                            if (i22 > 0) {
                                iOptInt8 = i21;
                            } else {
                                iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                            }
                            int i211115 = i21;
                            length = iOptInt8;
                            i7 = i211115;
                        } else {
                            length = 4;
                            if (jSONObjectF != null) {
                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    if (length < 1) {
                                        length = 1;
                                    }
                                    if (i22 > 0) {
                                        length2 = jSONArrayOptJSONArray.length();
                                        int i211116 = length;
                                        i8 = 0;
                                        i9 = 0;
                                        while (i8 < length2) {
                                            int i211117 = length2;
                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                            JSONArray jSONArray16 = jSONArrayOptJSONArray;
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString = "";
                                            } else {
                                                strOptString = "";
                                            }
                                            switch (strOptString) {
                                                case -1958892973:
                                                    if (strOptString.equals("ONLINE")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case -1608328905:
                                                    if (strOptString.equals("IN_TEAM")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 269844762:
                                                    if (strOptString.equals("SEARCHING")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 1674845707:
                                                    if (strOptString.equals("IN_MATCH")) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 1;
                                                        i9++;
                                                    }
                                                    break;
                                                default:
                                                    i10 = 1;
                                                    break;
                                            }
                                            i8 += i10;
                                            length2 = i211117;
                                            jSONArrayOptJSONArray = jSONArray16;
                                        }
                                        length = i9;
                                        i7 = i211116;
                                    }
                                } else if (i22 > 0) {
                                    i7 = 4;
                                    length = 0;
                                }
                                i7 = length;
                            } else if (i22 > 0) {
                                i7 = length;
                            } else {
                                i7 = 4;
                                length = 0;
                            }
                        }
                    } else {
                        length = 4;
                        if (jSONObjectF != null) {
                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                            if (jSONArrayOptJSONArray != null) {
                                length = jSONArrayOptJSONArray.length();
                                if (length < 1) {
                                    length = 1;
                                }
                                if (i22 > 0) {
                                    length2 = jSONArrayOptJSONArray.length();
                                    int i211118 = length;
                                    i8 = 0;
                                    i9 = 0;
                                    while (i8 < length2) {
                                        int i211119 = length2;
                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                        JSONArray jSONArray17 = jSONArrayOptJSONArray;
                                        if (jSONObjectOptJSONObject != null) {
                                            strOptString = "";
                                        } else {
                                            strOptString = "";
                                        }
                                        switch (strOptString) {
                                            case -1958892973:
                                                if (strOptString.equals("ONLINE")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case -1608328905:
                                                if (strOptString.equals("IN_TEAM")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case 269844762:
                                                if (strOptString.equals("SEARCHING")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case 1674845707:
                                                if (strOptString.equals("IN_MATCH")) {
                                                    i10 = 1;
                                                } else {
                                                    i10 = 1;
                                                    i9++;
                                                }
                                                break;
                                            default:
                                                i10 = 1;
                                                break;
                                        }
                                        i8 += i10;
                                        length2 = i211119;
                                        jSONArrayOptJSONArray = jSONArray17;
                                    }
                                    length = i9;
                                    i7 = i211118;
                                }
                            } else if (i22 > 0) {
                                i7 = 4;
                                length = 0;
                            }
                            i7 = length;
                        } else if (i22 > 0) {
                            i7 = length;
                        } else {
                            i7 = 4;
                            length = 0;
                        }
                    }
                    if (jSONObjectF != null) {
                        if (iOptInt12 > 0) {
                            strOptString2 = jSONObject.optString("running_guild_id", "");
                        } else {
                            strOptString2 = "";
                        }
                        a1.d(strOptString2);
                        if (e6.z(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            if (jSONObjectOptJSONObject4 != null) {
                                strOptString2 = null;
                            } else {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = str;
                            }
                        }
                    } else {
                        if (iOptInt12 > 0) {
                            strOptString2 = jSONObject.optString("running_guild_id", "");
                        } else {
                            strOptString2 = "";
                        }
                        a1.d(strOptString2);
                        if (e6.z(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            if (jSONObjectOptJSONObject4 != null) {
                                strOptString2 = null;
                            } else {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = str;
                            }
                        }
                    }
                    a1.d(strOptString2);
                    i11 = i7;
                    if (!e6.z(strOptString2)) {
                        length3 = jSONArrayOptJSONArray3.length();
                        i12 = length;
                        i20 = 0;
                        while (true) {
                            if (i20 < length3) {
                                int i2111110 = length3;
                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                if (jSONObjectOptJSONObject2 == null) {
                                    jSONArray = jSONArrayOptJSONArray3;
                                } else {
                                    jSONArray = jSONArrayOptJSONArray3;
                                    if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                        String strOptString117 = jSONObjectOptJSONObject2.optString("name", "");
                                        a1.f("optString(...)", strOptString117);
                                        string = e6.F(strOptString117).toString();
                                        if (string.length() > 0) {
                                        }
                                    }
                                }
                                i20++;
                                length3 = i2111110;
                                jSONArrayOptJSONArray3 = jSONArray;
                            } else {
                                jSONArray = jSONArrayOptJSONArray3;
                            }
                            if (jSONObjectF != null) {
                                String strOptString118 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                a1.f("optString(...)", strOptString118);
                                string2 = e6.F(strOptString118).toString();
                                if (e6.z(string2)) {
                                    string2 = "Team " + iOptInt13;
                                }
                            } else if (i22 > 0) {
                                string2 = "Team " + i22;
                            } else {
                                string2 = "No Team";
                            }
                            textView = this.g;
                            if (textView != null) {
                                a1.m("guildTxt");
                                throw null;
                            }
                            textView.setText(string);
                            textView2 = this.h;
                            if (textView2 != null) {
                                a1.m("teamTxt");
                                throw null;
                            }
                            textView2.setText(string2);
                            textView3 = this.h;
                            if (textView3 != null) {
                                a1.m("teamTxt");
                                throw null;
                            }
                            if (iOptInt12 > 0) {
                                i13 = this.t;
                            } else if (z2) {
                                i13 = this.v;
                            } else {
                                i13 = this.u;
                            }
                            textView3.setTextColor(i13);
                            if (iOptInt12 > 0) {
                                str2 = "RUN";
                            } else if (z2) {
                                str2 = "START";
                            } else {
                                str2 = "IDLE";
                            }
                            view = this.f;
                            if (view != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            if (!a1.b(view.getTag(), str2)) {
                                view2 = this.f;
                                if (view2 != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                view2.setTag(str2);
                                view3 = this.f;
                                if (view3 != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                GradientDrawable gradientDrawable15 = new GradientDrawable();
                                gradientDrawable15.setShape(1);
                                if (str2.equals("RUN")) {
                                    i19 = this.t;
                                } else if (str2.equals("START")) {
                                    i19 = this.v;
                                } else {
                                    i19 = this.s;
                                }
                                gradientDrawable15.setColor(i19);
                                view3.setBackground(gradientDrawable15);
                            }
                            if (i3 > 0) {
                                textView11 = this.j;
                                if (textView11 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView11.setTextColor(this.t);
                                strValueOf = String.valueOf(i3);
                            } else if (i22 > 0) {
                                sharedPreferences = getSharedPreferences("preview", 0);
                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                if (i14 == i22) {
                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                } else {
                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                }
                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                if (iCurrentTimeMillis < 0) {
                                    iCurrentTimeMillis = 0;
                                }
                                i15 = 540 - iCurrentTimeMillis;
                                if (i15 < 0) {
                                    i15 = 0;
                                }
                                textView5 = this.j;
                                if (textView5 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                if (i15 > 0) {
                                    i16 = this.w;
                                } else {
                                    i16 = this.v;
                                }
                                textView5.setTextColor(i16);
                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                            } else {
                                textView4 = this.j;
                                if (textView4 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView4.setTextColor(this.s);
                                strValueOf = "0 (Min 09:00)";
                            }
                            textView6 = this.i;
                            if (textView6 != null) {
                                a1.m("startedValTxt");
                                throw null;
                            }
                            textView6.setText(String.valueOf(i4));
                            textView7 = this.j;
                            if (textView7 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView7.setText(strValueOf);
                            textView8 = this.k;
                            if (textView8 != null) {
                                a1.m("groupsValTxt");
                                throw null;
                            }
                            textView8.setText(String.valueOf(i6));
                            textView9 = this.l;
                            if (textView9 != null) {
                                a1.m("onlineValTxt");
                                throw null;
                            }
                            StringBuilder sb15 = new StringBuilder();
                            i17 = i12;
                            sb15.append(i17);
                            sb15.append("/");
                            sb15.append(i11);
                            textView9.setText(sb15.toString());
                            textView10 = this.l;
                            if (textView10 != null) {
                                a1.m("onlineValTxt");
                                throw null;
                            }
                            if (i22 <= 0) {
                                if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                            } else if (i17 > 0) {
                                i18 = this.u;
                            } else {
                                i18 = this.s;
                            }
                            textView10.setTextColor(i18);
                            if (jSONObjectF != null) {
                                str3 = str;
                            } else {
                                str3 = str;
                            }
                            a1.d(str3);
                            zG = g(jSONArray, str3);
                            if (z) {
                                str4 = "STOPPING";
                            } else if (i22 > 0) {
                                str4 = "STOP";
                            } else if (zG) {
                                str4 = "LOCKED";
                            } else {
                                str4 = "PLAY";
                            }
                            button = this.m;
                            if (button != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            if (a1.b(button.getTag(), str4)) {
                                button2 = this.m;
                                if (button2 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button2.setTag(str4);
                                iHashCode = str4.hashCode();
                                if (iHashCode != -2044123382) {
                                    if (iHashCode != -1796691852) {
                                        if (iHashCode == 2555906) {
                                            button15 = this.m;
                                            if (button15 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button15.setText("■ Stop");
                                            button16 = this.m;
                                            if (button16 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button16.setBackground(m());
                                            button17 = this.m;
                                            if (button17 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button17.setEnabled(true);
                                            button18 = this.m;
                                            if (button18 != null) {
                                                button18.setAlpha(1.0f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("STOPPING")) {
                                        button11 = this.m;
                                        if (button11 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button11.setText("Stopping...");
                                        button12 = this.m;
                                        if (button12 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button12.setBackground(m());
                                        button13 = this.m;
                                        if (button13 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button13.setEnabled(false);
                                        button14 = this.m;
                                        if (button14 != null) {
                                            button14.setAlpha(0.65f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                } else if (str4.equals("LOCKED")) {
                                    button3 = this.m;
                                    if (button3 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button3.setText("Guild Locked");
                                    button4 = this.m;
                                    if (button4 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button4.setBackground(m());
                                    button5 = this.m;
                                    if (button5 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button5.setEnabled(false);
                                    button6 = this.m;
                                    if (button6 != null) {
                                        button6.setAlpha(0.42f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                                button7 = this.m;
                                if (button7 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button7.setText("▶ Play");
                                button8 = this.m;
                                if (button8 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button8.setBackground(h());
                                button9 = this.m;
                                if (button9 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button9.setEnabled(true);
                                button10 = this.m;
                                if (button10 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button10.setAlpha(1.0f);
                            }
                        }
                    }
                    jSONArray = jSONArrayOptJSONArray3;
                    i12 = length;
                    if (e6.z(strOptString2)) {
                        strOptString2 = "No Guild";
                    }
                    string = strOptString2;
                    if (jSONObjectF != null) {
                        String strOptString119 = jSONObjectF.optString("name", "Team " + iOptInt13);
                        a1.f("optString(...)", strOptString119);
                        string2 = e6.F(strOptString119).toString();
                        if (e6.z(string2)) {
                            string2 = "Team " + iOptInt13;
                        }
                    } else if (i22 > 0) {
                        string2 = "Team " + i22;
                    } else {
                        string2 = "No Team";
                    }
                    textView = this.g;
                    if (textView != null) {
                        a1.m("guildTxt");
                        throw null;
                    }
                    textView.setText(string);
                    textView2 = this.h;
                    if (textView2 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    textView2.setText(string2);
                    textView3 = this.h;
                    if (textView3 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    if (iOptInt12 > 0) {
                        i13 = this.t;
                    } else if (z2) {
                        i13 = this.v;
                    } else {
                        i13 = this.u;
                    }
                    textView3.setTextColor(i13);
                    if (iOptInt12 > 0) {
                        str2 = "RUN";
                    } else if (z2) {
                        str2 = "START";
                    } else {
                        str2 = "IDLE";
                    }
                    view = this.f;
                    if (view != null) {
                        a1.m("statusDot");
                        throw null;
                    }
                    if (!a1.b(view.getTag(), str2)) {
                        view2 = this.f;
                        if (view2 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        view2.setTag(str2);
                        view3 = this.f;
                        if (view3 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        GradientDrawable gradientDrawable16 = new GradientDrawable();
                        gradientDrawable16.setShape(1);
                        if (str2.equals("RUN")) {
                            i19 = this.t;
                        } else if (str2.equals("START")) {
                            i19 = this.v;
                        } else {
                            i19 = this.s;
                        }
                        gradientDrawable16.setColor(i19);
                        view3.setBackground(gradientDrawable16);
                    }
                    if (i3 > 0) {
                        textView11 = this.j;
                        if (textView11 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView11.setTextColor(this.t);
                        strValueOf = String.valueOf(i3);
                    } else if (i22 > 0) {
                        sharedPreferences = getSharedPreferences("preview", 0);
                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                        if (i14 == i22) {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        } else {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        }
                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                        if (iCurrentTimeMillis < 0) {
                            iCurrentTimeMillis = 0;
                        }
                        i15 = 540 - iCurrentTimeMillis;
                        if (i15 < 0) {
                            i15 = 0;
                        }
                        textView5 = this.j;
                        if (textView5 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        if (i15 > 0) {
                            i16 = this.w;
                        } else {
                            i16 = this.v;
                        }
                        textView5.setTextColor(i16);
                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                    } else {
                        textView4 = this.j;
                        if (textView4 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView4.setTextColor(this.s);
                        strValueOf = "0 (Min 09:00)";
                    }
                    textView6 = this.i;
                    if (textView6 != null) {
                        a1.m("startedValTxt");
                        throw null;
                    }
                    textView6.setText(String.valueOf(i4));
                    textView7 = this.j;
                    if (textView7 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    textView7.setText(strValueOf);
                    textView8 = this.k;
                    if (textView8 != null) {
                        a1.m("groupsValTxt");
                        throw null;
                    }
                    textView8.setText(String.valueOf(i6));
                    textView9 = this.l;
                    if (textView9 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    StringBuilder sb16 = new StringBuilder();
                    i17 = i12;
                    sb16.append(i17);
                    sb16.append("/");
                    sb16.append(i11);
                    textView9.setText(sb16.toString());
                    textView10 = this.l;
                    if (textView10 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    if (i22 <= 0) {
                        if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                    } else if (i17 > 0) {
                        i18 = this.u;
                    } else {
                        i18 = this.s;
                    }
                    textView10.setTextColor(i18);
                    if (jSONObjectF != null) {
                        str3 = str;
                    } else {
                        str3 = str;
                    }
                    a1.d(str3);
                    zG = g(jSONArray, str3);
                    if (z) {
                        str4 = "STOPPING";
                    } else if (i22 > 0) {
                        str4 = "STOP";
                    } else if (zG) {
                        str4 = "LOCKED";
                    } else {
                        str4 = "PLAY";
                    }
                    button = this.m;
                    if (button != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    if (a1.b(button.getTag(), str4)) {
                        button2 = this.m;
                        if (button2 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button2.setTag(str4);
                        iHashCode = str4.hashCode();
                        if (iHashCode != -2044123382) {
                            if (iHashCode != -1796691852) {
                                if (iHashCode == 2555906) {
                                    button15 = this.m;
                                    if (button15 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button15.setText("■ Stop");
                                    button16 = this.m;
                                    if (button16 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button16.setBackground(m());
                                    button17 = this.m;
                                    if (button17 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button17.setEnabled(true);
                                    button18 = this.m;
                                    if (button18 != null) {
                                        button18.setAlpha(1.0f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("STOPPING")) {
                                button11 = this.m;
                                if (button11 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button11.setText("Stopping...");
                                button12 = this.m;
                                if (button12 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button12.setBackground(m());
                                button13 = this.m;
                                if (button13 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button13.setEnabled(false);
                                button14 = this.m;
                                if (button14 != null) {
                                    button14.setAlpha(0.65f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                        } else if (str4.equals("LOCKED")) {
                            button3 = this.m;
                            if (button3 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button3.setText("Guild Locked");
                            button4 = this.m;
                            if (button4 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button4.setBackground(m());
                            button5 = this.m;
                            if (button5 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button5.setEnabled(false);
                            button6 = this.m;
                            if (button6 != null) {
                                button6.setAlpha(0.42f);
                                return;
                            } else {
                                a1.m("toggleBtn");
                                throw null;
                            }
                        }
                        button7 = this.m;
                        if (button7 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button7.setText("▶ Play");
                        button8 = this.m;
                        if (button8 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button8.setBackground(h());
                        button9 = this.m;
                        if (button9 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button9.setEnabled(true);
                        button10 = this.m;
                        if (button10 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button10.setAlpha(1.0f);
                    }
                }
                iOptInt = jSONObjectOptJSONObject4.optInt("match_started", 0);
            }
        }
        i = iOptInt;
        if (z4) {
            a1.d(jSONObjectOptJSONObject4);
            z = z3;
            i2 = 0;
            int iOptInt18 = jSONObjectOptJSONObject4.optInt("match_complete", 0);
            if (jSONObjectF != null) {
                iOptInt11 = jSONObjectF.optInt("matches_completed", 0);
            } else {
                iOptInt11 = 0;
            }
            iOptInt2 = Math.max(iOptInt18, iOptInt11);
        } else {
            z = z3;
            i2 = 0;
            if (jSONObjectF != null) {
                iOptInt2 = jSONObjectF.optInt("matches_completed", 0);
            } else {
                if (jSONObjectOptJSONObject4 != null) {
                    if (jSONObjectOptJSONObject3 != null) {
                        iOptInt2 = jSONObjectOptJSONObject3.optInt("matches_completed", 0);
                    } else {
                        i3 = 0;
                    }
                    if (z4) {
                        a1.d(jSONObjectOptJSONObject4);
                        i4 = i;
                        int iOptInt19 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
                        if (jSONObjectF != null) {
                            iOptInt10 = jSONObjectF.optInt("groups_created", i2);
                        } else {
                            iOptInt10 = i2;
                        }
                        iOptInt3 = Math.max(iOptInt19, iOptInt10);
                    } else {
                        i4 = i;
                        if (jSONObjectF != null) {
                            iOptInt3 = jSONObjectF.optInt("groups_created", i2);
                        } else {
                            if (jSONObjectOptJSONObject4 != null) {
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt3 = jSONObjectOptJSONObject3.optInt("groups_created", i2);
                                } else {
                                    i5 = i2;
                                }
                                if (z4) {
                                    if (jSONObjectF != null) {
                                        iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                                    } else {
                                        i6 = i5;
                                        if (jSONObjectOptJSONObject4 != null) {
                                            if (jSONObjectOptJSONObject3 != null) {
                                                iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                            } else {
                                                iOptInt5 = 0;
                                            }
                                            iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                            iOptInt4 = iOptInt6;
                                        } else if (jSONObjectOptJSONObject3 != null) {
                                            iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                        } else {
                                            iOptInt4 = 0;
                                        }
                                    }
                                    if (z4) {
                                        a1.d(jSONObjectOptJSONObject4);
                                        if (jSONObjectOptJSONObject4.has("total_bots")) {
                                            iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                            if (iOptInt7 < 1) {
                                                i21 = 1;
                                            } else {
                                                i21 = iOptInt7;
                                            }
                                            if (i22 > 0) {
                                                iOptInt8 = i21;
                                            } else {
                                                iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                            }
                                            int i2111111 = i21;
                                            length = iOptInt8;
                                            i7 = i2111111;
                                        } else {
                                            length = 4;
                                            if (jSONObjectF != null) {
                                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                                if (jSONArrayOptJSONArray != null) {
                                                    length = jSONArrayOptJSONArray.length();
                                                    if (length < 1) {
                                                        length = 1;
                                                    }
                                                    if (i22 > 0) {
                                                        length2 = jSONArrayOptJSONArray.length();
                                                        int i2111112 = length;
                                                        i8 = 0;
                                                        i9 = 0;
                                                        while (i8 < length2) {
                                                            int i2111113 = length2;
                                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                            JSONArray jSONArray18 = jSONArrayOptJSONArray;
                                                            if (jSONObjectOptJSONObject != null) {
                                                                strOptString = "";
                                                            } else {
                                                                strOptString = "";
                                                            }
                                                            switch (strOptString) {
                                                                case -1958892973:
                                                                    if (strOptString.equals("ONLINE")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case -1608328905:
                                                                    if (strOptString.equals("IN_TEAM")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case 269844762:
                                                                    if (strOptString.equals("SEARCHING")) {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    } else {
                                                                        i10 = 1;
                                                                    }
                                                                    break;
                                                                case 1674845707:
                                                                    if (strOptString.equals("IN_MATCH")) {
                                                                        i10 = 1;
                                                                    } else {
                                                                        i10 = 1;
                                                                        i9++;
                                                                    }
                                                                    break;
                                                                default:
                                                                    i10 = 1;
                                                                    break;
                                                            }
                                                            i8 += i10;
                                                            length2 = i2111113;
                                                            jSONArrayOptJSONArray = jSONArray18;
                                                        }
                                                        length = i9;
                                                        i7 = i2111112;
                                                    }
                                                } else if (i22 > 0) {
                                                    i7 = 4;
                                                    length = 0;
                                                }
                                                i7 = length;
                                            } else if (i22 > 0) {
                                                i7 = length;
                                            } else {
                                                i7 = 4;
                                                length = 0;
                                            }
                                        }
                                    } else {
                                        length = 4;
                                        if (jSONObjectF != null) {
                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                if (length < 1) {
                                                    length = 1;
                                                }
                                                if (i22 > 0) {
                                                    length2 = jSONArrayOptJSONArray.length();
                                                    int i2111114 = length;
                                                    i8 = 0;
                                                    i9 = 0;
                                                    while (i8 < length2) {
                                                        int i2111115 = length2;
                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                        JSONArray jSONArray19 = jSONArrayOptJSONArray;
                                                        if (jSONObjectOptJSONObject != null) {
                                                            strOptString = "";
                                                        } else {
                                                            strOptString = "";
                                                        }
                                                        switch (strOptString) {
                                                            case -1958892973:
                                                                if (strOptString.equals("ONLINE")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case -1608328905:
                                                                if (strOptString.equals("IN_TEAM")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 269844762:
                                                                if (strOptString.equals("SEARCHING")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 1674845707:
                                                                if (strOptString.equals("IN_MATCH")) {
                                                                    i10 = 1;
                                                                } else {
                                                                    i10 = 1;
                                                                    i9++;
                                                                }
                                                                break;
                                                            default:
                                                                i10 = 1;
                                                                break;
                                                        }
                                                        i8 += i10;
                                                        length2 = i2111115;
                                                        jSONArrayOptJSONArray = jSONArray19;
                                                    }
                                                    length = i9;
                                                    i7 = i2111114;
                                                }
                                            } else if (i22 > 0) {
                                                i7 = 4;
                                                length = 0;
                                            }
                                            i7 = length;
                                        } else if (i22 > 0) {
                                            i7 = length;
                                        } else {
                                            i7 = 4;
                                            length = 0;
                                        }
                                    }
                                    if (jSONObjectF != null) {
                                        if (iOptInt12 > 0) {
                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                        } else {
                                            strOptString2 = "";
                                        }
                                        a1.d(strOptString2);
                                        if (e6.z(strOptString2)) {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            if (strOptString2 == null) {
                                                strOptString2 = str;
                                            }
                                        }
                                    } else {
                                        if (iOptInt12 > 0) {
                                            strOptString2 = jSONObject.optString("running_guild_id", "");
                                        } else {
                                            strOptString2 = "";
                                        }
                                        a1.d(strOptString2);
                                        if (e6.z(strOptString2)) {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            if (strOptString2 == null) {
                                                strOptString2 = str;
                                            }
                                        }
                                    }
                                    a1.d(strOptString2);
                                    i11 = i7;
                                    if (!e6.z(strOptString2)) {
                                        length3 = jSONArrayOptJSONArray3.length();
                                        i12 = length;
                                        i20 = 0;
                                        while (true) {
                                            if (i20 < length3) {
                                                int i2111116 = length3;
                                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                                if (jSONObjectOptJSONObject2 == null) {
                                                    jSONArray = jSONArrayOptJSONArray3;
                                                } else {
                                                    jSONArray = jSONArrayOptJSONArray3;
                                                    if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                        String strOptString1110 = jSONObjectOptJSONObject2.optString("name", "");
                                                        a1.f("optString(...)", strOptString1110);
                                                        string = e6.F(strOptString1110).toString();
                                                        if (string.length() > 0) {
                                                        }
                                                    }
                                                }
                                                i20++;
                                                length3 = i2111116;
                                                jSONArrayOptJSONArray3 = jSONArray;
                                            } else {
                                                jSONArray = jSONArrayOptJSONArray3;
                                            }
                                            if (jSONObjectF != null) {
                                                String strOptString1111 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                                a1.f("optString(...)", strOptString1111);
                                                string2 = e6.F(strOptString1111).toString();
                                                if (e6.z(string2)) {
                                                    string2 = "Team " + iOptInt13;
                                                }
                                            } else if (i22 > 0) {
                                                string2 = "Team " + i22;
                                            } else {
                                                string2 = "No Team";
                                            }
                                            textView = this.g;
                                            if (textView != null) {
                                                a1.m("guildTxt");
                                                throw null;
                                            }
                                            textView.setText(string);
                                            textView2 = this.h;
                                            if (textView2 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            textView2.setText(string2);
                                            textView3 = this.h;
                                            if (textView3 != null) {
                                                a1.m("teamTxt");
                                                throw null;
                                            }
                                            if (iOptInt12 > 0) {
                                                i13 = this.t;
                                            } else if (z2) {
                                                i13 = this.v;
                                            } else {
                                                i13 = this.u;
                                            }
                                            textView3.setTextColor(i13);
                                            if (iOptInt12 > 0) {
                                                str2 = "RUN";
                                            } else if (z2) {
                                                str2 = "START";
                                            } else {
                                                str2 = "IDLE";
                                            }
                                            view = this.f;
                                            if (view != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            if (!a1.b(view.getTag(), str2)) {
                                                view2 = this.f;
                                                if (view2 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                view2.setTag(str2);
                                                view3 = this.f;
                                                if (view3 != null) {
                                                    a1.m("statusDot");
                                                    throw null;
                                                }
                                                GradientDrawable gradientDrawable17 = new GradientDrawable();
                                                gradientDrawable17.setShape(1);
                                                if (str2.equals("RUN")) {
                                                    i19 = this.t;
                                                } else if (str2.equals("START")) {
                                                    i19 = this.v;
                                                } else {
                                                    i19 = this.s;
                                                }
                                                gradientDrawable17.setColor(i19);
                                                view3.setBackground(gradientDrawable17);
                                            }
                                            if (i3 > 0) {
                                                textView11 = this.j;
                                                if (textView11 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView11.setTextColor(this.t);
                                                strValueOf = String.valueOf(i3);
                                            } else if (i22 > 0) {
                                                sharedPreferences = getSharedPreferences("preview", 0);
                                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                                if (i14 == i22) {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                } else {
                                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                                }
                                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                                if (iCurrentTimeMillis < 0) {
                                                    iCurrentTimeMillis = 0;
                                                }
                                                i15 = 540 - iCurrentTimeMillis;
                                                if (i15 < 0) {
                                                    i15 = 0;
                                                }
                                                textView5 = this.j;
                                                if (textView5 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                if (i15 > 0) {
                                                    i16 = this.w;
                                                } else {
                                                    i16 = this.v;
                                                }
                                                textView5.setTextColor(i16);
                                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                            } else {
                                                textView4 = this.j;
                                                if (textView4 != null) {
                                                    a1.m("completedValTxt");
                                                    throw null;
                                                }
                                                textView4.setTextColor(this.s);
                                                strValueOf = "0 (Min 09:00)";
                                            }
                                            textView6 = this.i;
                                            if (textView6 != null) {
                                                a1.m("startedValTxt");
                                                throw null;
                                            }
                                            textView6.setText(String.valueOf(i4));
                                            textView7 = this.j;
                                            if (textView7 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView7.setText(strValueOf);
                                            textView8 = this.k;
                                            if (textView8 != null) {
                                                a1.m("groupsValTxt");
                                                throw null;
                                            }
                                            textView8.setText(String.valueOf(i6));
                                            textView9 = this.l;
                                            if (textView9 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            StringBuilder sb17 = new StringBuilder();
                                            i17 = i12;
                                            sb17.append(i17);
                                            sb17.append("/");
                                            sb17.append(i11);
                                            textView9.setText(sb17.toString());
                                            textView10 = this.l;
                                            if (textView10 != null) {
                                                a1.m("onlineValTxt");
                                                throw null;
                                            }
                                            if (i22 <= 0) {
                                                if (i17 > 0) {
                                                    i18 = this.u;
                                                } else {
                                                    i18 = this.s;
                                                }
                                            } else if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                            textView10.setTextColor(i18);
                                            if (jSONObjectF != null) {
                                                str3 = str;
                                            } else {
                                                str3 = str;
                                            }
                                            a1.d(str3);
                                            zG = g(jSONArray, str3);
                                            if (z) {
                                                str4 = "STOPPING";
                                            } else if (i22 > 0) {
                                                str4 = "STOP";
                                            } else if (zG) {
                                                str4 = "LOCKED";
                                            } else {
                                                str4 = "PLAY";
                                            }
                                            button = this.m;
                                            if (button != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            if (a1.b(button.getTag(), str4)) {
                                                button2 = this.m;
                                                if (button2 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button2.setTag(str4);
                                                iHashCode = str4.hashCode();
                                                if (iHashCode != -2044123382) {
                                                    if (iHashCode != -1796691852) {
                                                        if (iHashCode == 2555906) {
                                                            button15 = this.m;
                                                            if (button15 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button15.setText("■ Stop");
                                                            button16 = this.m;
                                                            if (button16 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button16.setBackground(m());
                                                            button17 = this.m;
                                                            if (button17 != null) {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                            button17.setEnabled(true);
                                                            button18 = this.m;
                                                            if (button18 != null) {
                                                                button18.setAlpha(1.0f);
                                                                return;
                                                            } else {
                                                                a1.m("toggleBtn");
                                                                throw null;
                                                            }
                                                        }
                                                    } else if (str4.equals("STOPPING")) {
                                                        button11 = this.m;
                                                        if (button11 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button11.setText("Stopping...");
                                                        button12 = this.m;
                                                        if (button12 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button12.setBackground(m());
                                                        button13 = this.m;
                                                        if (button13 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button13.setEnabled(false);
                                                        button14 = this.m;
                                                        if (button14 != null) {
                                                            button14.setAlpha(0.65f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("LOCKED")) {
                                                    button3 = this.m;
                                                    if (button3 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button3.setText("Guild Locked");
                                                    button4 = this.m;
                                                    if (button4 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button4.setBackground(m());
                                                    button5 = this.m;
                                                    if (button5 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button5.setEnabled(false);
                                                    button6 = this.m;
                                                    if (button6 != null) {
                                                        button6.setAlpha(0.42f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                                button7 = this.m;
                                                if (button7 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button7.setText("▶ Play");
                                                button8 = this.m;
                                                if (button8 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button8.setBackground(h());
                                                button9 = this.m;
                                                if (button9 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button9.setEnabled(true);
                                                button10 = this.m;
                                                if (button10 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button10.setAlpha(1.0f);
                                            }
                                        }
                                    }
                                    jSONArray = jSONArrayOptJSONArray3;
                                    i12 = length;
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = "No Guild";
                                    }
                                    string = strOptString2;
                                    if (jSONObjectF != null) {
                                        String strOptString1112 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                        a1.f("optString(...)", strOptString1112);
                                        string2 = e6.F(strOptString1112).toString();
                                        if (e6.z(string2)) {
                                            string2 = "Team " + iOptInt13;
                                        }
                                    } else if (i22 > 0) {
                                        string2 = "Team " + i22;
                                    } else {
                                        string2 = "No Team";
                                    }
                                    textView = this.g;
                                    if (textView != null) {
                                        a1.m("guildTxt");
                                        throw null;
                                    }
                                    textView.setText(string);
                                    textView2 = this.h;
                                    if (textView2 != null) {
                                        a1.m("teamTxt");
                                        throw null;
                                    }
                                    textView2.setText(string2);
                                    textView3 = this.h;
                                    if (textView3 != null) {
                                        a1.m("teamTxt");
                                        throw null;
                                    }
                                    if (iOptInt12 > 0) {
                                        i13 = this.t;
                                    } else if (z2) {
                                        i13 = this.v;
                                    } else {
                                        i13 = this.u;
                                    }
                                    textView3.setTextColor(i13);
                                    if (iOptInt12 > 0) {
                                        str2 = "RUN";
                                    } else if (z2) {
                                        str2 = "START";
                                    } else {
                                        str2 = "IDLE";
                                    }
                                    view = this.f;
                                    if (view != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    if (!a1.b(view.getTag(), str2)) {
                                        view2 = this.f;
                                        if (view2 != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        view2.setTag(str2);
                                        view3 = this.f;
                                        if (view3 != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        GradientDrawable gradientDrawable18 = new GradientDrawable();
                                        gradientDrawable18.setShape(1);
                                        if (str2.equals("RUN")) {
                                            i19 = this.t;
                                        } else if (str2.equals("START")) {
                                            i19 = this.v;
                                        } else {
                                            i19 = this.s;
                                        }
                                        gradientDrawable18.setColor(i19);
                                        view3.setBackground(gradientDrawable18);
                                    }
                                    if (i3 > 0) {
                                        textView11 = this.j;
                                        if (textView11 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView11.setTextColor(this.t);
                                        strValueOf = String.valueOf(i3);
                                    } else if (i22 > 0) {
                                        sharedPreferences = getSharedPreferences("preview", 0);
                                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                        if (i14 == i22) {
                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                        } else {
                                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                        }
                                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                        if (iCurrentTimeMillis < 0) {
                                            iCurrentTimeMillis = 0;
                                        }
                                        i15 = 540 - iCurrentTimeMillis;
                                        if (i15 < 0) {
                                            i15 = 0;
                                        }
                                        textView5 = this.j;
                                        if (textView5 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        if (i15 > 0) {
                                            i16 = this.w;
                                        } else {
                                            i16 = this.v;
                                        }
                                        textView5.setTextColor(i16);
                                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                    } else {
                                        textView4 = this.j;
                                        if (textView4 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView4.setTextColor(this.s);
                                        strValueOf = "0 (Min 09:00)";
                                    }
                                    textView6 = this.i;
                                    if (textView6 != null) {
                                        a1.m("startedValTxt");
                                        throw null;
                                    }
                                    textView6.setText(String.valueOf(i4));
                                    textView7 = this.j;
                                    if (textView7 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView7.setText(strValueOf);
                                    textView8 = this.k;
                                    if (textView8 != null) {
                                        a1.m("groupsValTxt");
                                        throw null;
                                    }
                                    textView8.setText(String.valueOf(i6));
                                    textView9 = this.l;
                                    if (textView9 != null) {
                                        a1.m("onlineValTxt");
                                        throw null;
                                    }
                                    StringBuilder sb18 = new StringBuilder();
                                    i17 = i12;
                                    sb18.append(i17);
                                    sb18.append("/");
                                    sb18.append(i11);
                                    textView9.setText(sb18.toString());
                                    textView10 = this.l;
                                    if (textView10 != null) {
                                        a1.m("onlineValTxt");
                                        throw null;
                                    }
                                    if (i22 <= 0) {
                                        if (i17 > 0) {
                                            i18 = this.u;
                                        } else {
                                            i18 = this.s;
                                        }
                                    } else if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                    textView10.setTextColor(i18);
                                    if (jSONObjectF != null) {
                                        str3 = str;
                                    } else {
                                        str3 = str;
                                    }
                                    a1.d(str3);
                                    zG = g(jSONArray, str3);
                                    if (z) {
                                        str4 = "STOPPING";
                                    } else if (i22 > 0) {
                                        str4 = "STOP";
                                    } else if (zG) {
                                        str4 = "LOCKED";
                                    } else {
                                        str4 = "PLAY";
                                    }
                                    button = this.m;
                                    if (button != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    if (a1.b(button.getTag(), str4)) {
                                        button2 = this.m;
                                        if (button2 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button2.setTag(str4);
                                        iHashCode = str4.hashCode();
                                        if (iHashCode != -2044123382) {
                                            if (iHashCode != -1796691852) {
                                                if (iHashCode == 2555906) {
                                                    button15 = this.m;
                                                    if (button15 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button15.setText("■ Stop");
                                                    button16 = this.m;
                                                    if (button16 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button16.setBackground(m());
                                                    button17 = this.m;
                                                    if (button17 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button17.setEnabled(true);
                                                    button18 = this.m;
                                                    if (button18 != null) {
                                                        button18.setAlpha(1.0f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                            } else if (str4.equals("STOPPING")) {
                                                button11 = this.m;
                                                if (button11 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button11.setText("Stopping...");
                                                button12 = this.m;
                                                if (button12 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button12.setBackground(m());
                                                button13 = this.m;
                                                if (button13 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button13.setEnabled(false);
                                                button14 = this.m;
                                                if (button14 != null) {
                                                    button14.setAlpha(0.65f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("LOCKED")) {
                                            button3 = this.m;
                                            if (button3 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button3.setText("Guild Locked");
                                            button4 = this.m;
                                            if (button4 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button4.setBackground(m());
                                            button5 = this.m;
                                            if (button5 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button5.setEnabled(false);
                                            button6 = this.m;
                                            if (button6 != null) {
                                                button6.setAlpha(0.42f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                        button7 = this.m;
                                        if (button7 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button7.setText("▶ Play");
                                        button8 = this.m;
                                        if (button8 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button8.setBackground(h());
                                        button9 = this.m;
                                        if (button9 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button9.setEnabled(true);
                                        button10 = this.m;
                                        if (button10 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button10.setAlpha(1.0f);
                                    }
                                }
                                a1.d(jSONObjectOptJSONObject4);
                                if (jSONObjectF != null) {
                                    iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                                } else {
                                    iOptInt9 = i2;
                                }
                                iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                                i6 = i5;
                                iOptInt4 = iOptInt6;
                                if (z4) {
                                    a1.d(jSONObjectOptJSONObject4);
                                    if (jSONObjectOptJSONObject4.has("total_bots")) {
                                        iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                        if (iOptInt7 < 1) {
                                            i21 = 1;
                                        } else {
                                            i21 = iOptInt7;
                                        }
                                        if (i22 > 0) {
                                            iOptInt8 = i21;
                                        } else {
                                            iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                        }
                                        int i2111117 = i21;
                                        length = iOptInt8;
                                        i7 = i2111117;
                                    } else {
                                        length = 4;
                                        if (jSONObjectF != null) {
                                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                if (length < 1) {
                                                    length = 1;
                                                }
                                                if (i22 > 0) {
                                                    length2 = jSONArrayOptJSONArray.length();
                                                    int i2111118 = length;
                                                    i8 = 0;
                                                    i9 = 0;
                                                    while (i8 < length2) {
                                                        int i2111119 = length2;
                                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                        JSONArray jSONArray110 = jSONArrayOptJSONArray;
                                                        if (jSONObjectOptJSONObject != null) {
                                                            strOptString = "";
                                                        } else {
                                                            strOptString = "";
                                                        }
                                                        switch (strOptString) {
                                                            case -1958892973:
                                                                if (strOptString.equals("ONLINE")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case -1608328905:
                                                                if (strOptString.equals("IN_TEAM")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 269844762:
                                                                if (strOptString.equals("SEARCHING")) {
                                                                    i10 = 1;
                                                                    i9++;
                                                                } else {
                                                                    i10 = 1;
                                                                }
                                                                break;
                                                            case 1674845707:
                                                                if (strOptString.equals("IN_MATCH")) {
                                                                    i10 = 1;
                                                                } else {
                                                                    i10 = 1;
                                                                    i9++;
                                                                }
                                                                break;
                                                            default:
                                                                i10 = 1;
                                                                break;
                                                        }
                                                        i8 += i10;
                                                        length2 = i2111119;
                                                        jSONArrayOptJSONArray = jSONArray110;
                                                    }
                                                    length = i9;
                                                    i7 = i2111118;
                                                }
                                            } else if (i22 > 0) {
                                                i7 = 4;
                                                length = 0;
                                            }
                                            i7 = length;
                                        } else if (i22 > 0) {
                                            i7 = length;
                                        } else {
                                            i7 = 4;
                                            length = 0;
                                        }
                                    }
                                } else {
                                    length = 4;
                                    if (jSONObjectF != null) {
                                        jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                        if (jSONArrayOptJSONArray != null) {
                                            length = jSONArrayOptJSONArray.length();
                                            if (length < 1) {
                                                length = 1;
                                            }
                                            if (i22 > 0) {
                                                length2 = jSONArrayOptJSONArray.length();
                                                int i21111110 = length;
                                                i8 = 0;
                                                i9 = 0;
                                                while (i8 < length2) {
                                                    int i21111111 = length2;
                                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                    JSONArray jSONArray111 = jSONArrayOptJSONArray;
                                                    if (jSONObjectOptJSONObject != null) {
                                                        strOptString = "";
                                                    } else {
                                                        strOptString = "";
                                                    }
                                                    switch (strOptString) {
                                                        case -1958892973:
                                                            if (strOptString.equals("ONLINE")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case -1608328905:
                                                            if (strOptString.equals("IN_TEAM")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case 269844762:
                                                            if (strOptString.equals("SEARCHING")) {
                                                                i10 = 1;
                                                                i9++;
                                                            } else {
                                                                i10 = 1;
                                                            }
                                                            break;
                                                        case 1674845707:
                                                            if (strOptString.equals("IN_MATCH")) {
                                                                i10 = 1;
                                                            } else {
                                                                i10 = 1;
                                                                i9++;
                                                            }
                                                            break;
                                                        default:
                                                            i10 = 1;
                                                            break;
                                                    }
                                                    i8 += i10;
                                                    length2 = i21111111;
                                                    jSONArrayOptJSONArray = jSONArray111;
                                                }
                                                length = i9;
                                                i7 = i21111110;
                                            }
                                        } else if (i22 > 0) {
                                            i7 = 4;
                                            length = 0;
                                        }
                                        i7 = length;
                                    } else if (i22 > 0) {
                                        i7 = length;
                                    } else {
                                        i7 = 4;
                                        length = 0;
                                    }
                                }
                                if (jSONObjectF != null) {
                                    if (iOptInt12 > 0) {
                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                    } else {
                                        strOptString2 = "";
                                    }
                                    a1.d(strOptString2);
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            strOptString2 = null;
                                        } else {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            strOptString2 = str;
                                        }
                                    }
                                } else {
                                    if (iOptInt12 > 0) {
                                        strOptString2 = jSONObject.optString("running_guild_id", "");
                                    } else {
                                        strOptString2 = "";
                                    }
                                    a1.d(strOptString2);
                                    if (e6.z(strOptString2)) {
                                        strOptString2 = null;
                                    }
                                    if (strOptString2 == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            strOptString2 = null;
                                        } else {
                                            strOptString2 = null;
                                        }
                                        if (strOptString2 == null) {
                                            strOptString2 = str;
                                        }
                                    }
                                }
                                a1.d(strOptString2);
                                i11 = i7;
                                if (!e6.z(strOptString2)) {
                                    length3 = jSONArrayOptJSONArray3.length();
                                    i12 = length;
                                    i20 = 0;
                                    while (true) {
                                        if (i20 < length3) {
                                            int i21111112 = length3;
                                            jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                            if (jSONObjectOptJSONObject2 == null) {
                                                jSONArray = jSONArrayOptJSONArray3;
                                            } else {
                                                jSONArray = jSONArrayOptJSONArray3;
                                                if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                                    String strOptString1113 = jSONObjectOptJSONObject2.optString("name", "");
                                                    a1.f("optString(...)", strOptString1113);
                                                    string = e6.F(strOptString1113).toString();
                                                    if (string.length() > 0) {
                                                    }
                                                }
                                            }
                                            i20++;
                                            length3 = i21111112;
                                            jSONArrayOptJSONArray3 = jSONArray;
                                        } else {
                                            jSONArray = jSONArrayOptJSONArray3;
                                        }
                                        if (jSONObjectF != null) {
                                            String strOptString1114 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                            a1.f("optString(...)", strOptString1114);
                                            string2 = e6.F(strOptString1114).toString();
                                            if (e6.z(string2)) {
                                                string2 = "Team " + iOptInt13;
                                            }
                                        } else if (i22 > 0) {
                                            string2 = "Team " + i22;
                                        } else {
                                            string2 = "No Team";
                                        }
                                        textView = this.g;
                                        if (textView != null) {
                                            a1.m("guildTxt");
                                            throw null;
                                        }
                                        textView.setText(string);
                                        textView2 = this.h;
                                        if (textView2 != null) {
                                            a1.m("teamTxt");
                                            throw null;
                                        }
                                        textView2.setText(string2);
                                        textView3 = this.h;
                                        if (textView3 != null) {
                                            a1.m("teamTxt");
                                            throw null;
                                        }
                                        if (iOptInt12 > 0) {
                                            i13 = this.t;
                                        } else if (z2) {
                                            i13 = this.v;
                                        } else {
                                            i13 = this.u;
                                        }
                                        textView3.setTextColor(i13);
                                        if (iOptInt12 > 0) {
                                            str2 = "RUN";
                                        } else if (z2) {
                                            str2 = "START";
                                        } else {
                                            str2 = "IDLE";
                                        }
                                        view = this.f;
                                        if (view != null) {
                                            a1.m("statusDot");
                                            throw null;
                                        }
                                        if (!a1.b(view.getTag(), str2)) {
                                            view2 = this.f;
                                            if (view2 != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            view2.setTag(str2);
                                            view3 = this.f;
                                            if (view3 != null) {
                                                a1.m("statusDot");
                                                throw null;
                                            }
                                            GradientDrawable gradientDrawable19 = new GradientDrawable();
                                            gradientDrawable19.setShape(1);
                                            if (str2.equals("RUN")) {
                                                i19 = this.t;
                                            } else if (str2.equals("START")) {
                                                i19 = this.v;
                                            } else {
                                                i19 = this.s;
                                            }
                                            gradientDrawable19.setColor(i19);
                                            view3.setBackground(gradientDrawable19);
                                        }
                                        if (i3 > 0) {
                                            textView11 = this.j;
                                            if (textView11 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView11.setTextColor(this.t);
                                            strValueOf = String.valueOf(i3);
                                        } else if (i22 > 0) {
                                            sharedPreferences = getSharedPreferences("preview", 0);
                                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                            if (i14 == i22) {
                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                            } else {
                                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                            }
                                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                            if (iCurrentTimeMillis < 0) {
                                                iCurrentTimeMillis = 0;
                                            }
                                            i15 = 540 - iCurrentTimeMillis;
                                            if (i15 < 0) {
                                                i15 = 0;
                                            }
                                            textView5 = this.j;
                                            if (textView5 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            if (i15 > 0) {
                                                i16 = this.w;
                                            } else {
                                                i16 = this.v;
                                            }
                                            textView5.setTextColor(i16);
                                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                        } else {
                                            textView4 = this.j;
                                            if (textView4 != null) {
                                                a1.m("completedValTxt");
                                                throw null;
                                            }
                                            textView4.setTextColor(this.s);
                                            strValueOf = "0 (Min 09:00)";
                                        }
                                        textView6 = this.i;
                                        if (textView6 != null) {
                                            a1.m("startedValTxt");
                                            throw null;
                                        }
                                        textView6.setText(String.valueOf(i4));
                                        textView7 = this.j;
                                        if (textView7 != null) {
                                            a1.m("completedValTxt");
                                            throw null;
                                        }
                                        textView7.setText(strValueOf);
                                        textView8 = this.k;
                                        if (textView8 != null) {
                                            a1.m("groupsValTxt");
                                            throw null;
                                        }
                                        textView8.setText(String.valueOf(i6));
                                        textView9 = this.l;
                                        if (textView9 != null) {
                                            a1.m("onlineValTxt");
                                            throw null;
                                        }
                                        StringBuilder sb19 = new StringBuilder();
                                        i17 = i12;
                                        sb19.append(i17);
                                        sb19.append("/");
                                        sb19.append(i11);
                                        textView9.setText(sb19.toString());
                                        textView10 = this.l;
                                        if (textView10 != null) {
                                            a1.m("onlineValTxt");
                                            throw null;
                                        }
                                        if (i22 <= 0) {
                                            if (i17 > 0) {
                                                i18 = this.u;
                                            } else {
                                                i18 = this.s;
                                            }
                                        } else if (i17 > 0) {
                                            i18 = this.u;
                                        } else {
                                            i18 = this.s;
                                        }
                                        textView10.setTextColor(i18);
                                        if (jSONObjectF != null) {
                                            str3 = str;
                                        } else {
                                            str3 = str;
                                        }
                                        a1.d(str3);
                                        zG = g(jSONArray, str3);
                                        if (z) {
                                            str4 = "STOPPING";
                                        } else if (i22 > 0) {
                                            str4 = "STOP";
                                        } else if (zG) {
                                            str4 = "LOCKED";
                                        } else {
                                            str4 = "PLAY";
                                        }
                                        button = this.m;
                                        if (button != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        if (a1.b(button.getTag(), str4)) {
                                            button2 = this.m;
                                            if (button2 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button2.setTag(str4);
                                            iHashCode = str4.hashCode();
                                            if (iHashCode != -2044123382) {
                                                if (iHashCode != -1796691852) {
                                                    if (iHashCode == 2555906) {
                                                        button15 = this.m;
                                                        if (button15 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button15.setText("■ Stop");
                                                        button16 = this.m;
                                                        if (button16 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button16.setBackground(m());
                                                        button17 = this.m;
                                                        if (button17 != null) {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                        button17.setEnabled(true);
                                                        button18 = this.m;
                                                        if (button18 != null) {
                                                            button18.setAlpha(1.0f);
                                                            return;
                                                        } else {
                                                            a1.m("toggleBtn");
                                                            throw null;
                                                        }
                                                    }
                                                } else if (str4.equals("STOPPING")) {
                                                    button11 = this.m;
                                                    if (button11 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button11.setText("Stopping...");
                                                    button12 = this.m;
                                                    if (button12 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button12.setBackground(m());
                                                    button13 = this.m;
                                                    if (button13 != null) {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                    button13.setEnabled(false);
                                                    button14 = this.m;
                                                    if (button14 != null) {
                                                        button14.setAlpha(0.65f);
                                                        return;
                                                    } else {
                                                        a1.m("toggleBtn");
                                                        throw null;
                                                    }
                                                }
                                            } else if (str4.equals("LOCKED")) {
                                                button3 = this.m;
                                                if (button3 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button3.setText("Guild Locked");
                                                button4 = this.m;
                                                if (button4 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button4.setBackground(m());
                                                button5 = this.m;
                                                if (button5 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button5.setEnabled(false);
                                                button6 = this.m;
                                                if (button6 != null) {
                                                    button6.setAlpha(0.42f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                            button7 = this.m;
                                            if (button7 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button7.setText("▶ Play");
                                            button8 = this.m;
                                            if (button8 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button8.setBackground(h());
                                            button9 = this.m;
                                            if (button9 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button9.setEnabled(true);
                                            button10 = this.m;
                                            if (button10 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button10.setAlpha(1.0f);
                                        }
                                    }
                                }
                                jSONArray = jSONArrayOptJSONArray3;
                                i12 = length;
                                if (e6.z(strOptString2)) {
                                    strOptString2 = "No Guild";
                                }
                                string = strOptString2;
                                if (jSONObjectF != null) {
                                    String strOptString1115 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                    a1.f("optString(...)", strOptString1115);
                                    string2 = e6.F(strOptString1115).toString();
                                    if (e6.z(string2)) {
                                        string2 = "Team " + iOptInt13;
                                    }
                                } else if (i22 > 0) {
                                    string2 = "Team " + i22;
                                } else {
                                    string2 = "No Team";
                                }
                                textView = this.g;
                                if (textView != null) {
                                    a1.m("guildTxt");
                                    throw null;
                                }
                                textView.setText(string);
                                textView2 = this.h;
                                if (textView2 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                textView2.setText(string2);
                                textView3 = this.h;
                                if (textView3 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                if (iOptInt12 > 0) {
                                    i13 = this.t;
                                } else if (z2) {
                                    i13 = this.v;
                                } else {
                                    i13 = this.u;
                                }
                                textView3.setTextColor(i13);
                                if (iOptInt12 > 0) {
                                    str2 = "RUN";
                                } else if (z2) {
                                    str2 = "START";
                                } else {
                                    str2 = "IDLE";
                                }
                                view = this.f;
                                if (view != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                if (!a1.b(view.getTag(), str2)) {
                                    view2 = this.f;
                                    if (view2 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    view2.setTag(str2);
                                    view3 = this.f;
                                    if (view3 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    GradientDrawable gradientDrawable110 = new GradientDrawable();
                                    gradientDrawable110.setShape(1);
                                    if (str2.equals("RUN")) {
                                        i19 = this.t;
                                    } else if (str2.equals("START")) {
                                        i19 = this.v;
                                    } else {
                                        i19 = this.s;
                                    }
                                    gradientDrawable110.setColor(i19);
                                    view3.setBackground(gradientDrawable110);
                                }
                                if (i3 > 0) {
                                    textView11 = this.j;
                                    if (textView11 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView11.setTextColor(this.t);
                                    strValueOf = String.valueOf(i3);
                                } else if (i22 > 0) {
                                    sharedPreferences = getSharedPreferences("preview", 0);
                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                    if (i14 == i22) {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    }
                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                    if (iCurrentTimeMillis < 0) {
                                        iCurrentTimeMillis = 0;
                                    }
                                    i15 = 540 - iCurrentTimeMillis;
                                    if (i15 < 0) {
                                        i15 = 0;
                                    }
                                    textView5 = this.j;
                                    if (textView5 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    if (i15 > 0) {
                                        i16 = this.w;
                                    } else {
                                        i16 = this.v;
                                    }
                                    textView5.setTextColor(i16);
                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                } else {
                                    textView4 = this.j;
                                    if (textView4 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView4.setTextColor(this.s);
                                    strValueOf = "0 (Min 09:00)";
                                }
                                textView6 = this.i;
                                if (textView6 != null) {
                                    a1.m("startedValTxt");
                                    throw null;
                                }
                                textView6.setText(String.valueOf(i4));
                                textView7 = this.j;
                                if (textView7 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView7.setText(strValueOf);
                                textView8 = this.k;
                                if (textView8 != null) {
                                    a1.m("groupsValTxt");
                                    throw null;
                                }
                                textView8.setText(String.valueOf(i6));
                                textView9 = this.l;
                                if (textView9 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                StringBuilder sb110 = new StringBuilder();
                                i17 = i12;
                                sb110.append(i17);
                                sb110.append("/");
                                sb110.append(i11);
                                textView9.setText(sb110.toString());
                                textView10 = this.l;
                                if (textView10 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                if (i22 <= 0) {
                                    if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                } else if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                                textView10.setTextColor(i18);
                                if (jSONObjectF != null) {
                                    str3 = str;
                                } else {
                                    str3 = str;
                                }
                                a1.d(str3);
                                zG = g(jSONArray, str3);
                                if (z) {
                                    str4 = "STOPPING";
                                } else if (i22 > 0) {
                                    str4 = "STOP";
                                } else if (zG) {
                                    str4 = "LOCKED";
                                } else {
                                    str4 = "PLAY";
                                }
                                button = this.m;
                                if (button != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                if (a1.b(button.getTag(), str4)) {
                                    button2 = this.m;
                                    if (button2 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button2.setTag(str4);
                                    iHashCode = str4.hashCode();
                                    if (iHashCode != -2044123382) {
                                        if (iHashCode != -1796691852) {
                                            if (iHashCode == 2555906) {
                                                button15 = this.m;
                                                if (button15 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button15.setText("■ Stop");
                                                button16 = this.m;
                                                if (button16 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button16.setBackground(m());
                                                button17 = this.m;
                                                if (button17 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button17.setEnabled(true);
                                                button18 = this.m;
                                                if (button18 != null) {
                                                    button18.setAlpha(1.0f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("STOPPING")) {
                                            button11 = this.m;
                                            if (button11 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button11.setText("Stopping...");
                                            button12 = this.m;
                                            if (button12 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button12.setBackground(m());
                                            button13 = this.m;
                                            if (button13 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button13.setEnabled(false);
                                            button14 = this.m;
                                            if (button14 != null) {
                                                button14.setAlpha(0.65f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("LOCKED")) {
                                        button3 = this.m;
                                        if (button3 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button3.setText("Guild Locked");
                                        button4 = this.m;
                                        if (button4 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button4.setBackground(m());
                                        button5 = this.m;
                                        if (button5 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button5.setEnabled(false);
                                        button6 = this.m;
                                        if (button6 != null) {
                                            button6.setAlpha(0.42f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                    button7 = this.m;
                                    if (button7 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button7.setText("▶ Play");
                                    button8 = this.m;
                                    if (button8 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button8.setBackground(h());
                                    button9 = this.m;
                                    if (button9 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button9.setEnabled(true);
                                    button10 = this.m;
                                    if (button10 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button10.setAlpha(1.0f);
                                }
                            }
                            iOptInt3 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
                        }
                    }
                    i5 = iOptInt3;
                    if (z4) {
                        if (jSONObjectF != null) {
                            iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                        } else {
                            i6 = i5;
                            if (jSONObjectOptJSONObject4 != null) {
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                } else {
                                    iOptInt5 = 0;
                                }
                                iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                iOptInt4 = iOptInt6;
                            } else if (jSONObjectOptJSONObject3 != null) {
                                iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                            } else {
                                iOptInt4 = 0;
                            }
                        }
                        if (z4) {
                            a1.d(jSONObjectOptJSONObject4);
                            if (jSONObjectOptJSONObject4.has("total_bots")) {
                                iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                if (iOptInt7 < 1) {
                                    i21 = 1;
                                } else {
                                    i21 = iOptInt7;
                                }
                                if (i22 > 0) {
                                    iOptInt8 = i21;
                                } else {
                                    iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                }
                                int i21111113 = i21;
                                length = iOptInt8;
                                i7 = i21111113;
                            } else {
                                length = 4;
                                if (jSONObjectF != null) {
                                    jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                    if (jSONArrayOptJSONArray != null) {
                                        length = jSONArrayOptJSONArray.length();
                                        if (length < 1) {
                                            length = 1;
                                        }
                                        if (i22 > 0) {
                                            length2 = jSONArrayOptJSONArray.length();
                                            int i21111114 = length;
                                            i8 = 0;
                                            i9 = 0;
                                            while (i8 < length2) {
                                                int i21111115 = length2;
                                                jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                JSONArray jSONArray112 = jSONArrayOptJSONArray;
                                                if (jSONObjectOptJSONObject != null) {
                                                    strOptString = "";
                                                } else {
                                                    strOptString = "";
                                                }
                                                switch (strOptString) {
                                                    case -1958892973:
                                                        if (strOptString.equals("ONLINE")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case -1608328905:
                                                        if (strOptString.equals("IN_TEAM")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case 269844762:
                                                        if (strOptString.equals("SEARCHING")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case 1674845707:
                                                        if (strOptString.equals("IN_MATCH")) {
                                                            i10 = 1;
                                                        } else {
                                                            i10 = 1;
                                                            i9++;
                                                        }
                                                        break;
                                                    default:
                                                        i10 = 1;
                                                        break;
                                                }
                                                i8 += i10;
                                                length2 = i21111115;
                                                jSONArrayOptJSONArray = jSONArray112;
                                            }
                                            length = i9;
                                            i7 = i21111114;
                                        }
                                    } else if (i22 > 0) {
                                        i7 = 4;
                                        length = 0;
                                    }
                                    i7 = length;
                                } else if (i22 > 0) {
                                    i7 = length;
                                } else {
                                    i7 = 4;
                                    length = 0;
                                }
                            }
                        } else {
                            length = 4;
                            if (jSONObjectF != null) {
                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    if (length < 1) {
                                        length = 1;
                                    }
                                    if (i22 > 0) {
                                        length2 = jSONArrayOptJSONArray.length();
                                        int i21111116 = length;
                                        i8 = 0;
                                        i9 = 0;
                                        while (i8 < length2) {
                                            int i21111117 = length2;
                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                            JSONArray jSONArray113 = jSONArrayOptJSONArray;
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString = "";
                                            } else {
                                                strOptString = "";
                                            }
                                            switch (strOptString) {
                                                case -1958892973:
                                                    if (strOptString.equals("ONLINE")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case -1608328905:
                                                    if (strOptString.equals("IN_TEAM")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 269844762:
                                                    if (strOptString.equals("SEARCHING")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 1674845707:
                                                    if (strOptString.equals("IN_MATCH")) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 1;
                                                        i9++;
                                                    }
                                                    break;
                                                default:
                                                    i10 = 1;
                                                    break;
                                            }
                                            i8 += i10;
                                            length2 = i21111117;
                                            jSONArrayOptJSONArray = jSONArray113;
                                        }
                                        length = i9;
                                        i7 = i21111116;
                                    }
                                } else if (i22 > 0) {
                                    i7 = 4;
                                    length = 0;
                                }
                                i7 = length;
                            } else if (i22 > 0) {
                                i7 = length;
                            } else {
                                i7 = 4;
                                length = 0;
                            }
                        }
                        if (jSONObjectF != null) {
                            if (iOptInt12 > 0) {
                                strOptString2 = jSONObject.optString("running_guild_id", "");
                            } else {
                                strOptString2 = "";
                            }
                            a1.d(strOptString2);
                            if (e6.z(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                if (jSONObjectOptJSONObject4 != null) {
                                    strOptString2 = null;
                                } else {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = str;
                                }
                            }
                        } else {
                            if (iOptInt12 > 0) {
                                strOptString2 = jSONObject.optString("running_guild_id", "");
                            } else {
                                strOptString2 = "";
                            }
                            a1.d(strOptString2);
                            if (e6.z(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                if (jSONObjectOptJSONObject4 != null) {
                                    strOptString2 = null;
                                } else {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = str;
                                }
                            }
                        }
                        a1.d(strOptString2);
                        i11 = i7;
                        if (!e6.z(strOptString2)) {
                            length3 = jSONArrayOptJSONArray3.length();
                            i12 = length;
                            i20 = 0;
                            while (true) {
                                if (i20 < length3) {
                                    int i21111118 = length3;
                                    jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                    if (jSONObjectOptJSONObject2 == null) {
                                        jSONArray = jSONArrayOptJSONArray3;
                                    } else {
                                        jSONArray = jSONArrayOptJSONArray3;
                                        if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                            String strOptString1116 = jSONObjectOptJSONObject2.optString("name", "");
                                            a1.f("optString(...)", strOptString1116);
                                            string = e6.F(strOptString1116).toString();
                                            if (string.length() > 0) {
                                            }
                                        }
                                    }
                                    i20++;
                                    length3 = i21111118;
                                    jSONArrayOptJSONArray3 = jSONArray;
                                } else {
                                    jSONArray = jSONArrayOptJSONArray3;
                                }
                                if (jSONObjectF != null) {
                                    String strOptString1117 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                    a1.f("optString(...)", strOptString1117);
                                    string2 = e6.F(strOptString1117).toString();
                                    if (e6.z(string2)) {
                                        string2 = "Team " + iOptInt13;
                                    }
                                } else if (i22 > 0) {
                                    string2 = "Team " + i22;
                                } else {
                                    string2 = "No Team";
                                }
                                textView = this.g;
                                if (textView != null) {
                                    a1.m("guildTxt");
                                    throw null;
                                }
                                textView.setText(string);
                                textView2 = this.h;
                                if (textView2 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                textView2.setText(string2);
                                textView3 = this.h;
                                if (textView3 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                if (iOptInt12 > 0) {
                                    i13 = this.t;
                                } else if (z2) {
                                    i13 = this.v;
                                } else {
                                    i13 = this.u;
                                }
                                textView3.setTextColor(i13);
                                if (iOptInt12 > 0) {
                                    str2 = "RUN";
                                } else if (z2) {
                                    str2 = "START";
                                } else {
                                    str2 = "IDLE";
                                }
                                view = this.f;
                                if (view != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                if (!a1.b(view.getTag(), str2)) {
                                    view2 = this.f;
                                    if (view2 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    view2.setTag(str2);
                                    view3 = this.f;
                                    if (view3 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    GradientDrawable gradientDrawable111 = new GradientDrawable();
                                    gradientDrawable111.setShape(1);
                                    if (str2.equals("RUN")) {
                                        i19 = this.t;
                                    } else if (str2.equals("START")) {
                                        i19 = this.v;
                                    } else {
                                        i19 = this.s;
                                    }
                                    gradientDrawable111.setColor(i19);
                                    view3.setBackground(gradientDrawable111);
                                }
                                if (i3 > 0) {
                                    textView11 = this.j;
                                    if (textView11 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView11.setTextColor(this.t);
                                    strValueOf = String.valueOf(i3);
                                } else if (i22 > 0) {
                                    sharedPreferences = getSharedPreferences("preview", 0);
                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                    if (i14 == i22) {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    }
                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                    if (iCurrentTimeMillis < 0) {
                                        iCurrentTimeMillis = 0;
                                    }
                                    i15 = 540 - iCurrentTimeMillis;
                                    if (i15 < 0) {
                                        i15 = 0;
                                    }
                                    textView5 = this.j;
                                    if (textView5 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    if (i15 > 0) {
                                        i16 = this.w;
                                    } else {
                                        i16 = this.v;
                                    }
                                    textView5.setTextColor(i16);
                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                } else {
                                    textView4 = this.j;
                                    if (textView4 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView4.setTextColor(this.s);
                                    strValueOf = "0 (Min 09:00)";
                                }
                                textView6 = this.i;
                                if (textView6 != null) {
                                    a1.m("startedValTxt");
                                    throw null;
                                }
                                textView6.setText(String.valueOf(i4));
                                textView7 = this.j;
                                if (textView7 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView7.setText(strValueOf);
                                textView8 = this.k;
                                if (textView8 != null) {
                                    a1.m("groupsValTxt");
                                    throw null;
                                }
                                textView8.setText(String.valueOf(i6));
                                textView9 = this.l;
                                if (textView9 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                StringBuilder sb111 = new StringBuilder();
                                i17 = i12;
                                sb111.append(i17);
                                sb111.append("/");
                                sb111.append(i11);
                                textView9.setText(sb111.toString());
                                textView10 = this.l;
                                if (textView10 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                if (i22 <= 0) {
                                    if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                } else if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                                textView10.setTextColor(i18);
                                if (jSONObjectF != null) {
                                    str3 = str;
                                } else {
                                    str3 = str;
                                }
                                a1.d(str3);
                                zG = g(jSONArray, str3);
                                if (z) {
                                    str4 = "STOPPING";
                                } else if (i22 > 0) {
                                    str4 = "STOP";
                                } else if (zG) {
                                    str4 = "LOCKED";
                                } else {
                                    str4 = "PLAY";
                                }
                                button = this.m;
                                if (button != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                if (a1.b(button.getTag(), str4)) {
                                    button2 = this.m;
                                    if (button2 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button2.setTag(str4);
                                    iHashCode = str4.hashCode();
                                    if (iHashCode != -2044123382) {
                                        if (iHashCode != -1796691852) {
                                            if (iHashCode == 2555906) {
                                                button15 = this.m;
                                                if (button15 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button15.setText("■ Stop");
                                                button16 = this.m;
                                                if (button16 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button16.setBackground(m());
                                                button17 = this.m;
                                                if (button17 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button17.setEnabled(true);
                                                button18 = this.m;
                                                if (button18 != null) {
                                                    button18.setAlpha(1.0f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("STOPPING")) {
                                            button11 = this.m;
                                            if (button11 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button11.setText("Stopping...");
                                            button12 = this.m;
                                            if (button12 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button12.setBackground(m());
                                            button13 = this.m;
                                            if (button13 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button13.setEnabled(false);
                                            button14 = this.m;
                                            if (button14 != null) {
                                                button14.setAlpha(0.65f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("LOCKED")) {
                                        button3 = this.m;
                                        if (button3 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button3.setText("Guild Locked");
                                        button4 = this.m;
                                        if (button4 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button4.setBackground(m());
                                        button5 = this.m;
                                        if (button5 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button5.setEnabled(false);
                                        button6 = this.m;
                                        if (button6 != null) {
                                            button6.setAlpha(0.42f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                    button7 = this.m;
                                    if (button7 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button7.setText("▶ Play");
                                    button8 = this.m;
                                    if (button8 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button8.setBackground(h());
                                    button9 = this.m;
                                    if (button9 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button9.setEnabled(true);
                                    button10 = this.m;
                                    if (button10 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button10.setAlpha(1.0f);
                                }
                            }
                        }
                        jSONArray = jSONArrayOptJSONArray3;
                        i12 = length;
                        if (e6.z(strOptString2)) {
                            strOptString2 = "No Guild";
                        }
                        string = strOptString2;
                        if (jSONObjectF != null) {
                            String strOptString1118 = jSONObjectF.optString("name", "Team " + iOptInt13);
                            a1.f("optString(...)", strOptString1118);
                            string2 = e6.F(strOptString1118).toString();
                            if (e6.z(string2)) {
                                string2 = "Team " + iOptInt13;
                            }
                        } else if (i22 > 0) {
                            string2 = "Team " + i22;
                        } else {
                            string2 = "No Team";
                        }
                        textView = this.g;
                        if (textView != null) {
                            a1.m("guildTxt");
                            throw null;
                        }
                        textView.setText(string);
                        textView2 = this.h;
                        if (textView2 != null) {
                            a1.m("teamTxt");
                            throw null;
                        }
                        textView2.setText(string2);
                        textView3 = this.h;
                        if (textView3 != null) {
                            a1.m("teamTxt");
                            throw null;
                        }
                        if (iOptInt12 > 0) {
                            i13 = this.t;
                        } else if (z2) {
                            i13 = this.v;
                        } else {
                            i13 = this.u;
                        }
                        textView3.setTextColor(i13);
                        if (iOptInt12 > 0) {
                            str2 = "RUN";
                        } else if (z2) {
                            str2 = "START";
                        } else {
                            str2 = "IDLE";
                        }
                        view = this.f;
                        if (view != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        if (!a1.b(view.getTag(), str2)) {
                            view2 = this.f;
                            if (view2 != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            view2.setTag(str2);
                            view3 = this.f;
                            if (view3 != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            GradientDrawable gradientDrawable112 = new GradientDrawable();
                            gradientDrawable112.setShape(1);
                            if (str2.equals("RUN")) {
                                i19 = this.t;
                            } else if (str2.equals("START")) {
                                i19 = this.v;
                            } else {
                                i19 = this.s;
                            }
                            gradientDrawable112.setColor(i19);
                            view3.setBackground(gradientDrawable112);
                        }
                        if (i3 > 0) {
                            textView11 = this.j;
                            if (textView11 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView11.setTextColor(this.t);
                            strValueOf = String.valueOf(i3);
                        } else if (i22 > 0) {
                            sharedPreferences = getSharedPreferences("preview", 0);
                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                            if (i14 == i22) {
                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                            } else {
                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                            }
                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                            if (iCurrentTimeMillis < 0) {
                                iCurrentTimeMillis = 0;
                            }
                            i15 = 540 - iCurrentTimeMillis;
                            if (i15 < 0) {
                                i15 = 0;
                            }
                            textView5 = this.j;
                            if (textView5 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            if (i15 > 0) {
                                i16 = this.w;
                            } else {
                                i16 = this.v;
                            }
                            textView5.setTextColor(i16);
                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                        } else {
                            textView4 = this.j;
                            if (textView4 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView4.setTextColor(this.s);
                            strValueOf = "0 (Min 09:00)";
                        }
                        textView6 = this.i;
                        if (textView6 != null) {
                            a1.m("startedValTxt");
                            throw null;
                        }
                        textView6.setText(String.valueOf(i4));
                        textView7 = this.j;
                        if (textView7 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView7.setText(strValueOf);
                        textView8 = this.k;
                        if (textView8 != null) {
                            a1.m("groupsValTxt");
                            throw null;
                        }
                        textView8.setText(String.valueOf(i6));
                        textView9 = this.l;
                        if (textView9 != null) {
                            a1.m("onlineValTxt");
                            throw null;
                        }
                        StringBuilder sb112 = new StringBuilder();
                        i17 = i12;
                        sb112.append(i17);
                        sb112.append("/");
                        sb112.append(i11);
                        textView9.setText(sb112.toString());
                        textView10 = this.l;
                        if (textView10 != null) {
                            a1.m("onlineValTxt");
                            throw null;
                        }
                        if (i22 <= 0) {
                            if (i17 > 0) {
                                i18 = this.u;
                            } else {
                                i18 = this.s;
                            }
                        } else if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                        textView10.setTextColor(i18);
                        if (jSONObjectF != null) {
                            str3 = str;
                        } else {
                            str3 = str;
                        }
                        a1.d(str3);
                        zG = g(jSONArray, str3);
                        if (z) {
                            str4 = "STOPPING";
                        } else if (i22 > 0) {
                            str4 = "STOP";
                        } else if (zG) {
                            str4 = "LOCKED";
                        } else {
                            str4 = "PLAY";
                        }
                        button = this.m;
                        if (button != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        if (a1.b(button.getTag(), str4)) {
                            button2 = this.m;
                            if (button2 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button2.setTag(str4);
                            iHashCode = str4.hashCode();
                            if (iHashCode != -2044123382) {
                                if (iHashCode != -1796691852) {
                                    if (iHashCode == 2555906) {
                                        button15 = this.m;
                                        if (button15 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button15.setText("■ Stop");
                                        button16 = this.m;
                                        if (button16 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button16.setBackground(m());
                                        button17 = this.m;
                                        if (button17 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button17.setEnabled(true);
                                        button18 = this.m;
                                        if (button18 != null) {
                                            button18.setAlpha(1.0f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                } else if (str4.equals("STOPPING")) {
                                    button11 = this.m;
                                    if (button11 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button11.setText("Stopping...");
                                    button12 = this.m;
                                    if (button12 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button12.setBackground(m());
                                    button13 = this.m;
                                    if (button13 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button13.setEnabled(false);
                                    button14 = this.m;
                                    if (button14 != null) {
                                        button14.setAlpha(0.65f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("LOCKED")) {
                                button3 = this.m;
                                if (button3 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button3.setText("Guild Locked");
                                button4 = this.m;
                                if (button4 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button4.setBackground(m());
                                button5 = this.m;
                                if (button5 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button5.setEnabled(false);
                                button6 = this.m;
                                if (button6 != null) {
                                    button6.setAlpha(0.42f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                            button7 = this.m;
                            if (button7 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button7.setText("▶ Play");
                            button8 = this.m;
                            if (button8 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button8.setBackground(h());
                            button9 = this.m;
                            if (button9 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button9.setEnabled(true);
                            button10 = this.m;
                            if (button10 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button10.setAlpha(1.0f);
                        }
                    }
                    a1.d(jSONObjectOptJSONObject4);
                    if (jSONObjectF != null) {
                        iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                    } else {
                        iOptInt9 = i2;
                    }
                    iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                    i6 = i5;
                    iOptInt4 = iOptInt6;
                    if (z4) {
                        a1.d(jSONObjectOptJSONObject4);
                        if (jSONObjectOptJSONObject4.has("total_bots")) {
                            iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                            if (iOptInt7 < 1) {
                                i21 = 1;
                            } else {
                                i21 = iOptInt7;
                            }
                            if (i22 > 0) {
                                iOptInt8 = i21;
                            } else {
                                iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                            }
                            int i21111119 = i21;
                            length = iOptInt8;
                            i7 = i21111119;
                        } else {
                            length = 4;
                            if (jSONObjectF != null) {
                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    if (length < 1) {
                                        length = 1;
                                    }
                                    if (i22 > 0) {
                                        length2 = jSONArrayOptJSONArray.length();
                                        int i211111110 = length;
                                        i8 = 0;
                                        i9 = 0;
                                        while (i8 < length2) {
                                            int i211111111 = length2;
                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                            JSONArray jSONArray114 = jSONArrayOptJSONArray;
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString = "";
                                            } else {
                                                strOptString = "";
                                            }
                                            switch (strOptString) {
                                                case -1958892973:
                                                    if (strOptString.equals("ONLINE")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case -1608328905:
                                                    if (strOptString.equals("IN_TEAM")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 269844762:
                                                    if (strOptString.equals("SEARCHING")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 1674845707:
                                                    if (strOptString.equals("IN_MATCH")) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 1;
                                                        i9++;
                                                    }
                                                    break;
                                                default:
                                                    i10 = 1;
                                                    break;
                                            }
                                            i8 += i10;
                                            length2 = i211111111;
                                            jSONArrayOptJSONArray = jSONArray114;
                                        }
                                        length = i9;
                                        i7 = i211111110;
                                    }
                                } else if (i22 > 0) {
                                    i7 = 4;
                                    length = 0;
                                }
                                i7 = length;
                            } else if (i22 > 0) {
                                i7 = length;
                            } else {
                                i7 = 4;
                                length = 0;
                            }
                        }
                    } else {
                        length = 4;
                        if (jSONObjectF != null) {
                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                            if (jSONArrayOptJSONArray != null) {
                                length = jSONArrayOptJSONArray.length();
                                if (length < 1) {
                                    length = 1;
                                }
                                if (i22 > 0) {
                                    length2 = jSONArrayOptJSONArray.length();
                                    int i211111112 = length;
                                    i8 = 0;
                                    i9 = 0;
                                    while (i8 < length2) {
                                        int i211111113 = length2;
                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                        JSONArray jSONArray115 = jSONArrayOptJSONArray;
                                        if (jSONObjectOptJSONObject != null) {
                                            strOptString = "";
                                        } else {
                                            strOptString = "";
                                        }
                                        switch (strOptString) {
                                            case -1958892973:
                                                if (strOptString.equals("ONLINE")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case -1608328905:
                                                if (strOptString.equals("IN_TEAM")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case 269844762:
                                                if (strOptString.equals("SEARCHING")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case 1674845707:
                                                if (strOptString.equals("IN_MATCH")) {
                                                    i10 = 1;
                                                } else {
                                                    i10 = 1;
                                                    i9++;
                                                }
                                                break;
                                            default:
                                                i10 = 1;
                                                break;
                                        }
                                        i8 += i10;
                                        length2 = i211111113;
                                        jSONArrayOptJSONArray = jSONArray115;
                                    }
                                    length = i9;
                                    i7 = i211111112;
                                }
                            } else if (i22 > 0) {
                                i7 = 4;
                                length = 0;
                            }
                            i7 = length;
                        } else if (i22 > 0) {
                            i7 = length;
                        } else {
                            i7 = 4;
                            length = 0;
                        }
                    }
                    if (jSONObjectF != null) {
                        if (iOptInt12 > 0) {
                            strOptString2 = jSONObject.optString("running_guild_id", "");
                        } else {
                            strOptString2 = "";
                        }
                        a1.d(strOptString2);
                        if (e6.z(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            if (jSONObjectOptJSONObject4 != null) {
                                strOptString2 = null;
                            } else {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = str;
                            }
                        }
                    } else {
                        if (iOptInt12 > 0) {
                            strOptString2 = jSONObject.optString("running_guild_id", "");
                        } else {
                            strOptString2 = "";
                        }
                        a1.d(strOptString2);
                        if (e6.z(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            if (jSONObjectOptJSONObject4 != null) {
                                strOptString2 = null;
                            } else {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = str;
                            }
                        }
                    }
                    a1.d(strOptString2);
                    i11 = i7;
                    if (!e6.z(strOptString2)) {
                        length3 = jSONArrayOptJSONArray3.length();
                        i12 = length;
                        i20 = 0;
                        while (true) {
                            if (i20 < length3) {
                                int i211111114 = length3;
                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                if (jSONObjectOptJSONObject2 == null) {
                                    jSONArray = jSONArrayOptJSONArray3;
                                } else {
                                    jSONArray = jSONArrayOptJSONArray3;
                                    if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                        String strOptString1119 = jSONObjectOptJSONObject2.optString("name", "");
                                        a1.f("optString(...)", strOptString1119);
                                        string = e6.F(strOptString1119).toString();
                                        if (string.length() > 0) {
                                        }
                                    }
                                }
                                i20++;
                                length3 = i211111114;
                                jSONArrayOptJSONArray3 = jSONArray;
                            } else {
                                jSONArray = jSONArrayOptJSONArray3;
                            }
                            if (jSONObjectF != null) {
                                String strOptString11110 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                a1.f("optString(...)", strOptString11110);
                                string2 = e6.F(strOptString11110).toString();
                                if (e6.z(string2)) {
                                    string2 = "Team " + iOptInt13;
                                }
                            } else if (i22 > 0) {
                                string2 = "Team " + i22;
                            } else {
                                string2 = "No Team";
                            }
                            textView = this.g;
                            if (textView != null) {
                                a1.m("guildTxt");
                                throw null;
                            }
                            textView.setText(string);
                            textView2 = this.h;
                            if (textView2 != null) {
                                a1.m("teamTxt");
                                throw null;
                            }
                            textView2.setText(string2);
                            textView3 = this.h;
                            if (textView3 != null) {
                                a1.m("teamTxt");
                                throw null;
                            }
                            if (iOptInt12 > 0) {
                                i13 = this.t;
                            } else if (z2) {
                                i13 = this.v;
                            } else {
                                i13 = this.u;
                            }
                            textView3.setTextColor(i13);
                            if (iOptInt12 > 0) {
                                str2 = "RUN";
                            } else if (z2) {
                                str2 = "START";
                            } else {
                                str2 = "IDLE";
                            }
                            view = this.f;
                            if (view != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            if (!a1.b(view.getTag(), str2)) {
                                view2 = this.f;
                                if (view2 != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                view2.setTag(str2);
                                view3 = this.f;
                                if (view3 != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                GradientDrawable gradientDrawable113 = new GradientDrawable();
                                gradientDrawable113.setShape(1);
                                if (str2.equals("RUN")) {
                                    i19 = this.t;
                                } else if (str2.equals("START")) {
                                    i19 = this.v;
                                } else {
                                    i19 = this.s;
                                }
                                gradientDrawable113.setColor(i19);
                                view3.setBackground(gradientDrawable113);
                            }
                            if (i3 > 0) {
                                textView11 = this.j;
                                if (textView11 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView11.setTextColor(this.t);
                                strValueOf = String.valueOf(i3);
                            } else if (i22 > 0) {
                                sharedPreferences = getSharedPreferences("preview", 0);
                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                if (i14 == i22) {
                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                } else {
                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                }
                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                if (iCurrentTimeMillis < 0) {
                                    iCurrentTimeMillis = 0;
                                }
                                i15 = 540 - iCurrentTimeMillis;
                                if (i15 < 0) {
                                    i15 = 0;
                                }
                                textView5 = this.j;
                                if (textView5 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                if (i15 > 0) {
                                    i16 = this.w;
                                } else {
                                    i16 = this.v;
                                }
                                textView5.setTextColor(i16);
                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                            } else {
                                textView4 = this.j;
                                if (textView4 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView4.setTextColor(this.s);
                                strValueOf = "0 (Min 09:00)";
                            }
                            textView6 = this.i;
                            if (textView6 != null) {
                                a1.m("startedValTxt");
                                throw null;
                            }
                            textView6.setText(String.valueOf(i4));
                            textView7 = this.j;
                            if (textView7 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView7.setText(strValueOf);
                            textView8 = this.k;
                            if (textView8 != null) {
                                a1.m("groupsValTxt");
                                throw null;
                            }
                            textView8.setText(String.valueOf(i6));
                            textView9 = this.l;
                            if (textView9 != null) {
                                a1.m("onlineValTxt");
                                throw null;
                            }
                            StringBuilder sb113 = new StringBuilder();
                            i17 = i12;
                            sb113.append(i17);
                            sb113.append("/");
                            sb113.append(i11);
                            textView9.setText(sb113.toString());
                            textView10 = this.l;
                            if (textView10 != null) {
                                a1.m("onlineValTxt");
                                throw null;
                            }
                            if (i22 <= 0) {
                                if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                            } else if (i17 > 0) {
                                i18 = this.u;
                            } else {
                                i18 = this.s;
                            }
                            textView10.setTextColor(i18);
                            if (jSONObjectF != null) {
                                str3 = str;
                            } else {
                                str3 = str;
                            }
                            a1.d(str3);
                            zG = g(jSONArray, str3);
                            if (z) {
                                str4 = "STOPPING";
                            } else if (i22 > 0) {
                                str4 = "STOP";
                            } else if (zG) {
                                str4 = "LOCKED";
                            } else {
                                str4 = "PLAY";
                            }
                            button = this.m;
                            if (button != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            if (a1.b(button.getTag(), str4)) {
                                button2 = this.m;
                                if (button2 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button2.setTag(str4);
                                iHashCode = str4.hashCode();
                                if (iHashCode != -2044123382) {
                                    if (iHashCode != -1796691852) {
                                        if (iHashCode == 2555906) {
                                            button15 = this.m;
                                            if (button15 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button15.setText("■ Stop");
                                            button16 = this.m;
                                            if (button16 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button16.setBackground(m());
                                            button17 = this.m;
                                            if (button17 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button17.setEnabled(true);
                                            button18 = this.m;
                                            if (button18 != null) {
                                                button18.setAlpha(1.0f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("STOPPING")) {
                                        button11 = this.m;
                                        if (button11 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button11.setText("Stopping...");
                                        button12 = this.m;
                                        if (button12 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button12.setBackground(m());
                                        button13 = this.m;
                                        if (button13 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button13.setEnabled(false);
                                        button14 = this.m;
                                        if (button14 != null) {
                                            button14.setAlpha(0.65f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                } else if (str4.equals("LOCKED")) {
                                    button3 = this.m;
                                    if (button3 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button3.setText("Guild Locked");
                                    button4 = this.m;
                                    if (button4 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button4.setBackground(m());
                                    button5 = this.m;
                                    if (button5 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button5.setEnabled(false);
                                    button6 = this.m;
                                    if (button6 != null) {
                                        button6.setAlpha(0.42f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                                button7 = this.m;
                                if (button7 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button7.setText("▶ Play");
                                button8 = this.m;
                                if (button8 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button8.setBackground(h());
                                button9 = this.m;
                                if (button9 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button9.setEnabled(true);
                                button10 = this.m;
                                if (button10 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button10.setAlpha(1.0f);
                            }
                        }
                    }
                    jSONArray = jSONArrayOptJSONArray3;
                    i12 = length;
                    if (e6.z(strOptString2)) {
                        strOptString2 = "No Guild";
                    }
                    string = strOptString2;
                    if (jSONObjectF != null) {
                        String strOptString11111 = jSONObjectF.optString("name", "Team " + iOptInt13);
                        a1.f("optString(...)", strOptString11111);
                        string2 = e6.F(strOptString11111).toString();
                        if (e6.z(string2)) {
                            string2 = "Team " + iOptInt13;
                        }
                    } else if (i22 > 0) {
                        string2 = "Team " + i22;
                    } else {
                        string2 = "No Team";
                    }
                    textView = this.g;
                    if (textView != null) {
                        a1.m("guildTxt");
                        throw null;
                    }
                    textView.setText(string);
                    textView2 = this.h;
                    if (textView2 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    textView2.setText(string2);
                    textView3 = this.h;
                    if (textView3 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    if (iOptInt12 > 0) {
                        i13 = this.t;
                    } else if (z2) {
                        i13 = this.v;
                    } else {
                        i13 = this.u;
                    }
                    textView3.setTextColor(i13);
                    if (iOptInt12 > 0) {
                        str2 = "RUN";
                    } else if (z2) {
                        str2 = "START";
                    } else {
                        str2 = "IDLE";
                    }
                    view = this.f;
                    if (view != null) {
                        a1.m("statusDot");
                        throw null;
                    }
                    if (!a1.b(view.getTag(), str2)) {
                        view2 = this.f;
                        if (view2 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        view2.setTag(str2);
                        view3 = this.f;
                        if (view3 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        GradientDrawable gradientDrawable114 = new GradientDrawable();
                        gradientDrawable114.setShape(1);
                        if (str2.equals("RUN")) {
                            i19 = this.t;
                        } else if (str2.equals("START")) {
                            i19 = this.v;
                        } else {
                            i19 = this.s;
                        }
                        gradientDrawable114.setColor(i19);
                        view3.setBackground(gradientDrawable114);
                    }
                    if (i3 > 0) {
                        textView11 = this.j;
                        if (textView11 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView11.setTextColor(this.t);
                        strValueOf = String.valueOf(i3);
                    } else if (i22 > 0) {
                        sharedPreferences = getSharedPreferences("preview", 0);
                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                        if (i14 == i22) {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        } else {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        }
                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                        if (iCurrentTimeMillis < 0) {
                            iCurrentTimeMillis = 0;
                        }
                        i15 = 540 - iCurrentTimeMillis;
                        if (i15 < 0) {
                            i15 = 0;
                        }
                        textView5 = this.j;
                        if (textView5 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        if (i15 > 0) {
                            i16 = this.w;
                        } else {
                            i16 = this.v;
                        }
                        textView5.setTextColor(i16);
                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                    } else {
                        textView4 = this.j;
                        if (textView4 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView4.setTextColor(this.s);
                        strValueOf = "0 (Min 09:00)";
                    }
                    textView6 = this.i;
                    if (textView6 != null) {
                        a1.m("startedValTxt");
                        throw null;
                    }
                    textView6.setText(String.valueOf(i4));
                    textView7 = this.j;
                    if (textView7 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    textView7.setText(strValueOf);
                    textView8 = this.k;
                    if (textView8 != null) {
                        a1.m("groupsValTxt");
                        throw null;
                    }
                    textView8.setText(String.valueOf(i6));
                    textView9 = this.l;
                    if (textView9 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    StringBuilder sb114 = new StringBuilder();
                    i17 = i12;
                    sb114.append(i17);
                    sb114.append("/");
                    sb114.append(i11);
                    textView9.setText(sb114.toString());
                    textView10 = this.l;
                    if (textView10 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    if (i22 <= 0) {
                        if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                    } else if (i17 > 0) {
                        i18 = this.u;
                    } else {
                        i18 = this.s;
                    }
                    textView10.setTextColor(i18);
                    if (jSONObjectF != null) {
                        str3 = str;
                    } else {
                        str3 = str;
                    }
                    a1.d(str3);
                    zG = g(jSONArray, str3);
                    if (z) {
                        str4 = "STOPPING";
                    } else if (i22 > 0) {
                        str4 = "STOP";
                    } else if (zG) {
                        str4 = "LOCKED";
                    } else {
                        str4 = "PLAY";
                    }
                    button = this.m;
                    if (button != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    if (a1.b(button.getTag(), str4)) {
                        button2 = this.m;
                        if (button2 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button2.setTag(str4);
                        iHashCode = str4.hashCode();
                        if (iHashCode != -2044123382) {
                            if (iHashCode != -1796691852) {
                                if (iHashCode == 2555906) {
                                    button15 = this.m;
                                    if (button15 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button15.setText("■ Stop");
                                    button16 = this.m;
                                    if (button16 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button16.setBackground(m());
                                    button17 = this.m;
                                    if (button17 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button17.setEnabled(true);
                                    button18 = this.m;
                                    if (button18 != null) {
                                        button18.setAlpha(1.0f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("STOPPING")) {
                                button11 = this.m;
                                if (button11 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button11.setText("Stopping...");
                                button12 = this.m;
                                if (button12 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button12.setBackground(m());
                                button13 = this.m;
                                if (button13 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button13.setEnabled(false);
                                button14 = this.m;
                                if (button14 != null) {
                                    button14.setAlpha(0.65f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                        } else if (str4.equals("LOCKED")) {
                            button3 = this.m;
                            if (button3 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button3.setText("Guild Locked");
                            button4 = this.m;
                            if (button4 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button4.setBackground(m());
                            button5 = this.m;
                            if (button5 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button5.setEnabled(false);
                            button6 = this.m;
                            if (button6 != null) {
                                button6.setAlpha(0.42f);
                                return;
                            } else {
                                a1.m("toggleBtn");
                                throw null;
                            }
                        }
                        button7 = this.m;
                        if (button7 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button7.setText("▶ Play");
                        button8 = this.m;
                        if (button8 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button8.setBackground(h());
                        button9 = this.m;
                        if (button9 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button9.setEnabled(true);
                        button10 = this.m;
                        if (button10 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button10.setAlpha(1.0f);
                    }
                }
                iOptInt2 = jSONObjectOptJSONObject4.optInt("match_complete", 0);
            }
        }
        i3 = iOptInt2;
        if (z4) {
            a1.d(jSONObjectOptJSONObject4);
            i4 = i;
            int iOptInt110 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
            if (jSONObjectF != null) {
                iOptInt10 = jSONObjectF.optInt("groups_created", i2);
            } else {
                iOptInt10 = i2;
            }
            iOptInt3 = Math.max(iOptInt110, iOptInt10);
        } else {
            i4 = i;
            if (jSONObjectF != null) {
                iOptInt3 = jSONObjectF.optInt("groups_created", i2);
            } else {
                if (jSONObjectOptJSONObject4 != null) {
                    if (jSONObjectOptJSONObject3 != null) {
                        iOptInt3 = jSONObjectOptJSONObject3.optInt("groups_created", i2);
                    } else {
                        i5 = i2;
                    }
                    if (z4) {
                        if (jSONObjectF != null) {
                            iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
                        } else {
                            i6 = i5;
                            if (jSONObjectOptJSONObject4 != null) {
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                                } else {
                                    iOptInt5 = 0;
                                }
                                iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                                iOptInt4 = iOptInt6;
                            } else if (jSONObjectOptJSONObject3 != null) {
                                iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                            } else {
                                iOptInt4 = 0;
                            }
                        }
                        if (z4) {
                            a1.d(jSONObjectOptJSONObject4);
                            if (jSONObjectOptJSONObject4.has("total_bots")) {
                                iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                                if (iOptInt7 < 1) {
                                    i21 = 1;
                                } else {
                                    i21 = iOptInt7;
                                }
                                if (i22 > 0) {
                                    iOptInt8 = i21;
                                } else {
                                    iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                                }
                                int i211111115 = i21;
                                length = iOptInt8;
                                i7 = i211111115;
                            } else {
                                length = 4;
                                if (jSONObjectF != null) {
                                    jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                    if (jSONArrayOptJSONArray != null) {
                                        length = jSONArrayOptJSONArray.length();
                                        if (length < 1) {
                                            length = 1;
                                        }
                                        if (i22 > 0) {
                                            length2 = jSONArrayOptJSONArray.length();
                                            int i211111116 = length;
                                            i8 = 0;
                                            i9 = 0;
                                            while (i8 < length2) {
                                                int i211111117 = length2;
                                                jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                                JSONArray jSONArray116 = jSONArrayOptJSONArray;
                                                if (jSONObjectOptJSONObject != null) {
                                                    strOptString = "";
                                                } else {
                                                    strOptString = "";
                                                }
                                                switch (strOptString) {
                                                    case -1958892973:
                                                        if (strOptString.equals("ONLINE")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case -1608328905:
                                                        if (strOptString.equals("IN_TEAM")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case 269844762:
                                                        if (strOptString.equals("SEARCHING")) {
                                                            i10 = 1;
                                                            i9++;
                                                        } else {
                                                            i10 = 1;
                                                        }
                                                        break;
                                                    case 1674845707:
                                                        if (strOptString.equals("IN_MATCH")) {
                                                            i10 = 1;
                                                        } else {
                                                            i10 = 1;
                                                            i9++;
                                                        }
                                                        break;
                                                    default:
                                                        i10 = 1;
                                                        break;
                                                }
                                                i8 += i10;
                                                length2 = i211111117;
                                                jSONArrayOptJSONArray = jSONArray116;
                                            }
                                            length = i9;
                                            i7 = i211111116;
                                        }
                                    } else if (i22 > 0) {
                                        i7 = 4;
                                        length = 0;
                                    }
                                    i7 = length;
                                } else if (i22 > 0) {
                                    i7 = length;
                                } else {
                                    i7 = 4;
                                    length = 0;
                                }
                            }
                        } else {
                            length = 4;
                            if (jSONObjectF != null) {
                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    if (length < 1) {
                                        length = 1;
                                    }
                                    if (i22 > 0) {
                                        length2 = jSONArrayOptJSONArray.length();
                                        int i211111118 = length;
                                        i8 = 0;
                                        i9 = 0;
                                        while (i8 < length2) {
                                            int i211111119 = length2;
                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                            JSONArray jSONArray117 = jSONArrayOptJSONArray;
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString = "";
                                            } else {
                                                strOptString = "";
                                            }
                                            switch (strOptString) {
                                                case -1958892973:
                                                    if (strOptString.equals("ONLINE")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case -1608328905:
                                                    if (strOptString.equals("IN_TEAM")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 269844762:
                                                    if (strOptString.equals("SEARCHING")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 1674845707:
                                                    if (strOptString.equals("IN_MATCH")) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 1;
                                                        i9++;
                                                    }
                                                    break;
                                                default:
                                                    i10 = 1;
                                                    break;
                                            }
                                            i8 += i10;
                                            length2 = i211111119;
                                            jSONArrayOptJSONArray = jSONArray117;
                                        }
                                        length = i9;
                                        i7 = i211111118;
                                    }
                                } else if (i22 > 0) {
                                    i7 = 4;
                                    length = 0;
                                }
                                i7 = length;
                            } else if (i22 > 0) {
                                i7 = length;
                            } else {
                                i7 = 4;
                                length = 0;
                            }
                        }
                        if (jSONObjectF != null) {
                            if (iOptInt12 > 0) {
                                strOptString2 = jSONObject.optString("running_guild_id", "");
                            } else {
                                strOptString2 = "";
                            }
                            a1.d(strOptString2);
                            if (e6.z(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                if (jSONObjectOptJSONObject4 != null) {
                                    strOptString2 = null;
                                } else {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = str;
                                }
                            }
                        } else {
                            if (iOptInt12 > 0) {
                                strOptString2 = jSONObject.optString("running_guild_id", "");
                            } else {
                                strOptString2 = "";
                            }
                            a1.d(strOptString2);
                            if (e6.z(strOptString2)) {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                if (jSONObjectOptJSONObject4 != null) {
                                    strOptString2 = null;
                                } else {
                                    strOptString2 = null;
                                }
                                if (strOptString2 == null) {
                                    strOptString2 = str;
                                }
                            }
                        }
                        a1.d(strOptString2);
                        i11 = i7;
                        if (!e6.z(strOptString2)) {
                            length3 = jSONArrayOptJSONArray3.length();
                            i12 = length;
                            i20 = 0;
                            while (true) {
                                if (i20 < length3) {
                                    int i2111111110 = length3;
                                    jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                    if (jSONObjectOptJSONObject2 == null) {
                                        jSONArray = jSONArrayOptJSONArray3;
                                    } else {
                                        jSONArray = jSONArrayOptJSONArray3;
                                        if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                            String strOptString11112 = jSONObjectOptJSONObject2.optString("name", "");
                                            a1.f("optString(...)", strOptString11112);
                                            string = e6.F(strOptString11112).toString();
                                            if (string.length() > 0) {
                                            }
                                        }
                                    }
                                    i20++;
                                    length3 = i2111111110;
                                    jSONArrayOptJSONArray3 = jSONArray;
                                } else {
                                    jSONArray = jSONArrayOptJSONArray3;
                                }
                                if (jSONObjectF != null) {
                                    String strOptString11113 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                    a1.f("optString(...)", strOptString11113);
                                    string2 = e6.F(strOptString11113).toString();
                                    if (e6.z(string2)) {
                                        string2 = "Team " + iOptInt13;
                                    }
                                } else if (i22 > 0) {
                                    string2 = "Team " + i22;
                                } else {
                                    string2 = "No Team";
                                }
                                textView = this.g;
                                if (textView != null) {
                                    a1.m("guildTxt");
                                    throw null;
                                }
                                textView.setText(string);
                                textView2 = this.h;
                                if (textView2 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                textView2.setText(string2);
                                textView3 = this.h;
                                if (textView3 != null) {
                                    a1.m("teamTxt");
                                    throw null;
                                }
                                if (iOptInt12 > 0) {
                                    i13 = this.t;
                                } else if (z2) {
                                    i13 = this.v;
                                } else {
                                    i13 = this.u;
                                }
                                textView3.setTextColor(i13);
                                if (iOptInt12 > 0) {
                                    str2 = "RUN";
                                } else if (z2) {
                                    str2 = "START";
                                } else {
                                    str2 = "IDLE";
                                }
                                view = this.f;
                                if (view != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                if (!a1.b(view.getTag(), str2)) {
                                    view2 = this.f;
                                    if (view2 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    view2.setTag(str2);
                                    view3 = this.f;
                                    if (view3 != null) {
                                        a1.m("statusDot");
                                        throw null;
                                    }
                                    GradientDrawable gradientDrawable115 = new GradientDrawable();
                                    gradientDrawable115.setShape(1);
                                    if (str2.equals("RUN")) {
                                        i19 = this.t;
                                    } else if (str2.equals("START")) {
                                        i19 = this.v;
                                    } else {
                                        i19 = this.s;
                                    }
                                    gradientDrawable115.setColor(i19);
                                    view3.setBackground(gradientDrawable115);
                                }
                                if (i3 > 0) {
                                    textView11 = this.j;
                                    if (textView11 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView11.setTextColor(this.t);
                                    strValueOf = String.valueOf(i3);
                                } else if (i22 > 0) {
                                    sharedPreferences = getSharedPreferences("preview", 0);
                                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                    if (i14 == i22) {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    } else {
                                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                    }
                                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                    if (iCurrentTimeMillis < 0) {
                                        iCurrentTimeMillis = 0;
                                    }
                                    i15 = 540 - iCurrentTimeMillis;
                                    if (i15 < 0) {
                                        i15 = 0;
                                    }
                                    textView5 = this.j;
                                    if (textView5 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    if (i15 > 0) {
                                        i16 = this.w;
                                    } else {
                                        i16 = this.v;
                                    }
                                    textView5.setTextColor(i16);
                                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                                } else {
                                    textView4 = this.j;
                                    if (textView4 != null) {
                                        a1.m("completedValTxt");
                                        throw null;
                                    }
                                    textView4.setTextColor(this.s);
                                    strValueOf = "0 (Min 09:00)";
                                }
                                textView6 = this.i;
                                if (textView6 != null) {
                                    a1.m("startedValTxt");
                                    throw null;
                                }
                                textView6.setText(String.valueOf(i4));
                                textView7 = this.j;
                                if (textView7 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView7.setText(strValueOf);
                                textView8 = this.k;
                                if (textView8 != null) {
                                    a1.m("groupsValTxt");
                                    throw null;
                                }
                                textView8.setText(String.valueOf(i6));
                                textView9 = this.l;
                                if (textView9 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                StringBuilder sb115 = new StringBuilder();
                                i17 = i12;
                                sb115.append(i17);
                                sb115.append("/");
                                sb115.append(i11);
                                textView9.setText(sb115.toString());
                                textView10 = this.l;
                                if (textView10 != null) {
                                    a1.m("onlineValTxt");
                                    throw null;
                                }
                                if (i22 <= 0) {
                                    if (i17 > 0) {
                                        i18 = this.u;
                                    } else {
                                        i18 = this.s;
                                    }
                                } else if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                                textView10.setTextColor(i18);
                                if (jSONObjectF != null) {
                                    str3 = str;
                                } else {
                                    str3 = str;
                                }
                                a1.d(str3);
                                zG = g(jSONArray, str3);
                                if (z) {
                                    str4 = "STOPPING";
                                } else if (i22 > 0) {
                                    str4 = "STOP";
                                } else if (zG) {
                                    str4 = "LOCKED";
                                } else {
                                    str4 = "PLAY";
                                }
                                button = this.m;
                                if (button != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                if (a1.b(button.getTag(), str4)) {
                                    button2 = this.m;
                                    if (button2 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button2.setTag(str4);
                                    iHashCode = str4.hashCode();
                                    if (iHashCode != -2044123382) {
                                        if (iHashCode != -1796691852) {
                                            if (iHashCode == 2555906) {
                                                button15 = this.m;
                                                if (button15 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button15.setText("■ Stop");
                                                button16 = this.m;
                                                if (button16 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button16.setBackground(m());
                                                button17 = this.m;
                                                if (button17 != null) {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                                button17.setEnabled(true);
                                                button18 = this.m;
                                                if (button18 != null) {
                                                    button18.setAlpha(1.0f);
                                                    return;
                                                } else {
                                                    a1.m("toggleBtn");
                                                    throw null;
                                                }
                                            }
                                        } else if (str4.equals("STOPPING")) {
                                            button11 = this.m;
                                            if (button11 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button11.setText("Stopping...");
                                            button12 = this.m;
                                            if (button12 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button12.setBackground(m());
                                            button13 = this.m;
                                            if (button13 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button13.setEnabled(false);
                                            button14 = this.m;
                                            if (button14 != null) {
                                                button14.setAlpha(0.65f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("LOCKED")) {
                                        button3 = this.m;
                                        if (button3 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button3.setText("Guild Locked");
                                        button4 = this.m;
                                        if (button4 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button4.setBackground(m());
                                        button5 = this.m;
                                        if (button5 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button5.setEnabled(false);
                                        button6 = this.m;
                                        if (button6 != null) {
                                            button6.setAlpha(0.42f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                    button7 = this.m;
                                    if (button7 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button7.setText("▶ Play");
                                    button8 = this.m;
                                    if (button8 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button8.setBackground(h());
                                    button9 = this.m;
                                    if (button9 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button9.setEnabled(true);
                                    button10 = this.m;
                                    if (button10 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button10.setAlpha(1.0f);
                                }
                            }
                        }
                        jSONArray = jSONArrayOptJSONArray3;
                        i12 = length;
                        if (e6.z(strOptString2)) {
                            strOptString2 = "No Guild";
                        }
                        string = strOptString2;
                        if (jSONObjectF != null) {
                            String strOptString11114 = jSONObjectF.optString("name", "Team " + iOptInt13);
                            a1.f("optString(...)", strOptString11114);
                            string2 = e6.F(strOptString11114).toString();
                            if (e6.z(string2)) {
                                string2 = "Team " + iOptInt13;
                            }
                        } else if (i22 > 0) {
                            string2 = "Team " + i22;
                        } else {
                            string2 = "No Team";
                        }
                        textView = this.g;
                        if (textView != null) {
                            a1.m("guildTxt");
                            throw null;
                        }
                        textView.setText(string);
                        textView2 = this.h;
                        if (textView2 != null) {
                            a1.m("teamTxt");
                            throw null;
                        }
                        textView2.setText(string2);
                        textView3 = this.h;
                        if (textView3 != null) {
                            a1.m("teamTxt");
                            throw null;
                        }
                        if (iOptInt12 > 0) {
                            i13 = this.t;
                        } else if (z2) {
                            i13 = this.v;
                        } else {
                            i13 = this.u;
                        }
                        textView3.setTextColor(i13);
                        if (iOptInt12 > 0) {
                            str2 = "RUN";
                        } else if (z2) {
                            str2 = "START";
                        } else {
                            str2 = "IDLE";
                        }
                        view = this.f;
                        if (view != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        if (!a1.b(view.getTag(), str2)) {
                            view2 = this.f;
                            if (view2 != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            view2.setTag(str2);
                            view3 = this.f;
                            if (view3 != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            GradientDrawable gradientDrawable116 = new GradientDrawable();
                            gradientDrawable116.setShape(1);
                            if (str2.equals("RUN")) {
                                i19 = this.t;
                            } else if (str2.equals("START")) {
                                i19 = this.v;
                            } else {
                                i19 = this.s;
                            }
                            gradientDrawable116.setColor(i19);
                            view3.setBackground(gradientDrawable116);
                        }
                        if (i3 > 0) {
                            textView11 = this.j;
                            if (textView11 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView11.setTextColor(this.t);
                            strValueOf = String.valueOf(i3);
                        } else if (i22 > 0) {
                            sharedPreferences = getSharedPreferences("preview", 0);
                            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                            if (i14 == i22) {
                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                            } else {
                                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                            }
                            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                            if (iCurrentTimeMillis < 0) {
                                iCurrentTimeMillis = 0;
                            }
                            i15 = 540 - iCurrentTimeMillis;
                            if (i15 < 0) {
                                i15 = 0;
                            }
                            textView5 = this.j;
                            if (textView5 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            if (i15 > 0) {
                                i16 = this.w;
                            } else {
                                i16 = this.v;
                            }
                            textView5.setTextColor(i16);
                            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                        } else {
                            textView4 = this.j;
                            if (textView4 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView4.setTextColor(this.s);
                            strValueOf = "0 (Min 09:00)";
                        }
                        textView6 = this.i;
                        if (textView6 != null) {
                            a1.m("startedValTxt");
                            throw null;
                        }
                        textView6.setText(String.valueOf(i4));
                        textView7 = this.j;
                        if (textView7 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView7.setText(strValueOf);
                        textView8 = this.k;
                        if (textView8 != null) {
                            a1.m("groupsValTxt");
                            throw null;
                        }
                        textView8.setText(String.valueOf(i6));
                        textView9 = this.l;
                        if (textView9 != null) {
                            a1.m("onlineValTxt");
                            throw null;
                        }
                        StringBuilder sb116 = new StringBuilder();
                        i17 = i12;
                        sb116.append(i17);
                        sb116.append("/");
                        sb116.append(i11);
                        textView9.setText(sb116.toString());
                        textView10 = this.l;
                        if (textView10 != null) {
                            a1.m("onlineValTxt");
                            throw null;
                        }
                        if (i22 <= 0) {
                            if (i17 > 0) {
                                i18 = this.u;
                            } else {
                                i18 = this.s;
                            }
                        } else if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                        textView10.setTextColor(i18);
                        if (jSONObjectF != null) {
                            str3 = str;
                        } else {
                            str3 = str;
                        }
                        a1.d(str3);
                        zG = g(jSONArray, str3);
                        if (z) {
                            str4 = "STOPPING";
                        } else if (i22 > 0) {
                            str4 = "STOP";
                        } else if (zG) {
                            str4 = "LOCKED";
                        } else {
                            str4 = "PLAY";
                        }
                        button = this.m;
                        if (button != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        if (a1.b(button.getTag(), str4)) {
                            button2 = this.m;
                            if (button2 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button2.setTag(str4);
                            iHashCode = str4.hashCode();
                            if (iHashCode != -2044123382) {
                                if (iHashCode != -1796691852) {
                                    if (iHashCode == 2555906) {
                                        button15 = this.m;
                                        if (button15 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button15.setText("■ Stop");
                                        button16 = this.m;
                                        if (button16 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button16.setBackground(m());
                                        button17 = this.m;
                                        if (button17 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button17.setEnabled(true);
                                        button18 = this.m;
                                        if (button18 != null) {
                                            button18.setAlpha(1.0f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                } else if (str4.equals("STOPPING")) {
                                    button11 = this.m;
                                    if (button11 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button11.setText("Stopping...");
                                    button12 = this.m;
                                    if (button12 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button12.setBackground(m());
                                    button13 = this.m;
                                    if (button13 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button13.setEnabled(false);
                                    button14 = this.m;
                                    if (button14 != null) {
                                        button14.setAlpha(0.65f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("LOCKED")) {
                                button3 = this.m;
                                if (button3 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button3.setText("Guild Locked");
                                button4 = this.m;
                                if (button4 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button4.setBackground(m());
                                button5 = this.m;
                                if (button5 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button5.setEnabled(false);
                                button6 = this.m;
                                if (button6 != null) {
                                    button6.setAlpha(0.42f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                            button7 = this.m;
                            if (button7 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button7.setText("▶ Play");
                            button8 = this.m;
                            if (button8 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button8.setBackground(h());
                            button9 = this.m;
                            if (button9 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button9.setEnabled(true);
                            button10 = this.m;
                            if (button10 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button10.setAlpha(1.0f);
                        }
                    }
                    a1.d(jSONObjectOptJSONObject4);
                    if (jSONObjectF != null) {
                        iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
                    } else {
                        iOptInt9 = i2;
                    }
                    iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
                    i6 = i5;
                    iOptInt4 = iOptInt6;
                    if (z4) {
                        a1.d(jSONObjectOptJSONObject4);
                        if (jSONObjectOptJSONObject4.has("total_bots")) {
                            iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                            if (iOptInt7 < 1) {
                                i21 = 1;
                            } else {
                                i21 = iOptInt7;
                            }
                            if (i22 > 0) {
                                iOptInt8 = i21;
                            } else {
                                iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                            }
                            int i2111111111 = i21;
                            length = iOptInt8;
                            i7 = i2111111111;
                        } else {
                            length = 4;
                            if (jSONObjectF != null) {
                                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                                if (jSONArrayOptJSONArray != null) {
                                    length = jSONArrayOptJSONArray.length();
                                    if (length < 1) {
                                        length = 1;
                                    }
                                    if (i22 > 0) {
                                        length2 = jSONArrayOptJSONArray.length();
                                        int i2111111112 = length;
                                        i8 = 0;
                                        i9 = 0;
                                        while (i8 < length2) {
                                            int i2111111113 = length2;
                                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                            JSONArray jSONArray118 = jSONArrayOptJSONArray;
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString = "";
                                            } else {
                                                strOptString = "";
                                            }
                                            switch (strOptString) {
                                                case -1958892973:
                                                    if (strOptString.equals("ONLINE")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case -1608328905:
                                                    if (strOptString.equals("IN_TEAM")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 269844762:
                                                    if (strOptString.equals("SEARCHING")) {
                                                        i10 = 1;
                                                        i9++;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                    break;
                                                case 1674845707:
                                                    if (strOptString.equals("IN_MATCH")) {
                                                        i10 = 1;
                                                    } else {
                                                        i10 = 1;
                                                        i9++;
                                                    }
                                                    break;
                                                default:
                                                    i10 = 1;
                                                    break;
                                            }
                                            i8 += i10;
                                            length2 = i2111111113;
                                            jSONArrayOptJSONArray = jSONArray118;
                                        }
                                        length = i9;
                                        i7 = i2111111112;
                                    }
                                } else if (i22 > 0) {
                                    i7 = 4;
                                    length = 0;
                                }
                                i7 = length;
                            } else if (i22 > 0) {
                                i7 = length;
                            } else {
                                i7 = 4;
                                length = 0;
                            }
                        }
                    } else {
                        length = 4;
                        if (jSONObjectF != null) {
                            jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                            if (jSONArrayOptJSONArray != null) {
                                length = jSONArrayOptJSONArray.length();
                                if (length < 1) {
                                    length = 1;
                                }
                                if (i22 > 0) {
                                    length2 = jSONArrayOptJSONArray.length();
                                    int i2111111114 = length;
                                    i8 = 0;
                                    i9 = 0;
                                    while (i8 < length2) {
                                        int i2111111115 = length2;
                                        jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                        JSONArray jSONArray119 = jSONArrayOptJSONArray;
                                        if (jSONObjectOptJSONObject != null) {
                                            strOptString = "";
                                        } else {
                                            strOptString = "";
                                        }
                                        switch (strOptString) {
                                            case -1958892973:
                                                if (strOptString.equals("ONLINE")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case -1608328905:
                                                if (strOptString.equals("IN_TEAM")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case 269844762:
                                                if (strOptString.equals("SEARCHING")) {
                                                    i10 = 1;
                                                    i9++;
                                                } else {
                                                    i10 = 1;
                                                }
                                                break;
                                            case 1674845707:
                                                if (strOptString.equals("IN_MATCH")) {
                                                    i10 = 1;
                                                } else {
                                                    i10 = 1;
                                                    i9++;
                                                }
                                                break;
                                            default:
                                                i10 = 1;
                                                break;
                                        }
                                        i8 += i10;
                                        length2 = i2111111115;
                                        jSONArrayOptJSONArray = jSONArray119;
                                    }
                                    length = i9;
                                    i7 = i2111111114;
                                }
                            } else if (i22 > 0) {
                                i7 = 4;
                                length = 0;
                            }
                            i7 = length;
                        } else if (i22 > 0) {
                            i7 = length;
                        } else {
                            i7 = 4;
                            length = 0;
                        }
                    }
                    if (jSONObjectF != null) {
                        if (iOptInt12 > 0) {
                            strOptString2 = jSONObject.optString("running_guild_id", "");
                        } else {
                            strOptString2 = "";
                        }
                        a1.d(strOptString2);
                        if (e6.z(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            if (jSONObjectOptJSONObject4 != null) {
                                strOptString2 = null;
                            } else {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = str;
                            }
                        }
                    } else {
                        if (iOptInt12 > 0) {
                            strOptString2 = jSONObject.optString("running_guild_id", "");
                        } else {
                            strOptString2 = "";
                        }
                        a1.d(strOptString2);
                        if (e6.z(strOptString2)) {
                            strOptString2 = null;
                        }
                        if (strOptString2 == null) {
                            if (jSONObjectOptJSONObject4 != null) {
                                strOptString2 = null;
                            } else {
                                strOptString2 = null;
                            }
                            if (strOptString2 == null) {
                                strOptString2 = str;
                            }
                        }
                    }
                    a1.d(strOptString2);
                    i11 = i7;
                    if (!e6.z(strOptString2)) {
                        length3 = jSONArrayOptJSONArray3.length();
                        i12 = length;
                        i20 = 0;
                        while (true) {
                            if (i20 < length3) {
                                int i2111111116 = length3;
                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                                if (jSONObjectOptJSONObject2 == null) {
                                    jSONArray = jSONArrayOptJSONArray3;
                                } else {
                                    jSONArray = jSONArrayOptJSONArray3;
                                    if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                        String strOptString11115 = jSONObjectOptJSONObject2.optString("name", "");
                                        a1.f("optString(...)", strOptString11115);
                                        string = e6.F(strOptString11115).toString();
                                        if (string.length() > 0) {
                                        }
                                    }
                                }
                                i20++;
                                length3 = i2111111116;
                                jSONArrayOptJSONArray3 = jSONArray;
                            } else {
                                jSONArray = jSONArrayOptJSONArray3;
                            }
                            if (jSONObjectF != null) {
                                String strOptString11116 = jSONObjectF.optString("name", "Team " + iOptInt13);
                                a1.f("optString(...)", strOptString11116);
                                string2 = e6.F(strOptString11116).toString();
                                if (e6.z(string2)) {
                                    string2 = "Team " + iOptInt13;
                                }
                            } else if (i22 > 0) {
                                string2 = "Team " + i22;
                            } else {
                                string2 = "No Team";
                            }
                            textView = this.g;
                            if (textView != null) {
                                a1.m("guildTxt");
                                throw null;
                            }
                            textView.setText(string);
                            textView2 = this.h;
                            if (textView2 != null) {
                                a1.m("teamTxt");
                                throw null;
                            }
                            textView2.setText(string2);
                            textView3 = this.h;
                            if (textView3 != null) {
                                a1.m("teamTxt");
                                throw null;
                            }
                            if (iOptInt12 > 0) {
                                i13 = this.t;
                            } else if (z2) {
                                i13 = this.v;
                            } else {
                                i13 = this.u;
                            }
                            textView3.setTextColor(i13);
                            if (iOptInt12 > 0) {
                                str2 = "RUN";
                            } else if (z2) {
                                str2 = "START";
                            } else {
                                str2 = "IDLE";
                            }
                            view = this.f;
                            if (view != null) {
                                a1.m("statusDot");
                                throw null;
                            }
                            if (!a1.b(view.getTag(), str2)) {
                                view2 = this.f;
                                if (view2 != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                view2.setTag(str2);
                                view3 = this.f;
                                if (view3 != null) {
                                    a1.m("statusDot");
                                    throw null;
                                }
                                GradientDrawable gradientDrawable117 = new GradientDrawable();
                                gradientDrawable117.setShape(1);
                                if (str2.equals("RUN")) {
                                    i19 = this.t;
                                } else if (str2.equals("START")) {
                                    i19 = this.v;
                                } else {
                                    i19 = this.s;
                                }
                                gradientDrawable117.setColor(i19);
                                view3.setBackground(gradientDrawable117);
                            }
                            if (i3 > 0) {
                                textView11 = this.j;
                                if (textView11 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView11.setTextColor(this.t);
                                strValueOf = String.valueOf(i3);
                            } else if (i22 > 0) {
                                sharedPreferences = getSharedPreferences("preview", 0);
                                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                                if (i14 == i22) {
                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                } else {
                                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                                }
                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                                if (iCurrentTimeMillis < 0) {
                                    iCurrentTimeMillis = 0;
                                }
                                i15 = 540 - iCurrentTimeMillis;
                                if (i15 < 0) {
                                    i15 = 0;
                                }
                                textView5 = this.j;
                                if (textView5 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                if (i15 > 0) {
                                    i16 = this.w;
                                } else {
                                    i16 = this.v;
                                }
                                textView5.setTextColor(i16);
                                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                            } else {
                                textView4 = this.j;
                                if (textView4 != null) {
                                    a1.m("completedValTxt");
                                    throw null;
                                }
                                textView4.setTextColor(this.s);
                                strValueOf = "0 (Min 09:00)";
                            }
                            textView6 = this.i;
                            if (textView6 != null) {
                                a1.m("startedValTxt");
                                throw null;
                            }
                            textView6.setText(String.valueOf(i4));
                            textView7 = this.j;
                            if (textView7 != null) {
                                a1.m("completedValTxt");
                                throw null;
                            }
                            textView7.setText(strValueOf);
                            textView8 = this.k;
                            if (textView8 != null) {
                                a1.m("groupsValTxt");
                                throw null;
                            }
                            textView8.setText(String.valueOf(i6));
                            textView9 = this.l;
                            if (textView9 != null) {
                                a1.m("onlineValTxt");
                                throw null;
                            }
                            StringBuilder sb117 = new StringBuilder();
                            i17 = i12;
                            sb117.append(i17);
                            sb117.append("/");
                            sb117.append(i11);
                            textView9.setText(sb117.toString());
                            textView10 = this.l;
                            if (textView10 != null) {
                                a1.m("onlineValTxt");
                                throw null;
                            }
                            if (i22 <= 0) {
                                if (i17 > 0) {
                                    i18 = this.u;
                                } else {
                                    i18 = this.s;
                                }
                            } else if (i17 > 0) {
                                i18 = this.u;
                            } else {
                                i18 = this.s;
                            }
                            textView10.setTextColor(i18);
                            if (jSONObjectF != null) {
                                str3 = str;
                            } else {
                                str3 = str;
                            }
                            a1.d(str3);
                            zG = g(jSONArray, str3);
                            if (z) {
                                str4 = "STOPPING";
                            } else if (i22 > 0) {
                                str4 = "STOP";
                            } else if (zG) {
                                str4 = "LOCKED";
                            } else {
                                str4 = "PLAY";
                            }
                            button = this.m;
                            if (button != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            if (a1.b(button.getTag(), str4)) {
                                button2 = this.m;
                                if (button2 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button2.setTag(str4);
                                iHashCode = str4.hashCode();
                                if (iHashCode != -2044123382) {
                                    if (iHashCode != -1796691852) {
                                        if (iHashCode == 2555906) {
                                            button15 = this.m;
                                            if (button15 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button15.setText("■ Stop");
                                            button16 = this.m;
                                            if (button16 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button16.setBackground(m());
                                            button17 = this.m;
                                            if (button17 != null) {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                            button17.setEnabled(true);
                                            button18 = this.m;
                                            if (button18 != null) {
                                                button18.setAlpha(1.0f);
                                                return;
                                            } else {
                                                a1.m("toggleBtn");
                                                throw null;
                                            }
                                        }
                                    } else if (str4.equals("STOPPING")) {
                                        button11 = this.m;
                                        if (button11 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button11.setText("Stopping...");
                                        button12 = this.m;
                                        if (button12 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button12.setBackground(m());
                                        button13 = this.m;
                                        if (button13 != null) {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                        button13.setEnabled(false);
                                        button14 = this.m;
                                        if (button14 != null) {
                                            button14.setAlpha(0.65f);
                                            return;
                                        } else {
                                            a1.m("toggleBtn");
                                            throw null;
                                        }
                                    }
                                } else if (str4.equals("LOCKED")) {
                                    button3 = this.m;
                                    if (button3 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button3.setText("Guild Locked");
                                    button4 = this.m;
                                    if (button4 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button4.setBackground(m());
                                    button5 = this.m;
                                    if (button5 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button5.setEnabled(false);
                                    button6 = this.m;
                                    if (button6 != null) {
                                        button6.setAlpha(0.42f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                                button7 = this.m;
                                if (button7 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button7.setText("▶ Play");
                                button8 = this.m;
                                if (button8 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button8.setBackground(h());
                                button9 = this.m;
                                if (button9 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button9.setEnabled(true);
                                button10 = this.m;
                                if (button10 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button10.setAlpha(1.0f);
                            }
                        }
                    }
                    jSONArray = jSONArrayOptJSONArray3;
                    i12 = length;
                    if (e6.z(strOptString2)) {
                        strOptString2 = "No Guild";
                    }
                    string = strOptString2;
                    if (jSONObjectF != null) {
                        String strOptString11117 = jSONObjectF.optString("name", "Team " + iOptInt13);
                        a1.f("optString(...)", strOptString11117);
                        string2 = e6.F(strOptString11117).toString();
                        if (e6.z(string2)) {
                            string2 = "Team " + iOptInt13;
                        }
                    } else if (i22 > 0) {
                        string2 = "Team " + i22;
                    } else {
                        string2 = "No Team";
                    }
                    textView = this.g;
                    if (textView != null) {
                        a1.m("guildTxt");
                        throw null;
                    }
                    textView.setText(string);
                    textView2 = this.h;
                    if (textView2 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    textView2.setText(string2);
                    textView3 = this.h;
                    if (textView3 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    if (iOptInt12 > 0) {
                        i13 = this.t;
                    } else if (z2) {
                        i13 = this.v;
                    } else {
                        i13 = this.u;
                    }
                    textView3.setTextColor(i13);
                    if (iOptInt12 > 0) {
                        str2 = "RUN";
                    } else if (z2) {
                        str2 = "START";
                    } else {
                        str2 = "IDLE";
                    }
                    view = this.f;
                    if (view != null) {
                        a1.m("statusDot");
                        throw null;
                    }
                    if (!a1.b(view.getTag(), str2)) {
                        view2 = this.f;
                        if (view2 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        view2.setTag(str2);
                        view3 = this.f;
                        if (view3 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        GradientDrawable gradientDrawable118 = new GradientDrawable();
                        gradientDrawable118.setShape(1);
                        if (str2.equals("RUN")) {
                            i19 = this.t;
                        } else if (str2.equals("START")) {
                            i19 = this.v;
                        } else {
                            i19 = this.s;
                        }
                        gradientDrawable118.setColor(i19);
                        view3.setBackground(gradientDrawable118);
                    }
                    if (i3 > 0) {
                        textView11 = this.j;
                        if (textView11 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView11.setTextColor(this.t);
                        strValueOf = String.valueOf(i3);
                    } else if (i22 > 0) {
                        sharedPreferences = getSharedPreferences("preview", 0);
                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                        if (i14 == i22) {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        } else {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        }
                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                        if (iCurrentTimeMillis < 0) {
                            iCurrentTimeMillis = 0;
                        }
                        i15 = 540 - iCurrentTimeMillis;
                        if (i15 < 0) {
                            i15 = 0;
                        }
                        textView5 = this.j;
                        if (textView5 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        if (i15 > 0) {
                            i16 = this.w;
                        } else {
                            i16 = this.v;
                        }
                        textView5.setTextColor(i16);
                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                    } else {
                        textView4 = this.j;
                        if (textView4 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView4.setTextColor(this.s);
                        strValueOf = "0 (Min 09:00)";
                    }
                    textView6 = this.i;
                    if (textView6 != null) {
                        a1.m("startedValTxt");
                        throw null;
                    }
                    textView6.setText(String.valueOf(i4));
                    textView7 = this.j;
                    if (textView7 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    textView7.setText(strValueOf);
                    textView8 = this.k;
                    if (textView8 != null) {
                        a1.m("groupsValTxt");
                        throw null;
                    }
                    textView8.setText(String.valueOf(i6));
                    textView9 = this.l;
                    if (textView9 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    StringBuilder sb118 = new StringBuilder();
                    i17 = i12;
                    sb118.append(i17);
                    sb118.append("/");
                    sb118.append(i11);
                    textView9.setText(sb118.toString());
                    textView10 = this.l;
                    if (textView10 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    if (i22 <= 0) {
                        if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                    } else if (i17 > 0) {
                        i18 = this.u;
                    } else {
                        i18 = this.s;
                    }
                    textView10.setTextColor(i18);
                    if (jSONObjectF != null) {
                        str3 = str;
                    } else {
                        str3 = str;
                    }
                    a1.d(str3);
                    zG = g(jSONArray, str3);
                    if (z) {
                        str4 = "STOPPING";
                    } else if (i22 > 0) {
                        str4 = "STOP";
                    } else if (zG) {
                        str4 = "LOCKED";
                    } else {
                        str4 = "PLAY";
                    }
                    button = this.m;
                    if (button != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    if (a1.b(button.getTag(), str4)) {
                        button2 = this.m;
                        if (button2 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button2.setTag(str4);
                        iHashCode = str4.hashCode();
                        if (iHashCode != -2044123382) {
                            if (iHashCode != -1796691852) {
                                if (iHashCode == 2555906) {
                                    button15 = this.m;
                                    if (button15 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button15.setText("■ Stop");
                                    button16 = this.m;
                                    if (button16 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button16.setBackground(m());
                                    button17 = this.m;
                                    if (button17 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button17.setEnabled(true);
                                    button18 = this.m;
                                    if (button18 != null) {
                                        button18.setAlpha(1.0f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("STOPPING")) {
                                button11 = this.m;
                                if (button11 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button11.setText("Stopping...");
                                button12 = this.m;
                                if (button12 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button12.setBackground(m());
                                button13 = this.m;
                                if (button13 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button13.setEnabled(false);
                                button14 = this.m;
                                if (button14 != null) {
                                    button14.setAlpha(0.65f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                        } else if (str4.equals("LOCKED")) {
                            button3 = this.m;
                            if (button3 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button3.setText("Guild Locked");
                            button4 = this.m;
                            if (button4 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button4.setBackground(m());
                            button5 = this.m;
                            if (button5 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button5.setEnabled(false);
                            button6 = this.m;
                            if (button6 != null) {
                                button6.setAlpha(0.42f);
                                return;
                            } else {
                                a1.m("toggleBtn");
                                throw null;
                            }
                        }
                        button7 = this.m;
                        if (button7 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button7.setText("▶ Play");
                        button8 = this.m;
                        if (button8 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button8.setBackground(h());
                        button9 = this.m;
                        if (button9 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button9.setEnabled(true);
                        button10 = this.m;
                        if (button10 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button10.setAlpha(1.0f);
                    }
                }
                iOptInt3 = jSONObjectOptJSONObject4.optInt("groups_created", i2);
            }
        }
        i5 = iOptInt3;
        if (z4) {
            if (jSONObjectF != null) {
                iOptInt6 = jSONObjectF.optInt("uptime_sec", i2);
            } else {
                i6 = i5;
                if (jSONObjectOptJSONObject4 != null) {
                    if (jSONObjectOptJSONObject3 != null) {
                        iOptInt5 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                    } else {
                        iOptInt5 = 0;
                    }
                    iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt5);
                    iOptInt4 = iOptInt6;
                } else if (jSONObjectOptJSONObject3 != null) {
                    iOptInt4 = jSONObjectOptJSONObject3.optInt("uptime", 0);
                } else {
                    iOptInt4 = 0;
                }
            }
            if (z4) {
                a1.d(jSONObjectOptJSONObject4);
                if (jSONObjectOptJSONObject4.has("total_bots")) {
                    iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                    if (iOptInt7 < 1) {
                        i21 = 1;
                    } else {
                        i21 = iOptInt7;
                    }
                    if (i22 > 0) {
                        iOptInt8 = i21;
                    } else {
                        iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                    }
                    int i2111111117 = i21;
                    length = iOptInt8;
                    i7 = i2111111117;
                } else {
                    length = 4;
                    if (jSONObjectF != null) {
                        jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                        if (jSONArrayOptJSONArray != null) {
                            length = jSONArrayOptJSONArray.length();
                            if (length < 1) {
                                length = 1;
                            }
                            if (i22 > 0) {
                                length2 = jSONArrayOptJSONArray.length();
                                int i2111111118 = length;
                                i8 = 0;
                                i9 = 0;
                                while (i8 < length2) {
                                    int i2111111119 = length2;
                                    jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                    JSONArray jSONArray1110 = jSONArrayOptJSONArray;
                                    if (jSONObjectOptJSONObject != null) {
                                        strOptString = "";
                                    } else {
                                        strOptString = "";
                                    }
                                    switch (strOptString) {
                                        case -1958892973:
                                            if (strOptString.equals("ONLINE")) {
                                                i10 = 1;
                                                i9++;
                                            } else {
                                                i10 = 1;
                                            }
                                            break;
                                        case -1608328905:
                                            if (strOptString.equals("IN_TEAM")) {
                                                i10 = 1;
                                                i9++;
                                            } else {
                                                i10 = 1;
                                            }
                                            break;
                                        case 269844762:
                                            if (strOptString.equals("SEARCHING")) {
                                                i10 = 1;
                                                i9++;
                                            } else {
                                                i10 = 1;
                                            }
                                            break;
                                        case 1674845707:
                                            if (strOptString.equals("IN_MATCH")) {
                                                i10 = 1;
                                            } else {
                                                i10 = 1;
                                                i9++;
                                            }
                                            break;
                                        default:
                                            i10 = 1;
                                            break;
                                    }
                                    i8 += i10;
                                    length2 = i2111111119;
                                    jSONArrayOptJSONArray = jSONArray1110;
                                }
                                length = i9;
                                i7 = i2111111118;
                            }
                        } else if (i22 > 0) {
                            i7 = 4;
                            length = 0;
                        }
                        i7 = length;
                    } else if (i22 > 0) {
                        i7 = length;
                    } else {
                        i7 = 4;
                        length = 0;
                    }
                }
            } else {
                length = 4;
                if (jSONObjectF != null) {
                    jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                    if (jSONArrayOptJSONArray != null) {
                        length = jSONArrayOptJSONArray.length();
                        if (length < 1) {
                            length = 1;
                        }
                        if (i22 > 0) {
                            length2 = jSONArrayOptJSONArray.length();
                            int i21111111110 = length;
                            i8 = 0;
                            i9 = 0;
                            while (i8 < length2) {
                                int i21111111111 = length2;
                                jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                JSONArray jSONArray1111 = jSONArrayOptJSONArray;
                                if (jSONObjectOptJSONObject != null) {
                                    strOptString = "";
                                } else {
                                    strOptString = "";
                                }
                                switch (strOptString) {
                                    case -1958892973:
                                        if (strOptString.equals("ONLINE")) {
                                            i10 = 1;
                                            i9++;
                                        } else {
                                            i10 = 1;
                                        }
                                        break;
                                    case -1608328905:
                                        if (strOptString.equals("IN_TEAM")) {
                                            i10 = 1;
                                            i9++;
                                        } else {
                                            i10 = 1;
                                        }
                                        break;
                                    case 269844762:
                                        if (strOptString.equals("SEARCHING")) {
                                            i10 = 1;
                                            i9++;
                                        } else {
                                            i10 = 1;
                                        }
                                        break;
                                    case 1674845707:
                                        if (strOptString.equals("IN_MATCH")) {
                                            i10 = 1;
                                        } else {
                                            i10 = 1;
                                            i9++;
                                        }
                                        break;
                                    default:
                                        i10 = 1;
                                        break;
                                }
                                i8 += i10;
                                length2 = i21111111111;
                                jSONArrayOptJSONArray = jSONArray1111;
                            }
                            length = i9;
                            i7 = i21111111110;
                        }
                    } else if (i22 > 0) {
                        i7 = 4;
                        length = 0;
                    }
                    i7 = length;
                } else if (i22 > 0) {
                    i7 = length;
                } else {
                    i7 = 4;
                    length = 0;
                }
            }
            if (jSONObjectF != null) {
                if (iOptInt12 > 0) {
                    strOptString2 = jSONObject.optString("running_guild_id", "");
                } else {
                    strOptString2 = "";
                }
                a1.d(strOptString2);
                if (e6.z(strOptString2)) {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    if (jSONObjectOptJSONObject4 != null) {
                        strOptString2 = null;
                    } else {
                        strOptString2 = null;
                    }
                    if (strOptString2 == null) {
                        strOptString2 = str;
                    }
                }
            } else {
                if (iOptInt12 > 0) {
                    strOptString2 = jSONObject.optString("running_guild_id", "");
                } else {
                    strOptString2 = "";
                }
                a1.d(strOptString2);
                if (e6.z(strOptString2)) {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    if (jSONObjectOptJSONObject4 != null) {
                        strOptString2 = null;
                    } else {
                        strOptString2 = null;
                    }
                    if (strOptString2 == null) {
                        strOptString2 = str;
                    }
                }
            }
            a1.d(strOptString2);
            i11 = i7;
            if (!e6.z(strOptString2)) {
                length3 = jSONArrayOptJSONArray3.length();
                i12 = length;
                i20 = 0;
                while (true) {
                    if (i20 < length3) {
                        int i21111111112 = length3;
                        jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                        if (jSONObjectOptJSONObject2 == null) {
                            jSONArray = jSONArrayOptJSONArray3;
                        } else {
                            jSONArray = jSONArrayOptJSONArray3;
                            if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                                String strOptString11118 = jSONObjectOptJSONObject2.optString("name", "");
                                a1.f("optString(...)", strOptString11118);
                                string = e6.F(strOptString11118).toString();
                                if (string.length() > 0) {
                                }
                            }
                        }
                        i20++;
                        length3 = i21111111112;
                        jSONArrayOptJSONArray3 = jSONArray;
                    } else {
                        jSONArray = jSONArrayOptJSONArray3;
                    }
                    if (jSONObjectF != null) {
                        String strOptString11119 = jSONObjectF.optString("name", "Team " + iOptInt13);
                        a1.f("optString(...)", strOptString11119);
                        string2 = e6.F(strOptString11119).toString();
                        if (e6.z(string2)) {
                            string2 = "Team " + iOptInt13;
                        }
                    } else if (i22 > 0) {
                        string2 = "Team " + i22;
                    } else {
                        string2 = "No Team";
                    }
                    textView = this.g;
                    if (textView != null) {
                        a1.m("guildTxt");
                        throw null;
                    }
                    textView.setText(string);
                    textView2 = this.h;
                    if (textView2 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    textView2.setText(string2);
                    textView3 = this.h;
                    if (textView3 != null) {
                        a1.m("teamTxt");
                        throw null;
                    }
                    if (iOptInt12 > 0) {
                        i13 = this.t;
                    } else if (z2) {
                        i13 = this.v;
                    } else {
                        i13 = this.u;
                    }
                    textView3.setTextColor(i13);
                    if (iOptInt12 > 0) {
                        str2 = "RUN";
                    } else if (z2) {
                        str2 = "START";
                    } else {
                        str2 = "IDLE";
                    }
                    view = this.f;
                    if (view != null) {
                        a1.m("statusDot");
                        throw null;
                    }
                    if (!a1.b(view.getTag(), str2)) {
                        view2 = this.f;
                        if (view2 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        view2.setTag(str2);
                        view3 = this.f;
                        if (view3 != null) {
                            a1.m("statusDot");
                            throw null;
                        }
                        GradientDrawable gradientDrawable119 = new GradientDrawable();
                        gradientDrawable119.setShape(1);
                        if (str2.equals("RUN")) {
                            i19 = this.t;
                        } else if (str2.equals("START")) {
                            i19 = this.v;
                        } else {
                            i19 = this.s;
                        }
                        gradientDrawable119.setColor(i19);
                        view3.setBackground(gradientDrawable119);
                    }
                    if (i3 > 0) {
                        textView11 = this.j;
                        if (textView11 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView11.setTextColor(this.t);
                        strValueOf = String.valueOf(i3);
                    } else if (i22 > 0) {
                        sharedPreferences = getSharedPreferences("preview", 0);
                        i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                        jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                        if (i14 == i22) {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        } else {
                            jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                            sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                        }
                        iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                        if (iCurrentTimeMillis < 0) {
                            iCurrentTimeMillis = 0;
                        }
                        i15 = 540 - iCurrentTimeMillis;
                        if (i15 < 0) {
                            i15 = 0;
                        }
                        textView5 = this.j;
                        if (textView5 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        if (i15 > 0) {
                            i16 = this.w;
                        } else {
                            i16 = this.v;
                        }
                        textView5.setTextColor(i16);
                        strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                    } else {
                        textView4 = this.j;
                        if (textView4 != null) {
                            a1.m("completedValTxt");
                            throw null;
                        }
                        textView4.setTextColor(this.s);
                        strValueOf = "0 (Min 09:00)";
                    }
                    textView6 = this.i;
                    if (textView6 != null) {
                        a1.m("startedValTxt");
                        throw null;
                    }
                    textView6.setText(String.valueOf(i4));
                    textView7 = this.j;
                    if (textView7 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    textView7.setText(strValueOf);
                    textView8 = this.k;
                    if (textView8 != null) {
                        a1.m("groupsValTxt");
                        throw null;
                    }
                    textView8.setText(String.valueOf(i6));
                    textView9 = this.l;
                    if (textView9 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    StringBuilder sb119 = new StringBuilder();
                    i17 = i12;
                    sb119.append(i17);
                    sb119.append("/");
                    sb119.append(i11);
                    textView9.setText(sb119.toString());
                    textView10 = this.l;
                    if (textView10 != null) {
                        a1.m("onlineValTxt");
                        throw null;
                    }
                    if (i22 <= 0) {
                        if (i17 > 0) {
                            i18 = this.u;
                        } else {
                            i18 = this.s;
                        }
                    } else if (i17 > 0) {
                        i18 = this.u;
                    } else {
                        i18 = this.s;
                    }
                    textView10.setTextColor(i18);
                    if (jSONObjectF != null) {
                        str3 = str;
                    } else {
                        str3 = str;
                    }
                    a1.d(str3);
                    zG = g(jSONArray, str3);
                    if (z) {
                        str4 = "STOPPING";
                    } else if (i22 > 0) {
                        str4 = "STOP";
                    } else if (zG) {
                        str4 = "LOCKED";
                    } else {
                        str4 = "PLAY";
                    }
                    button = this.m;
                    if (button != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    if (a1.b(button.getTag(), str4)) {
                        button2 = this.m;
                        if (button2 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button2.setTag(str4);
                        iHashCode = str4.hashCode();
                        if (iHashCode != -2044123382) {
                            if (iHashCode != -1796691852) {
                                if (iHashCode == 2555906) {
                                    button15 = this.m;
                                    if (button15 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button15.setText("■ Stop");
                                    button16 = this.m;
                                    if (button16 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button16.setBackground(m());
                                    button17 = this.m;
                                    if (button17 != null) {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                    button17.setEnabled(true);
                                    button18 = this.m;
                                    if (button18 != null) {
                                        button18.setAlpha(1.0f);
                                        return;
                                    } else {
                                        a1.m("toggleBtn");
                                        throw null;
                                    }
                                }
                            } else if (str4.equals("STOPPING")) {
                                button11 = this.m;
                                if (button11 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button11.setText("Stopping...");
                                button12 = this.m;
                                if (button12 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button12.setBackground(m());
                                button13 = this.m;
                                if (button13 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button13.setEnabled(false);
                                button14 = this.m;
                                if (button14 != null) {
                                    button14.setAlpha(0.65f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                        } else if (str4.equals("LOCKED")) {
                            button3 = this.m;
                            if (button3 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button3.setText("Guild Locked");
                            button4 = this.m;
                            if (button4 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button4.setBackground(m());
                            button5 = this.m;
                            if (button5 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button5.setEnabled(false);
                            button6 = this.m;
                            if (button6 != null) {
                                button6.setAlpha(0.42f);
                                return;
                            } else {
                                a1.m("toggleBtn");
                                throw null;
                            }
                        }
                        button7 = this.m;
                        if (button7 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button7.setText("▶ Play");
                        button8 = this.m;
                        if (button8 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button8.setBackground(h());
                        button9 = this.m;
                        if (button9 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button9.setEnabled(true);
                        button10 = this.m;
                        if (button10 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button10.setAlpha(1.0f);
                    }
                }
            }
            jSONArray = jSONArrayOptJSONArray3;
            i12 = length;
            if (e6.z(strOptString2)) {
                strOptString2 = "No Guild";
            }
            string = strOptString2;
            if (jSONObjectF != null) {
                String strOptString111110 = jSONObjectF.optString("name", "Team " + iOptInt13);
                a1.f("optString(...)", strOptString111110);
                string2 = e6.F(strOptString111110).toString();
                if (e6.z(string2)) {
                    string2 = "Team " + iOptInt13;
                }
            } else if (i22 > 0) {
                string2 = "Team " + i22;
            } else {
                string2 = "No Team";
            }
            textView = this.g;
            if (textView != null) {
                a1.m("guildTxt");
                throw null;
            }
            textView.setText(string);
            textView2 = this.h;
            if (textView2 != null) {
                a1.m("teamTxt");
                throw null;
            }
            textView2.setText(string2);
            textView3 = this.h;
            if (textView3 != null) {
                a1.m("teamTxt");
                throw null;
            }
            if (iOptInt12 > 0) {
                i13 = this.t;
            } else if (z2) {
                i13 = this.v;
            } else {
                i13 = this.u;
            }
            textView3.setTextColor(i13);
            if (iOptInt12 > 0) {
                str2 = "RUN";
            } else if (z2) {
                str2 = "START";
            } else {
                str2 = "IDLE";
            }
            view = this.f;
            if (view != null) {
                a1.m("statusDot");
                throw null;
            }
            if (!a1.b(view.getTag(), str2)) {
                view2 = this.f;
                if (view2 != null) {
                    a1.m("statusDot");
                    throw null;
                }
                view2.setTag(str2);
                view3 = this.f;
                if (view3 != null) {
                    a1.m("statusDot");
                    throw null;
                }
                GradientDrawable gradientDrawable1110 = new GradientDrawable();
                gradientDrawable1110.setShape(1);
                if (str2.equals("RUN")) {
                    i19 = this.t;
                } else if (str2.equals("START")) {
                    i19 = this.v;
                } else {
                    i19 = this.s;
                }
                gradientDrawable1110.setColor(i19);
                view3.setBackground(gradientDrawable1110);
            }
            if (i3 > 0) {
                textView11 = this.j;
                if (textView11 != null) {
                    a1.m("completedValTxt");
                    throw null;
                }
                textView11.setTextColor(this.t);
                strValueOf = String.valueOf(i3);
            } else if (i22 > 0) {
                sharedPreferences = getSharedPreferences("preview", 0);
                i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                if (i14 == i22) {
                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                } else {
                    jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                    sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                }
                iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                if (iCurrentTimeMillis < 0) {
                    iCurrentTimeMillis = 0;
                }
                i15 = 540 - iCurrentTimeMillis;
                if (i15 < 0) {
                    i15 = 0;
                }
                textView5 = this.j;
                if (textView5 != null) {
                    a1.m("completedValTxt");
                    throw null;
                }
                if (i15 > 0) {
                    i16 = this.w;
                } else {
                    i16 = this.v;
                }
                textView5.setTextColor(i16);
                strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
            } else {
                textView4 = this.j;
                if (textView4 != null) {
                    a1.m("completedValTxt");
                    throw null;
                }
                textView4.setTextColor(this.s);
                strValueOf = "0 (Min 09:00)";
            }
            textView6 = this.i;
            if (textView6 != null) {
                a1.m("startedValTxt");
                throw null;
            }
            textView6.setText(String.valueOf(i4));
            textView7 = this.j;
            if (textView7 != null) {
                a1.m("completedValTxt");
                throw null;
            }
            textView7.setText(strValueOf);
            textView8 = this.k;
            if (textView8 != null) {
                a1.m("groupsValTxt");
                throw null;
            }
            textView8.setText(String.valueOf(i6));
            textView9 = this.l;
            if (textView9 != null) {
                a1.m("onlineValTxt");
                throw null;
            }
            StringBuilder sb1110 = new StringBuilder();
            i17 = i12;
            sb1110.append(i17);
            sb1110.append("/");
            sb1110.append(i11);
            textView9.setText(sb1110.toString());
            textView10 = this.l;
            if (textView10 != null) {
                a1.m("onlineValTxt");
                throw null;
            }
            if (i22 <= 0) {
                if (i17 > 0) {
                    i18 = this.u;
                } else {
                    i18 = this.s;
                }
            } else if (i17 > 0) {
                i18 = this.u;
            } else {
                i18 = this.s;
            }
            textView10.setTextColor(i18);
            if (jSONObjectF != null) {
                str3 = str;
            } else {
                str3 = str;
            }
            a1.d(str3);
            zG = g(jSONArray, str3);
            if (z) {
                str4 = "STOPPING";
            } else if (i22 > 0) {
                str4 = "STOP";
            } else if (zG) {
                str4 = "LOCKED";
            } else {
                str4 = "PLAY";
            }
            button = this.m;
            if (button != null) {
                a1.m("toggleBtn");
                throw null;
            }
            if (a1.b(button.getTag(), str4)) {
                button2 = this.m;
                if (button2 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button2.setTag(str4);
                iHashCode = str4.hashCode();
                if (iHashCode != -2044123382) {
                    if (iHashCode != -1796691852) {
                        if (iHashCode == 2555906) {
                            button15 = this.m;
                            if (button15 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button15.setText("■ Stop");
                            button16 = this.m;
                            if (button16 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button16.setBackground(m());
                            button17 = this.m;
                            if (button17 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button17.setEnabled(true);
                            button18 = this.m;
                            if (button18 != null) {
                                button18.setAlpha(1.0f);
                                return;
                            } else {
                                a1.m("toggleBtn");
                                throw null;
                            }
                        }
                    } else if (str4.equals("STOPPING")) {
                        button11 = this.m;
                        if (button11 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button11.setText("Stopping...");
                        button12 = this.m;
                        if (button12 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button12.setBackground(m());
                        button13 = this.m;
                        if (button13 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button13.setEnabled(false);
                        button14 = this.m;
                        if (button14 != null) {
                            button14.setAlpha(0.65f);
                            return;
                        } else {
                            a1.m("toggleBtn");
                            throw null;
                        }
                    }
                } else if (str4.equals("LOCKED")) {
                    button3 = this.m;
                    if (button3 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button3.setText("Guild Locked");
                    button4 = this.m;
                    if (button4 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button4.setBackground(m());
                    button5 = this.m;
                    if (button5 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button5.setEnabled(false);
                    button6 = this.m;
                    if (button6 != null) {
                        button6.setAlpha(0.42f);
                        return;
                    } else {
                        a1.m("toggleBtn");
                        throw null;
                    }
                }
                button7 = this.m;
                if (button7 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button7.setText("▶ Play");
                button8 = this.m;
                if (button8 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button8.setBackground(h());
                button9 = this.m;
                if (button9 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button9.setEnabled(true);
                button10 = this.m;
                if (button10 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button10.setAlpha(1.0f);
            }
        }
        a1.d(jSONObjectOptJSONObject4);
        if (jSONObjectF != null) {
            iOptInt9 = jSONObjectF.optInt("uptime_sec", i2);
        } else {
            iOptInt9 = i2;
        }
        iOptInt6 = jSONObjectOptJSONObject4.optInt("uptime_sec", iOptInt9);
        i6 = i5;
        iOptInt4 = iOptInt6;
        if (z4) {
            a1.d(jSONObjectOptJSONObject4);
            if (jSONObjectOptJSONObject4.has("total_bots")) {
                iOptInt7 = jSONObjectOptJSONObject4.optInt("total_bots", 4);
                if (iOptInt7 < 1) {
                    i21 = 1;
                } else {
                    i21 = iOptInt7;
                }
                if (i22 > 0) {
                    iOptInt8 = i21;
                } else {
                    iOptInt8 = jSONObjectOptJSONObject4.optInt("online_bots", 0);
                }
                int i21111111113 = i21;
                length = iOptInt8;
                i7 = i21111111113;
            } else {
                length = 4;
                if (jSONObjectF != null) {
                    jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                    if (jSONArrayOptJSONArray != null) {
                        length = jSONArrayOptJSONArray.length();
                        if (length < 1) {
                            length = 1;
                        }
                        if (i22 > 0) {
                            length2 = jSONArrayOptJSONArray.length();
                            int i21111111114 = length;
                            i8 = 0;
                            i9 = 0;
                            while (i8 < length2) {
                                int i21111111115 = length2;
                                jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                                JSONArray jSONArray1112 = jSONArrayOptJSONArray;
                                if (jSONObjectOptJSONObject != null) {
                                    strOptString = "";
                                } else {
                                    strOptString = "";
                                }
                                switch (strOptString) {
                                    case -1958892973:
                                        if (strOptString.equals("ONLINE")) {
                                            i10 = 1;
                                            i9++;
                                        } else {
                                            i10 = 1;
                                        }
                                        break;
                                    case -1608328905:
                                        if (strOptString.equals("IN_TEAM")) {
                                            i10 = 1;
                                            i9++;
                                        } else {
                                            i10 = 1;
                                        }
                                        break;
                                    case 269844762:
                                        if (strOptString.equals("SEARCHING")) {
                                            i10 = 1;
                                            i9++;
                                        } else {
                                            i10 = 1;
                                        }
                                        break;
                                    case 1674845707:
                                        if (strOptString.equals("IN_MATCH")) {
                                            i10 = 1;
                                        } else {
                                            i10 = 1;
                                            i9++;
                                        }
                                        break;
                                    default:
                                        i10 = 1;
                                        break;
                                }
                                i8 += i10;
                                length2 = i21111111115;
                                jSONArrayOptJSONArray = jSONArray1112;
                            }
                            length = i9;
                            i7 = i21111111114;
                        }
                    } else if (i22 > 0) {
                        i7 = 4;
                        length = 0;
                    }
                    i7 = length;
                } else if (i22 > 0) {
                    i7 = length;
                } else {
                    i7 = 4;
                    length = 0;
                }
            }
        } else {
            length = 4;
            if (jSONObjectF != null) {
                jSONArrayOptJSONArray = jSONObjectF.optJSONArray("members");
                if (jSONArrayOptJSONArray != null) {
                    length = jSONArrayOptJSONArray.length();
                    if (length < 1) {
                        length = 1;
                    }
                    if (i22 > 0) {
                        length2 = jSONArrayOptJSONArray.length();
                        int i21111111116 = length;
                        i8 = 0;
                        i9 = 0;
                        while (i8 < length2) {
                            int i21111111117 = length2;
                            jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i8);
                            JSONArray jSONArray1113 = jSONArrayOptJSONArray;
                            if (jSONObjectOptJSONObject != null) {
                                strOptString = "";
                            } else {
                                strOptString = "";
                            }
                            switch (strOptString) {
                                case -1958892973:
                                    if (strOptString.equals("ONLINE")) {
                                        i10 = 1;
                                        i9++;
                                    } else {
                                        i10 = 1;
                                    }
                                    break;
                                case -1608328905:
                                    if (strOptString.equals("IN_TEAM")) {
                                        i10 = 1;
                                        i9++;
                                    } else {
                                        i10 = 1;
                                    }
                                    break;
                                case 269844762:
                                    if (strOptString.equals("SEARCHING")) {
                                        i10 = 1;
                                        i9++;
                                    } else {
                                        i10 = 1;
                                    }
                                    break;
                                case 1674845707:
                                    if (strOptString.equals("IN_MATCH")) {
                                        i10 = 1;
                                    } else {
                                        i10 = 1;
                                        i9++;
                                    }
                                    break;
                                default:
                                    i10 = 1;
                                    break;
                            }
                            i8 += i10;
                            length2 = i21111111117;
                            jSONArrayOptJSONArray = jSONArray1113;
                        }
                        length = i9;
                        i7 = i21111111116;
                    }
                } else if (i22 > 0) {
                    i7 = 4;
                    length = 0;
                }
                i7 = length;
            } else if (i22 > 0) {
                i7 = length;
            } else {
                i7 = 4;
                length = 0;
            }
        }
        if (jSONObjectF != null) {
            if (iOptInt12 > 0) {
                strOptString2 = jSONObject.optString("running_guild_id", "");
            } else {
                strOptString2 = "";
            }
            a1.d(strOptString2);
            if (e6.z(strOptString2)) {
                strOptString2 = null;
            }
            if (strOptString2 == null) {
                if (jSONObjectOptJSONObject4 != null) {
                    strOptString2 = null;
                } else {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    strOptString2 = str;
                }
            }
        } else {
            if (iOptInt12 > 0) {
                strOptString2 = jSONObject.optString("running_guild_id", "");
            } else {
                strOptString2 = "";
            }
            a1.d(strOptString2);
            if (e6.z(strOptString2)) {
                strOptString2 = null;
            }
            if (strOptString2 == null) {
                if (jSONObjectOptJSONObject4 != null) {
                    strOptString2 = null;
                } else {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    strOptString2 = str;
                }
            }
        }
        a1.d(strOptString2);
        i11 = i7;
        if (!e6.z(strOptString2)) {
            length3 = jSONArrayOptJSONArray3.length();
            i12 = length;
            i20 = 0;
            while (true) {
                if (i20 < length3) {
                    int i21111111118 = length3;
                    jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i20);
                    if (jSONObjectOptJSONObject2 == null) {
                        jSONArray = jSONArrayOptJSONArray3;
                    } else {
                        jSONArray = jSONArrayOptJSONArray3;
                        if (a1.b(jSONObjectOptJSONObject2.optString("guild_id"), strOptString2)) {
                            String strOptString111111 = jSONObjectOptJSONObject2.optString("name", "");
                            a1.f("optString(...)", strOptString111111);
                            string = e6.F(strOptString111111).toString();
                            if (string.length() > 0) {
                            }
                        }
                    }
                    i20++;
                    length3 = i21111111118;
                    jSONArrayOptJSONArray3 = jSONArray;
                } else {
                    jSONArray = jSONArrayOptJSONArray3;
                }
                if (jSONObjectF != null) {
                    String strOptString111112 = jSONObjectF.optString("name", "Team " + iOptInt13);
                    a1.f("optString(...)", strOptString111112);
                    string2 = e6.F(strOptString111112).toString();
                    if (e6.z(string2)) {
                        string2 = "Team " + iOptInt13;
                    }
                } else if (i22 > 0) {
                    string2 = "Team " + i22;
                } else {
                    string2 = "No Team";
                }
                textView = this.g;
                if (textView != null) {
                    a1.m("guildTxt");
                    throw null;
                }
                textView.setText(string);
                textView2 = this.h;
                if (textView2 != null) {
                    a1.m("teamTxt");
                    throw null;
                }
                textView2.setText(string2);
                textView3 = this.h;
                if (textView3 != null) {
                    a1.m("teamTxt");
                    throw null;
                }
                if (iOptInt12 > 0) {
                    i13 = this.t;
                } else if (z2) {
                    i13 = this.v;
                } else {
                    i13 = this.u;
                }
                textView3.setTextColor(i13);
                if (iOptInt12 > 0) {
                    str2 = "RUN";
                } else if (z2) {
                    str2 = "START";
                } else {
                    str2 = "IDLE";
                }
                view = this.f;
                if (view != null) {
                    a1.m("statusDot");
                    throw null;
                }
                if (!a1.b(view.getTag(), str2)) {
                    view2 = this.f;
                    if (view2 != null) {
                        a1.m("statusDot");
                        throw null;
                    }
                    view2.setTag(str2);
                    view3 = this.f;
                    if (view3 != null) {
                        a1.m("statusDot");
                        throw null;
                    }
                    GradientDrawable gradientDrawable1111 = new GradientDrawable();
                    gradientDrawable1111.setShape(1);
                    if (str2.equals("RUN")) {
                        i19 = this.t;
                    } else if (str2.equals("START")) {
                        i19 = this.v;
                    } else {
                        i19 = this.s;
                    }
                    gradientDrawable1111.setColor(i19);
                    view3.setBackground(gradientDrawable1111);
                }
                if (i3 > 0) {
                    textView11 = this.j;
                    if (textView11 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    textView11.setTextColor(this.t);
                    strValueOf = String.valueOf(i3);
                } else if (i22 > 0) {
                    sharedPreferences = getSharedPreferences("preview", 0);
                    i14 = sharedPreferences.getInt("mc_timer_tid", -1);
                    jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
                    if (i14 == i22) {
                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                    } else {
                        jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                        sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
                    }
                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
                    if (iCurrentTimeMillis < 0) {
                        iCurrentTimeMillis = 0;
                    }
                    i15 = 540 - iCurrentTimeMillis;
                    if (i15 < 0) {
                        i15 = 0;
                    }
                    textView5 = this.j;
                    if (textView5 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    if (i15 > 0) {
                        i16 = this.w;
                    } else {
                        i16 = this.v;
                    }
                    textView5.setTextColor(i16);
                    strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
                } else {
                    textView4 = this.j;
                    if (textView4 != null) {
                        a1.m("completedValTxt");
                        throw null;
                    }
                    textView4.setTextColor(this.s);
                    strValueOf = "0 (Min 09:00)";
                }
                textView6 = this.i;
                if (textView6 != null) {
                    a1.m("startedValTxt");
                    throw null;
                }
                textView6.setText(String.valueOf(i4));
                textView7 = this.j;
                if (textView7 != null) {
                    a1.m("completedValTxt");
                    throw null;
                }
                textView7.setText(strValueOf);
                textView8 = this.k;
                if (textView8 != null) {
                    a1.m("groupsValTxt");
                    throw null;
                }
                textView8.setText(String.valueOf(i6));
                textView9 = this.l;
                if (textView9 != null) {
                    a1.m("onlineValTxt");
                    throw null;
                }
                StringBuilder sb1111 = new StringBuilder();
                i17 = i12;
                sb1111.append(i17);
                sb1111.append("/");
                sb1111.append(i11);
                textView9.setText(sb1111.toString());
                textView10 = this.l;
                if (textView10 != null) {
                    a1.m("onlineValTxt");
                    throw null;
                }
                if (i22 <= 0) {
                    if (i17 > 0) {
                        i18 = this.u;
                    } else {
                        i18 = this.s;
                    }
                } else if (i17 > 0) {
                    i18 = this.u;
                } else {
                    i18 = this.s;
                }
                textView10.setTextColor(i18);
                if (jSONObjectF != null) {
                    str3 = str;
                } else {
                    str3 = str;
                }
                a1.d(str3);
                zG = g(jSONArray, str3);
                if (z) {
                    str4 = "STOPPING";
                } else if (i22 > 0) {
                    str4 = "STOP";
                } else if (zG) {
                    str4 = "LOCKED";
                } else {
                    str4 = "PLAY";
                }
                button = this.m;
                if (button != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                if (a1.b(button.getTag(), str4)) {
                    button2 = this.m;
                    if (button2 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button2.setTag(str4);
                    iHashCode = str4.hashCode();
                    if (iHashCode != -2044123382) {
                        if (iHashCode != -1796691852) {
                            if (iHashCode == 2555906) {
                                button15 = this.m;
                                if (button15 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button15.setText("■ Stop");
                                button16 = this.m;
                                if (button16 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button16.setBackground(m());
                                button17 = this.m;
                                if (button17 != null) {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                                button17.setEnabled(true);
                                button18 = this.m;
                                if (button18 != null) {
                                    button18.setAlpha(1.0f);
                                    return;
                                } else {
                                    a1.m("toggleBtn");
                                    throw null;
                                }
                            }
                        } else if (str4.equals("STOPPING")) {
                            button11 = this.m;
                            if (button11 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button11.setText("Stopping...");
                            button12 = this.m;
                            if (button12 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button12.setBackground(m());
                            button13 = this.m;
                            if (button13 != null) {
                                a1.m("toggleBtn");
                                throw null;
                            }
                            button13.setEnabled(false);
                            button14 = this.m;
                            if (button14 != null) {
                                button14.setAlpha(0.65f);
                                return;
                            } else {
                                a1.m("toggleBtn");
                                throw null;
                            }
                        }
                    } else if (str4.equals("LOCKED")) {
                        button3 = this.m;
                        if (button3 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button3.setText("Guild Locked");
                        button4 = this.m;
                        if (button4 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button4.setBackground(m());
                        button5 = this.m;
                        if (button5 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button5.setEnabled(false);
                        button6 = this.m;
                        if (button6 != null) {
                            button6.setAlpha(0.42f);
                            return;
                        } else {
                            a1.m("toggleBtn");
                            throw null;
                        }
                    }
                    button7 = this.m;
                    if (button7 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button7.setText("▶ Play");
                    button8 = this.m;
                    if (button8 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button8.setBackground(h());
                    button9 = this.m;
                    if (button9 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button9.setEnabled(true);
                    button10 = this.m;
                    if (button10 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button10.setAlpha(1.0f);
                }
            }
        }
        jSONArray = jSONArrayOptJSONArray3;
        i12 = length;
        if (e6.z(strOptString2)) {
            strOptString2 = "No Guild";
        }
        string = strOptString2;
        if (jSONObjectF != null) {
            String strOptString111113 = jSONObjectF.optString("name", "Team " + iOptInt13);
            a1.f("optString(...)", strOptString111113);
            string2 = e6.F(strOptString111113).toString();
            if (e6.z(string2)) {
                string2 = "Team " + iOptInt13;
            }
        } else if (i22 > 0) {
            string2 = "Team " + i22;
        } else {
            string2 = "No Team";
        }
        textView = this.g;
        if (textView != null) {
            a1.m("guildTxt");
            throw null;
        }
        textView.setText(string);
        textView2 = this.h;
        if (textView2 != null) {
            a1.m("teamTxt");
            throw null;
        }
        textView2.setText(string2);
        textView3 = this.h;
        if (textView3 != null) {
            a1.m("teamTxt");
            throw null;
        }
        if (iOptInt12 > 0) {
            i13 = this.t;
        } else if (z2) {
            i13 = this.v;
        } else {
            i13 = this.u;
        }
        textView3.setTextColor(i13);
        if (iOptInt12 > 0) {
            str2 = "RUN";
        } else if (z2) {
            str2 = "START";
        } else {
            str2 = "IDLE";
        }
        view = this.f;
        if (view != null) {
            a1.m("statusDot");
            throw null;
        }
        if (!a1.b(view.getTag(), str2)) {
            view2 = this.f;
            if (view2 != null) {
                a1.m("statusDot");
                throw null;
            }
            view2.setTag(str2);
            view3 = this.f;
            if (view3 != null) {
                a1.m("statusDot");
                throw null;
            }
            GradientDrawable gradientDrawable1112 = new GradientDrawable();
            gradientDrawable1112.setShape(1);
            if (str2.equals("RUN")) {
                i19 = this.t;
            } else if (str2.equals("START")) {
                i19 = this.v;
            } else {
                i19 = this.s;
            }
            gradientDrawable1112.setColor(i19);
            view3.setBackground(gradientDrawable1112);
        }
        if (i3 > 0) {
            textView11 = this.j;
            if (textView11 != null) {
                a1.m("completedValTxt");
                throw null;
            }
            textView11.setTextColor(this.t);
            strValueOf = String.valueOf(i3);
        } else if (i22 > 0) {
            sharedPreferences = getSharedPreferences("preview", 0);
            i14 = sharedPreferences.getInt("mc_timer_tid", -1);
            jCurrentTimeMillis = sharedPreferences.getLong("mc_timer_start_ms", 0L);
            if (i14 == i22) {
                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
            } else {
                jCurrentTimeMillis = System.currentTimeMillis() - (((long) a1.i(iOptInt4, 0, 540)) * 1000);
                sharedPreferences.edit().putInt("mc_timer_tid", i22).putLong("mc_timer_start_ms", jCurrentTimeMillis).apply();
            }
            iCurrentTimeMillis = (int) ((System.currentTimeMillis() - jCurrentTimeMillis) / 1000);
            if (iCurrentTimeMillis < 0) {
                iCurrentTimeMillis = 0;
            }
            i15 = 540 - iCurrentTimeMillis;
            if (i15 < 0) {
                i15 = 0;
            }
            textView5 = this.j;
            if (textView5 != null) {
                a1.m("completedValTxt");
                throw null;
            }
            if (i15 > 0) {
                i16 = this.w;
            } else {
                i16 = this.v;
            }
            textView5.setTextColor(i16);
            strValueOf = String.format("0 · %02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i15 / 60), Integer.valueOf(i15 % 60)}, 2));
        } else {
            textView4 = this.j;
            if (textView4 != null) {
                a1.m("completedValTxt");
                throw null;
            }
            textView4.setTextColor(this.s);
            strValueOf = "0 (Min 09:00)";
        }
        textView6 = this.i;
        if (textView6 != null) {
            a1.m("startedValTxt");
            throw null;
        }
        textView6.setText(String.valueOf(i4));
        textView7 = this.j;
        if (textView7 != null) {
            a1.m("completedValTxt");
            throw null;
        }
        textView7.setText(strValueOf);
        textView8 = this.k;
        if (textView8 != null) {
            a1.m("groupsValTxt");
            throw null;
        }
        textView8.setText(String.valueOf(i6));
        textView9 = this.l;
        if (textView9 != null) {
            a1.m("onlineValTxt");
            throw null;
        }
        StringBuilder sb1112 = new StringBuilder();
        i17 = i12;
        sb1112.append(i17);
        sb1112.append("/");
        sb1112.append(i11);
        textView9.setText(sb1112.toString());
        textView10 = this.l;
        if (textView10 != null) {
            a1.m("onlineValTxt");
            throw null;
        }
        if (i22 <= 0) {
            if (i17 > 0) {
                i18 = this.u;
            } else {
                i18 = this.s;
            }
        } else if (i17 > 0) {
            i18 = this.u;
        } else {
            i18 = this.s;
        }
        textView10.setTextColor(i18);
        if (jSONObjectF != null) {
            str3 = str;
        } else {
            str3 = str;
        }
        a1.d(str3);
        zG = g(jSONArray, str3);
        if (z) {
            str4 = "STOPPING";
        } else if (i22 > 0) {
            str4 = "STOP";
        } else if (zG) {
            str4 = "LOCKED";
        } else {
            str4 = "PLAY";
        }
        button = this.m;
        if (button != null) {
            a1.m("toggleBtn");
            throw null;
        }
        if (a1.b(button.getTag(), str4)) {
            button2 = this.m;
            if (button2 != null) {
                a1.m("toggleBtn");
                throw null;
            }
            button2.setTag(str4);
            iHashCode = str4.hashCode();
            if (iHashCode != -2044123382) {
                if (iHashCode != -1796691852) {
                    if (iHashCode == 2555906) {
                        button15 = this.m;
                        if (button15 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button15.setText("■ Stop");
                        button16 = this.m;
                        if (button16 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button16.setBackground(m());
                        button17 = this.m;
                        if (button17 != null) {
                            a1.m("toggleBtn");
                            throw null;
                        }
                        button17.setEnabled(true);
                        button18 = this.m;
                        if (button18 != null) {
                            button18.setAlpha(1.0f);
                            return;
                        } else {
                            a1.m("toggleBtn");
                            throw null;
                        }
                    }
                } else if (str4.equals("STOPPING")) {
                    button11 = this.m;
                    if (button11 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button11.setText("Stopping...");
                    button12 = this.m;
                    if (button12 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button12.setBackground(m());
                    button13 = this.m;
                    if (button13 != null) {
                        a1.m("toggleBtn");
                        throw null;
                    }
                    button13.setEnabled(false);
                    button14 = this.m;
                    if (button14 != null) {
                        button14.setAlpha(0.65f);
                        return;
                    } else {
                        a1.m("toggleBtn");
                        throw null;
                    }
                }
            } else if (str4.equals("LOCKED")) {
                button3 = this.m;
                if (button3 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button3.setText("Guild Locked");
                button4 = this.m;
                if (button4 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button4.setBackground(m());
                button5 = this.m;
                if (button5 != null) {
                    a1.m("toggleBtn");
                    throw null;
                }
                button5.setEnabled(false);
                button6 = this.m;
                if (button6 != null) {
                    button6.setAlpha(0.42f);
                    return;
                } else {
                    a1.m("toggleBtn");
                    throw null;
                }
            }
            button7 = this.m;
            if (button7 != null) {
                a1.m("toggleBtn");
                throw null;
            }
            button7.setText("▶ Play");
            button8 = this.m;
            if (button8 != null) {
                a1.m("toggleBtn");
                throw null;
            }
            button8.setBackground(h());
            button9 = this.m;
            if (button9 != null) {
                a1.m("toggleBtn");
                throw null;
            }
            button9.setEnabled(true);
            button10 = this.m;
            if (button10 != null) {
                a1.m("toggleBtn");
                throw null;
            }
            button10.setAlpha(1.0f);
        }
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public final void onCreate() {
        super.onCreate();
        x = true;
        Object systemService = getSystemService("window");
        a1.e("null cannot be cast to non-null type android.view.WindowManager", systemService);
        this.a = (WindowManager) systemService;
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(e(11), e(9), e(11), e(10));
        linearLayout.setBackground(d(Color.argb(244, 48, 34, 74), Color.argb(246, 20, 14, 34), Color.argb(225, 166, 130, 224), 15, 44));
        linearLayout.setElevation(e(12));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(R.drawable.crest);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(e(17), e(17));
        layoutParams.setMarginEnd(e(6));
        linearLayout2.addView(imageView, layoutParams);
        View view = new View(this);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(this.s);
        view.setBackground(gradientDrawable);
        this.f = view;
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(e(7), e(7));
        layoutParams2.setMarginEnd(e(5));
        linearLayout2.addView(view, layoutParams2);
        TextView textView = new TextView(this);
        Context applicationContext = getApplicationContext();
        a1.f("getApplicationContext(...)", applicationContext);
        textView.setText(SecureRuntime.appTitle(applicationContext));
        textView.setTextSize(11.5f);
        textView.setTextColor(this.q);
        Typeface typeface = Typeface.DEFAULT_BOLD;
        textView.setTypeface(typeface);
        textView.setMaxLines(1);
        TextUtils.TruncateAt truncateAt = TextUtils.TruncateAt.END;
        textView.setEllipsize(truncateAt);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.setMarginEnd(e(6));
        linearLayout2.addView(textView, layoutParams3);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setClickable(true);
        frameLayout.setFocusable(true);
        frameLayout.setContentDescription("Close overlay");
        frameLayout.setBackground(d(Color.argb(170, 195, 62, 88), Color.argb(170, 132, 34, 54), Color.argb(210, 255, 136, 158), 8, 48));
        ImageView imageView2 = new ImageView(this);
        imageView2.setImageResource(R.drawable.ic_close);
        frameLayout.addView(imageView2, new FrameLayout.LayoutParams(e(12), e(12), 17));
        frameLayout.setOnTouchListener(new s0(0));
        final int i = 0;
        frameLayout.setOnClickListener(new View.OnClickListener(this) { // from class: o.o0
            public final /* synthetic */ FloatingOverlayService b;

            {
                this.b = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String strOptString;
                WindowManager.LayoutParams layoutParams4;
                String string = "";
                int i2 = 1;
                switch (i) {
                    case 0:
                        boolean z = FloatingOverlayService.x;
                        this.b.stopSelf();
                        return;
                    case 1:
                        FloatingOverlayService floatingOverlayService = this.b;
                        boolean z2 = FloatingOverlayService.x;
                        floatingOverlayService.getClass();
                        n0 n0Var = n0.a;
                        if (n0.j == 9 || floatingOverlayService.n) {
                            return;
                        }
                        JSONObject jSONObject = n0.m;
                        boolean z3 = (jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1)) > 0 || (n0.i > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7));
                        SharedPreferences sharedPreferences = floatingOverlayService.getSharedPreferences("preview", 0);
                        if (z3) {
                            sharedPreferences.edit().remove("mc_timer_tid").remove("mc_timer_start_ms").apply();
                            Context applicationContext2 = floatingOverlayService.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext2);
                            n0.i(applicationContext2, new r0(floatingOverlayService, i2));
                            new Thread(new u0(0, floatingOverlayService)).start();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("guilds");
                        if (jSONArrayOptJSONArray == null) {
                            jSONArrayOptJSONArray = new JSONArray();
                        }
                        int iJ = FloatingOverlayService.j(jSONObject);
                        if (iJ <= 0) {
                            String strOptString2 = jSONObject.optString("active_guild_id", "");
                            a1.d(strOptString2);
                            Toast.makeText(floatingOverlayService.getApplicationContext(), FloatingOverlayService.g(jSONArrayOptJSONArray, strOptString2) ? "Guild ID invalid or needs Re-join — fix in app first" : "No team found — create a team in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("teams");
                        if (jSONArrayOptJSONArray2 == null) {
                            jSONArrayOptJSONArray2 = new JSONArray();
                        }
                        JSONObject jSONObjectF = FloatingOverlayService.f(jSONArrayOptJSONArray2, iJ);
                        if (jSONObjectF != null && (strOptString = jSONObjectF.optString("guild_id", "")) != null) {
                            string = strOptString;
                        }
                        if (FloatingOverlayService.g(jSONArrayOptJSONArray, string)) {
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Guild ID invalid or needs Re-join — fix in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        } else {
                            floatingOverlayService.n = true;
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Verifying access...", 0).show();
                            new Thread(new l0(floatingOverlayService, iJ, sharedPreferences, 1)).start();
                            return;
                        }
                    case 2:
                        FloatingOverlayService floatingOverlayService2 = this.b;
                        floatingOverlayService2.i(floatingOverlayService2.b);
                        FrameLayout frameLayout2 = floatingOverlayService2.c;
                        if (frameLayout2 == null || (layoutParams4 = floatingOverlayService2.e) == null || frameLayout2.isAttachedToWindow()) {
                            return;
                        }
                        try {
                            WindowManager windowManager = floatingOverlayService2.a;
                            if (windowManager != null) {
                                windowManager.addView(frameLayout2, layoutParams4);
                                return;
                            } else {
                                a1.m("wm");
                                throw null;
                            }
                        } catch (Throwable unused) {
                            return;
                        }
                    default:
                        boolean z4 = FloatingOverlayService.x;
                        FloatingOverlayService floatingOverlayService3 = this.b;
                        floatingOverlayService3.getClass();
                        try {
                            Context applicationContext3 = floatingOverlayService3.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext3);
                            string = e6.F(SecureRuntime.tgChannel(applicationContext3)).toString();
                            break;
                        } catch (Throwable unused2) {
                        }
                        if (string.length() == 0) {
                            Toast.makeText(floatingOverlayService3.getApplicationContext(), "Telegram link unavailable", 0).show();
                            return;
                        }
                        try {
                            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(string));
                            intent.addFlags(268435456);
                            floatingOverlayService3.startActivity(intent);
                            return;
                        } catch (Throwable th) {
                            Context applicationContext4 = floatingOverlayService3.getApplicationContext();
                            String message = th.getMessage();
                            if (message == null) {
                                message = "Cannot open Telegram";
                            }
                            Toast.makeText(applicationContext4, message, 0).show();
                            return;
                        }
                }
            }
        });
        linearLayout2.addView(frameLayout, new LinearLayout.LayoutParams(e(22), e(22)));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.bottomMargin = e(7);
        linearLayout.addView(linearLayout2, layoutParams4);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(e(9), e(6), e(9), e(6));
        linearLayout3.setBackground(d(Color.argb(190, 56, 41, 84), Color.argb(190, 35, 25, 56), Color.argb(170, 132, 102, 186), 10, 36));
        TextView textView2 = new TextView(this);
        textView2.setText("No Guild");
        textView2.setTextSize(11.0f);
        textView2.setTextColor(this.r);
        textView2.setTypeface(typeface);
        textView2.setMaxLines(1);
        textView2.setEllipsize(truncateAt);
        this.g = textView2;
        TextView textView3 = new TextView(this);
        textView3.setText("No Team");
        textView3.setTextSize(11.0f);
        textView3.setTextColor(this.u);
        textView3.setTypeface(typeface);
        textView3.setMaxLines(1);
        textView3.setSingleLine(true);
        this.h = textView3;
        TextView textView4 = this.g;
        if (textView4 == null) {
            a1.m("guildTxt");
            throw null;
        }
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams5.setMarginEnd(e(10));
        linearLayout3.addView(textView4, layoutParams5);
        TextView textView5 = this.h;
        if (textView5 == null) {
            a1.m("teamTxt");
            throw null;
        }
        linearLayout3.addView(textView5, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.bottomMargin = e(6);
        linearLayout.addView(linearLayout3, layoutParams6);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(e(9), e(6), e(9), e(6));
        linearLayout4.setBackground(d(Color.argb(215, 27, 19, 44), Color.argb(225, 16, 11, 28), Color.argb(150, 112, 86, 160), 11, 28));
        this.i = b(this, linearLayout4, "Started", "0", this.q, true);
        this.j = b(this, linearLayout4, "Completed", "0 (Min 09:00)", this.w, true);
        this.k = b(this, linearLayout4, "Groups", "0", this.u, true);
        this.l = b(this, linearLayout4, "Online", "0/4", this.s, false);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams7.bottomMargin = e(7);
        linearLayout.addView(linearLayout4, layoutParams7);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        Button buttonC = c(this, "▶ Play");
        buttonC.setTag("PLAY");
        buttonC.setBackground(h());
        final int i2 = 1;
        buttonC.setOnClickListener(new View.OnClickListener(this) { // from class: o.o0
            public final /* synthetic */ FloatingOverlayService b;

            {
                this.b = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String strOptString;
                WindowManager.LayoutParams layoutParams8;
                String string = "";
                int i3 = 1;
                switch (i2) {
                    case 0:
                        boolean z = FloatingOverlayService.x;
                        this.b.stopSelf();
                        return;
                    case 1:
                        FloatingOverlayService floatingOverlayService = this.b;
                        boolean z2 = FloatingOverlayService.x;
                        floatingOverlayService.getClass();
                        n0 n0Var = n0.a;
                        if (n0.j == 9 || floatingOverlayService.n) {
                            return;
                        }
                        JSONObject jSONObject = n0.m;
                        boolean z3 = (jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1)) > 0 || (n0.i > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7));
                        SharedPreferences sharedPreferences = floatingOverlayService.getSharedPreferences("preview", 0);
                        if (z3) {
                            sharedPreferences.edit().remove("mc_timer_tid").remove("mc_timer_start_ms").apply();
                            Context applicationContext2 = floatingOverlayService.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext2);
                            n0.i(applicationContext2, new r0(floatingOverlayService, i3));
                            new Thread(new u0(0, floatingOverlayService)).start();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("guilds");
                        if (jSONArrayOptJSONArray == null) {
                            jSONArrayOptJSONArray = new JSONArray();
                        }
                        int iJ = FloatingOverlayService.j(jSONObject);
                        if (iJ <= 0) {
                            String strOptString2 = jSONObject.optString("active_guild_id", "");
                            a1.d(strOptString2);
                            Toast.makeText(floatingOverlayService.getApplicationContext(), FloatingOverlayService.g(jSONArrayOptJSONArray, strOptString2) ? "Guild ID invalid or needs Re-join — fix in app first" : "No team found — create a team in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("teams");
                        if (jSONArrayOptJSONArray2 == null) {
                            jSONArrayOptJSONArray2 = new JSONArray();
                        }
                        JSONObject jSONObjectF = FloatingOverlayService.f(jSONArrayOptJSONArray2, iJ);
                        if (jSONObjectF != null && (strOptString = jSONObjectF.optString("guild_id", "")) != null) {
                            string = strOptString;
                        }
                        if (FloatingOverlayService.g(jSONArrayOptJSONArray, string)) {
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Guild ID invalid or needs Re-join — fix in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        } else {
                            floatingOverlayService.n = true;
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Verifying access...", 0).show();
                            new Thread(new l0(floatingOverlayService, iJ, sharedPreferences, 1)).start();
                            return;
                        }
                    case 2:
                        FloatingOverlayService floatingOverlayService2 = this.b;
                        floatingOverlayService2.i(floatingOverlayService2.b);
                        FrameLayout frameLayout2 = floatingOverlayService2.c;
                        if (frameLayout2 == null || (layoutParams8 = floatingOverlayService2.e) == null || frameLayout2.isAttachedToWindow()) {
                            return;
                        }
                        try {
                            WindowManager windowManager = floatingOverlayService2.a;
                            if (windowManager != null) {
                                windowManager.addView(frameLayout2, layoutParams8);
                                return;
                            } else {
                                a1.m("wm");
                                throw null;
                            }
                        } catch (Throwable unused) {
                            return;
                        }
                    default:
                        boolean z4 = FloatingOverlayService.x;
                        FloatingOverlayService floatingOverlayService3 = this.b;
                        floatingOverlayService3.getClass();
                        try {
                            Context applicationContext3 = floatingOverlayService3.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext3);
                            string = e6.F(SecureRuntime.tgChannel(applicationContext3)).toString();
                            break;
                        } catch (Throwable unused2) {
                        }
                        if (string.length() == 0) {
                            Toast.makeText(floatingOverlayService3.getApplicationContext(), "Telegram link unavailable", 0).show();
                            return;
                        }
                        try {
                            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(string));
                            intent.addFlags(268435456);
                            floatingOverlayService3.startActivity(intent);
                            return;
                        } catch (Throwable th) {
                            Context applicationContext4 = floatingOverlayService3.getApplicationContext();
                            String message = th.getMessage();
                            if (message == null) {
                                message = "Cannot open Telegram";
                            }
                            Toast.makeText(applicationContext4, message, 0).show();
                            return;
                        }
                }
            }
        });
        this.m = buttonC;
        View viewC = c(this, "Hide");
        viewC.setBackground(d(Color.argb(235, 76, 58, 108), Color.argb(235, 45, 33, 68), Color.argb(190, 142, 114, 192), 9, 44));
        final int i3 = 2;
        viewC.setOnClickListener(new View.OnClickListener(this) { // from class: o.o0
            public final /* synthetic */ FloatingOverlayService b;

            {
                this.b = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String strOptString;
                WindowManager.LayoutParams layoutParams8;
                String string = "";
                int i4 = 1;
                switch (i3) {
                    case 0:
                        boolean z = FloatingOverlayService.x;
                        this.b.stopSelf();
                        return;
                    case 1:
                        FloatingOverlayService floatingOverlayService = this.b;
                        boolean z2 = FloatingOverlayService.x;
                        floatingOverlayService.getClass();
                        n0 n0Var = n0.a;
                        if (n0.j == 9 || floatingOverlayService.n) {
                            return;
                        }
                        JSONObject jSONObject = n0.m;
                        boolean z3 = (jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1)) > 0 || (n0.i > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7));
                        SharedPreferences sharedPreferences = floatingOverlayService.getSharedPreferences("preview", 0);
                        if (z3) {
                            sharedPreferences.edit().remove("mc_timer_tid").remove("mc_timer_start_ms").apply();
                            Context applicationContext2 = floatingOverlayService.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext2);
                            n0.i(applicationContext2, new r0(floatingOverlayService, i4));
                            new Thread(new u0(0, floatingOverlayService)).start();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("guilds");
                        if (jSONArrayOptJSONArray == null) {
                            jSONArrayOptJSONArray = new JSONArray();
                        }
                        int iJ = FloatingOverlayService.j(jSONObject);
                        if (iJ <= 0) {
                            String strOptString2 = jSONObject.optString("active_guild_id", "");
                            a1.d(strOptString2);
                            Toast.makeText(floatingOverlayService.getApplicationContext(), FloatingOverlayService.g(jSONArrayOptJSONArray, strOptString2) ? "Guild ID invalid or needs Re-join — fix in app first" : "No team found — create a team in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("teams");
                        if (jSONArrayOptJSONArray2 == null) {
                            jSONArrayOptJSONArray2 = new JSONArray();
                        }
                        JSONObject jSONObjectF = FloatingOverlayService.f(jSONArrayOptJSONArray2, iJ);
                        if (jSONObjectF != null && (strOptString = jSONObjectF.optString("guild_id", "")) != null) {
                            string = strOptString;
                        }
                        if (FloatingOverlayService.g(jSONArrayOptJSONArray, string)) {
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Guild ID invalid or needs Re-join — fix in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        } else {
                            floatingOverlayService.n = true;
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Verifying access...", 0).show();
                            new Thread(new l0(floatingOverlayService, iJ, sharedPreferences, 1)).start();
                            return;
                        }
                    case 2:
                        FloatingOverlayService floatingOverlayService2 = this.b;
                        floatingOverlayService2.i(floatingOverlayService2.b);
                        FrameLayout frameLayout2 = floatingOverlayService2.c;
                        if (frameLayout2 == null || (layoutParams8 = floatingOverlayService2.e) == null || frameLayout2.isAttachedToWindow()) {
                            return;
                        }
                        try {
                            WindowManager windowManager = floatingOverlayService2.a;
                            if (windowManager != null) {
                                windowManager.addView(frameLayout2, layoutParams8);
                                return;
                            } else {
                                a1.m("wm");
                                throw null;
                            }
                        } catch (Throwable unused) {
                            return;
                        }
                    default:
                        boolean z4 = FloatingOverlayService.x;
                        FloatingOverlayService floatingOverlayService3 = this.b;
                        floatingOverlayService3.getClass();
                        try {
                            Context applicationContext3 = floatingOverlayService3.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext3);
                            string = e6.F(SecureRuntime.tgChannel(applicationContext3)).toString();
                            break;
                        } catch (Throwable unused2) {
                        }
                        if (string.length() == 0) {
                            Toast.makeText(floatingOverlayService3.getApplicationContext(), "Telegram link unavailable", 0).show();
                            return;
                        }
                        try {
                            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(string));
                            intent.addFlags(268435456);
                            floatingOverlayService3.startActivity(intent);
                            return;
                        } catch (Throwable th) {
                            Context applicationContext4 = floatingOverlayService3.getApplicationContext();
                            String message = th.getMessage();
                            if (message == null) {
                                message = "Cannot open Telegram";
                            }
                            Toast.makeText(applicationContext4, message, 0).show();
                            return;
                        }
                }
            }
        });
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setClickable(true);
        frameLayout2.setFocusable(true);
        frameLayout2.setContentDescription("Telegram Channel");
        frameLayout2.setBackground(d(Color.argb(235, 42, 34, 68), Color.argb(240, 22, 18, 42), Color.argb(225, 68, 214, 255), 9, 56));
        ImageView imageView3 = new ImageView(this);
        imageView3.setImageResource(R.drawable.ic_telegram);
        frameLayout2.addView(imageView3, new FrameLayout.LayoutParams(e(20), e(20), 17));
        frameLayout2.setOnTouchListener(new s0(0));
        final int i4 = 3;
        frameLayout2.setOnClickListener(new View.OnClickListener(this) { // from class: o.o0
            public final /* synthetic */ FloatingOverlayService b;

            {
                this.b = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                String strOptString;
                WindowManager.LayoutParams layoutParams8;
                String string = "";
                int i5 = 1;
                switch (i4) {
                    case 0:
                        boolean z = FloatingOverlayService.x;
                        this.b.stopSelf();
                        return;
                    case 1:
                        FloatingOverlayService floatingOverlayService = this.b;
                        boolean z2 = FloatingOverlayService.x;
                        floatingOverlayService.getClass();
                        n0 n0Var = n0.a;
                        if (n0.j == 9 || floatingOverlayService.n) {
                            return;
                        }
                        JSONObject jSONObject = n0.m;
                        boolean z3 = (jSONObject.isNull("running_team_id") ? -1 : jSONObject.optInt("running_team_id", -1)) > 0 || (n0.i > 0 && (n0.j == 2 || n0.j == 3 || n0.j == 4 || n0.j == 7));
                        SharedPreferences sharedPreferences = floatingOverlayService.getSharedPreferences("preview", 0);
                        if (z3) {
                            sharedPreferences.edit().remove("mc_timer_tid").remove("mc_timer_start_ms").apply();
                            Context applicationContext2 = floatingOverlayService.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext2);
                            n0.i(applicationContext2, new r0(floatingOverlayService, i5));
                            new Thread(new u0(0, floatingOverlayService)).start();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("guilds");
                        if (jSONArrayOptJSONArray == null) {
                            jSONArrayOptJSONArray = new JSONArray();
                        }
                        int iJ = FloatingOverlayService.j(jSONObject);
                        if (iJ <= 0) {
                            String strOptString2 = jSONObject.optString("active_guild_id", "");
                            a1.d(strOptString2);
                            Toast.makeText(floatingOverlayService.getApplicationContext(), FloatingOverlayService.g(jSONArrayOptJSONArray, strOptString2) ? "Guild ID invalid or needs Re-join — fix in app first" : "No team found — create a team in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        }
                        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("teams");
                        if (jSONArrayOptJSONArray2 == null) {
                            jSONArrayOptJSONArray2 = new JSONArray();
                        }
                        JSONObject jSONObjectF = FloatingOverlayService.f(jSONArrayOptJSONArray2, iJ);
                        if (jSONObjectF != null && (strOptString = jSONObjectF.optString("guild_id", "")) != null) {
                            string = strOptString;
                        }
                        if (FloatingOverlayService.g(jSONArrayOptJSONArray, string)) {
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Guild ID invalid or needs Re-join — fix in app first", 0).show();
                            floatingOverlayService.n();
                            return;
                        } else {
                            floatingOverlayService.n = true;
                            Toast.makeText(floatingOverlayService.getApplicationContext(), "Verifying access...", 0).show();
                            new Thread(new l0(floatingOverlayService, iJ, sharedPreferences, 1)).start();
                            return;
                        }
                    case 2:
                        FloatingOverlayService floatingOverlayService2 = this.b;
                        floatingOverlayService2.i(floatingOverlayService2.b);
                        FrameLayout frameLayout3 = floatingOverlayService2.c;
                        if (frameLayout3 == null || (layoutParams8 = floatingOverlayService2.e) == null || frameLayout3.isAttachedToWindow()) {
                            return;
                        }
                        try {
                            WindowManager windowManager = floatingOverlayService2.a;
                            if (windowManager != null) {
                                windowManager.addView(frameLayout3, layoutParams8);
                                return;
                            } else {
                                a1.m("wm");
                                throw null;
                            }
                        } catch (Throwable unused) {
                            return;
                        }
                    default:
                        boolean z4 = FloatingOverlayService.x;
                        FloatingOverlayService floatingOverlayService3 = this.b;
                        floatingOverlayService3.getClass();
                        try {
                            Context applicationContext3 = floatingOverlayService3.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext3);
                            string = e6.F(SecureRuntime.tgChannel(applicationContext3)).toString();
                            break;
                        } catch (Throwable unused2) {
                        }
                        if (string.length() == 0) {
                            Toast.makeText(floatingOverlayService3.getApplicationContext(), "Telegram link unavailable", 0).show();
                            return;
                        }
                        try {
                            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(string));
                            intent.addFlags(268435456);
                            floatingOverlayService3.startActivity(intent);
                            return;
                        } catch (Throwable th) {
                            Context applicationContext4 = floatingOverlayService3.getApplicationContext();
                            String message = th.getMessage();
                            if (message == null) {
                                message = "Cannot open Telegram";
                            }
                            Toast.makeText(applicationContext4, message, 0).show();
                            return;
                        }
                }
            }
        });
        View view2 = this.m;
        if (view2 == null) {
            a1.m("toggleBtn");
            throw null;
        }
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, e(30), 1.0f);
        layoutParams8.setMarginEnd(e(5));
        linearLayout5.addView(view2, layoutParams8);
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, e(30), 1.0f);
        layoutParams9.setMarginEnd(e(5));
        linearLayout5.addView(viewC, layoutParams9);
        linearLayout5.addView(frameLayout2, new LinearLayout.LayoutParams(e(30), e(30)));
        linearLayout.addView(linearLayout5, new LinearLayout.LayoutParams(-1, -2));
        int iE = e(220);
        int iE2 = e(16);
        int iE3 = e(90);
        WindowManager.LayoutParams layoutParams10 = new WindowManager.LayoutParams(iE, -2, 2038, 264, -3);
        layoutParams10.gravity = 8388659;
        layoutParams10.x = iE2;
        layoutParams10.y = iE3;
        a(linearLayout, layoutParams10, null);
        this.b = linearLayout;
        this.d = layoutParams10;
        FrameLayout frameLayout3 = new FrameLayout(this);
        frameLayout3.setPadding(e(8), e(8), e(8), e(8));
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Color.argb(244, 52, 37, 80), Color.argb(244, 24, 17, 40)});
        gradientDrawable2.setShape(1);
        gradientDrawable2.setStroke(e(2), this.q);
        frameLayout3.setBackground(gradientDrawable2);
        frameLayout3.setElevation(e(10));
        ImageView imageView4 = new ImageView(this);
        imageView4.setImageResource(R.drawable.crest);
        frameLayout3.addView(imageView4, new FrameLayout.LayoutParams(-1, -1));
        int iE4 = e(48);
        int iE5 = e(16);
        int iE6 = e(120);
        WindowManager.LayoutParams layoutParams11 = new WindowManager.LayoutParams(iE4, iE4, 2038, 264, -3);
        layoutParams11.gravity = 8388659;
        layoutParams11.x = iE5;
        layoutParams11.y = iE6;
        a(frameLayout3, layoutParams11, new l1(this, 29));
        this.c = frameLayout3;
        this.e = layoutParams11;
        l();
        this.f4o.post(this.p);
    }

    @Override // android.app.Service
    public final void onDestroy() {
        x = false;
        this.f4o.removeCallbacksAndMessages(null);
        i(this.b);
        i(this.c);
        this.b = null;
        this.c = null;
        super.onDestroy();
    }
}
