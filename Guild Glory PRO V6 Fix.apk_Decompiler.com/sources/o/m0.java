package o;

import android.widget.Button;
import android.widget.LinearLayout;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class m0 {
    public static int a(String str, int i, int i2) {
        return (str.hashCode() + i) * i2;
    }

    public static LinearLayout b(MainActivity mainActivity, int i, int i2) {
        LinearLayout linearLayout = new LinearLayout(mainActivity);
        linearLayout.setOrientation(i);
        linearLayout.setGravity(i2);
        return linearLayout;
    }

    public static void c(String str, String str2, Button button, boolean z, float f) {
        button.setText(a.f(str, str2));
        button.setAllCaps(z);
        button.setTextSize(f);
    }

    public static /* synthetic */ String d(int i) {
        switch (i) {
            case 1:
                return "IDLE";
            case 2:
                return "PREPARING";
            case 3:
                return "VALIDATING";
            case 4:
                return "INITIALIZING";
            case 5:
                return "DEPENDENCIES";
            case 6:
                return "READY";
            case 7:
                return "STARTING_GAME";
            case 8:
                return "RUNNING";
            case 9:
                return "STOPPING";
            case 10:
                return "FAILED";
            default:
                throw null;
        }
    }
}
