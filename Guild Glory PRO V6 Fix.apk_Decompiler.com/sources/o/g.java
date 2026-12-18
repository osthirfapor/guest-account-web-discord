package o;

import java.util.Map;
import kotlin.jvm.functions.Function1;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Function1 {
    public final /* synthetic */ int a;

    public /* synthetic */ g(int i) {
        this.a = i;
    }

    @Override // kotlin.jvm.functions.Function1
    public final Object invoke(Object obj) {
        switch (this.a) {
            case 0:
                boolean z = BotForegroundService.j;
                a1.g("<unused var>", (JSONObject) obj);
                return q6.c;
            default:
                return SecureRuntime.directKeyServerRequest$lambda$2$lambda$0((Map.Entry) obj);
        }
    }
}
