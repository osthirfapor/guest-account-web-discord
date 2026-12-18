package o;

import kotlin.jvm.functions.Function1;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Function1 {
    public final /* synthetic */ int a;
    public final /* synthetic */ BotForegroundService b;

    public /* synthetic */ f(BotForegroundService botForegroundService, int i) {
        this.a = i;
        this.b = botForegroundService;
    }

    @Override // kotlin.jvm.functions.Function1
    public final Object invoke(Object obj) {
        JSONObject jSONObject = (JSONObject) obj;
        switch (this.a) {
            case 0:
                boolean z = BotForegroundService.j;
                a1.g("it", jSONObject);
                BotForegroundService botForegroundService = this.b;
                botForegroundService.d.post(new h(botForegroundService, 0));
                break;
            case 1:
                a1.g("it", jSONObject);
                BotForegroundService botForegroundService2 = this.b;
                botForegroundService2.d.post(new h(botForegroundService2, 2));
                break;
            case 2:
                a1.g("it", jSONObject);
                BotForegroundService botForegroundService3 = this.b;
                botForegroundService3.d.post(new h(botForegroundService3, 4));
                break;
            case 3:
                a1.g("it", jSONObject);
                BotForegroundService botForegroundService4 = this.b;
                botForegroundService4.d.post(new h(botForegroundService4, 3));
                break;
            default:
                a1.g("it", jSONObject);
                BotForegroundService botForegroundService5 = this.b;
                botForegroundService5.d.post(new h(botForegroundService5, 5));
                break;
        }
        return q6.c;
    }
}
