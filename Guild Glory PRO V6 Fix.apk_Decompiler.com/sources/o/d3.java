package o;

import kotlin.jvm.functions.Function0;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d3 implements Function0 {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ int c;
    public final /* synthetic */ String d;
    public final /* synthetic */ int e;

    public /* synthetic */ d3(MainActivity mainActivity, int i, String str, int i2, int i3) {
        this.a = i3;
        this.b = mainActivity;
        this.c = i;
        this.d = str;
        this.e = i2;
    }

    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                a aVar = a.a;
                String strF = a.f("team_delete_tag", "DELETE TEAM");
                final int i = this.c;
                String strG = a.g("team_delete_title", Integer.valueOf(i));
                String strG2 = a.g("team_delete_desc", Integer.valueOf(i), this.d);
                final int i2 = this.e;
                final MainActivity mainActivity = this.b;
                final int i3 = 1;
                MainActivity.P0(mainActivity, strF, strG, strG2, new Function0() { // from class: o.s1
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() throws JSONException {
                        switch (i3) {
                            case 0:
                                boolean z2 = MainActivity.z0;
                                JSONObject jSONObject = new JSONObject();
                                int i4 = i2;
                                JSONObject jSONObjectPut = jSONObject.put("team_id", i4);
                                a1.f("put(...)", jSONObjectPut);
                                int i5 = i;
                                MainActivity mainActivity2 = mainActivity;
                                mainActivity2.q("delete_team", jSONObjectPut, new g3(mainActivity2, i4, i5, 0));
                                break;
                            default:
                                boolean z3 = MainActivity.z0;
                                JSONObject jSONObject2 = new JSONObject();
                                int i6 = i2;
                                JSONObject jSONObjectPut2 = jSONObject2.put("team_id", i6);
                                a1.f("put(...)", jSONObjectPut2);
                                int i7 = i;
                                MainActivity mainActivity3 = mainActivity;
                                mainActivity3.q("delete_team", jSONObjectPut2, new g3(mainActivity3, i6, i7, 1));
                                break;
                        }
                        return q6.c;
                    }
                });
                break;
            default:
                boolean z2 = MainActivity.z0;
                a aVar2 = a.a;
                String strF2 = a.f("team_delete_tag", "DELETE TEAM");
                final int i4 = this.c;
                String strG3 = a.g("team_delete_title", Integer.valueOf(i4));
                String strG4 = a.g("team_delete_desc", Integer.valueOf(i4), this.d);
                final int i5 = this.e;
                final MainActivity mainActivity2 = this.b;
                final int i6 = 0;
                MainActivity.P0(mainActivity2, strF2, strG3, strG4, new Function0() { // from class: o.s1
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() throws JSONException {
                        switch (i6) {
                            case 0:
                                boolean z3 = MainActivity.z0;
                                JSONObject jSONObject = new JSONObject();
                                int i7 = i5;
                                JSONObject jSONObjectPut = jSONObject.put("team_id", i7);
                                a1.f("put(...)", jSONObjectPut);
                                int i8 = i4;
                                MainActivity mainActivity3 = mainActivity2;
                                mainActivity3.q("delete_team", jSONObjectPut, new g3(mainActivity3, i7, i8, 0));
                                break;
                            default:
                                boolean z4 = MainActivity.z0;
                                JSONObject jSONObject2 = new JSONObject();
                                int i9 = i5;
                                JSONObject jSONObjectPut2 = jSONObject2.put("team_id", i9);
                                a1.f("put(...)", jSONObjectPut2);
                                int i10 = i4;
                                MainActivity mainActivity4 = mainActivity2;
                                mainActivity4.q("delete_team", jSONObjectPut2, new g3(mainActivity4, i9, i10, 1));
                                break;
                        }
                        return q6.c;
                    }
                });
                break;
        }
        return q6.c;
    }
}
