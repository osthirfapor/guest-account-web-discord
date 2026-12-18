package o;

import android.content.SharedPreferences;
import android.widget.Toast;
import kotlin.jvm.functions.Function1;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.ScheduleReceiver;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g3 implements Function1 {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ int c;
    public final /* synthetic */ int d;

    public /* synthetic */ g3(Object obj, int i, int i2, int i3) {
        this.a = i3;
        this.b = obj;
        this.c = i;
        this.d = i2;
    }

    @Override // kotlin.jvm.functions.Function1
    public final Object invoke(Object obj) {
        String str;
        JSONObject jSONObject = (JSONObject) obj;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                a1.g("res", jSONObject);
                boolean zOptBoolean = jSONObject.optBoolean("ok", false);
                MainActivity mainActivity = (MainActivity) this.b;
                if (zOptBoolean) {
                    int i = mainActivity.K().getInt("sched_team_id", -1);
                    int i2 = this.c;
                    if (i == i2) {
                        mainActivity.K().edit().remove("sched_team_id").putBoolean("sched_enabled", false).apply();
                    }
                    if (mainActivity.D == i2) {
                        mainActivity.M0(-1);
                    }
                    a aVar = a.a;
                    Toast.makeText(mainActivity, a.g("team_deleted_toast", Integer.valueOf(this.d)), 0).show();
                    mainActivity.B0();
                } else {
                    Toast.makeText(mainActivity, jSONObject.optString("error", "Delete failed"), 1).show();
                }
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                a1.g("res", jSONObject);
                boolean zOptBoolean2 = jSONObject.optBoolean("ok", false);
                MainActivity mainActivity2 = (MainActivity) this.b;
                if (zOptBoolean2) {
                    int i3 = mainActivity2.K().getInt("sched_team_id", -1);
                    int i4 = this.c;
                    if (i3 == i4) {
                        mainActivity2.K().edit().remove("sched_team_id").putBoolean("sched_enabled", false).apply();
                    }
                    if (mainActivity2.D == i4) {
                        mainActivity2.M0(-1);
                    }
                    a aVar2 = a.a;
                    Toast.makeText(mainActivity2, a.g("team_deleted_toast", Integer.valueOf(this.d)), 0).show();
                    mainActivity2.k = "Team";
                    mainActivity2.B0();
                } else {
                    Toast.makeText(mainActivity2, jSONObject.optString("error", "Delete failed"), 1).show();
                }
                break;
            default:
                int i5 = ScheduleReceiver.a;
                a1.g("res", jSONObject);
                boolean zOptBoolean3 = jSONObject.optBoolean("ok", false);
                SharedPreferences.Editor editorEdit = ((SharedPreferences) this.b).edit();
                if (zOptBoolean3) {
                    str = "Started Team " + this.c + " (Battery " + this.d + "%)";
                } else {
                    str = "Start failed: " + jSONObject.optString("error");
                }
                editorEdit.putString("sched_last_status", str).apply();
                break;
        }
        return q6.c;
    }
}
