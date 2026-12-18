package o;

import kotlin.jvm.functions.Function2;
import org.json.JSONArray;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p1 implements Function2 {
    public final /* synthetic */ MainActivity a;
    public final /* synthetic */ int b;

    public /* synthetic */ p1(MainActivity mainActivity, int i) {
        this.a = mainActivity;
        this.b = i;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Object obj, Object obj2) {
        JSONObject jSONObject = (JSONObject) obj;
        JSONArray jSONArray = (JSONArray) obj2;
        boolean z = MainActivity.z0;
        a1.g("stateObj", jSONObject);
        a1.g("arr", jSONArray);
        MainActivity mainActivity = this.a;
        mainActivity.g.post(new p0(mainActivity, jSONObject, this.b, jSONArray, 1));
        return q6.c;
    }
}
