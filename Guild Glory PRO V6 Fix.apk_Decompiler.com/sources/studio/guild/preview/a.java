package studio.guild.preview;

import o.a1;
import o.b6;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b6 {
    public final SecureSessionStore.SessionState a;

    public a(SecureSessionStore.SessionState sessionState) {
        this.a = sessionState;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof a) && a1.b(this.a, ((a) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "Active(session=" + this.a + ")";
    }
}
