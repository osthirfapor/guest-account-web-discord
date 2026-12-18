package o;

import studio.guild.preview.BotForegroundService;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ BotForegroundService b;

    public /* synthetic */ h(BotForegroundService botForegroundService, int i) {
        this.a = i;
        this.b = botForegroundService;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.a) {
            case 0:
                boolean z = BotForegroundService.j;
                this.b.c();
                break;
            case 1:
                boolean z2 = BotForegroundService.j;
                this.b.c();
                break;
            case 2:
                boolean z3 = BotForegroundService.j;
                this.b.c();
                break;
            case 3:
                boolean z4 = BotForegroundService.j;
                this.b.c();
                break;
            case 4:
                boolean z5 = BotForegroundService.j;
                this.b.c();
                break;
            default:
                boolean z6 = BotForegroundService.j;
                this.b.c();
                break;
        }
    }
}
