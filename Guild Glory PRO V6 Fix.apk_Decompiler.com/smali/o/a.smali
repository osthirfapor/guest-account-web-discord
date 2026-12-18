###### Class o.a (o.a)
.class public final Lo/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo/a;

.field public static final b:Ljava/util/List;

.field public static volatile c:Ljava/lang/String;

.field public static volatile d:Ljava/lang/Object;

.field public static volatile e:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 31

    new-instance v0, Lo/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo/a;->a:Lo/a;

    new-instance v0, Lo/c1;

    const/4 v6, 0x0

    const-string v2, "en"

    const-string v3, "English"

    const-string v4, "English"

    const-string v5, "EN"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v2, Lo/c1;

    const/4 v12, 0x0

    const-string v8, "hi"

    const-string v9, "\u0939\u093f\u0928\u094d\u0926\u0940"

    const-string v10, "Hindi"

    const-string v11, "HI"

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v3, Lo/c1;

    const/16 v18, 0x0

    const-string v14, "bn"

    const-string v15, "\u09ac\u09be\u0982\u09b2\u09be"

    const-string v16, "Bengali"

    const-string v17, "BN"

    move-object v13, v3

    invoke-direct/range {v13 .. v18}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v10, Lo/c1;

    const/4 v9, 0x0

    const-string v5, "id"

    const-string v6, "Bahasa Indonesia"

    const-string v7, "Indonesian"

    const-string v8, "ID"

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v5, Lo/c1;

    const/16 v16, 0x0

    const-string v12, "ms"

    const-string v13, "Bahasa Melayu"

    const-string v14, "Malay"

    const-string v15, "MS"

    move-object v11, v5

    invoke-direct/range {v11 .. v16}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v6, Lo/c1;

    const/16 v22, 0x0

    const-string v18, "th"

    const-string v19, "\u0e44\u0e17\u0e22"

    const-string v20, "Thai"

    const-string v21, "TH"

    move-object/from16 v17, v6

    invoke-direct/range {v17 .. v22}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v7, Lo/c1;

    const/16 v16, 0x0

    const-string v12, "vi"

    const-string v13, "Ti\u1ebfng Vi\u1ec7t"

    const-string v14, "Vietnamese"

    const-string v15, "VI"

    move-object v11, v7

    invoke-direct/range {v11 .. v16}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v8, Lo/c1;

    const/16 v22, 0x0

    const-string v18, "tl"

    const-string v19, "Filipino"

    const-string v20, "Filipino"

    const-string v21, "TL"

    move-object/from16 v17, v8

    invoke-direct/range {v17 .. v22}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v9, Lo/c1;

    const-string v13, "\u0627\u0631\u062f\u0648"

    const-string v14, "Urdu"

    const-string v12, "ur"

    const-string v15, "UR"

    const/16 v16, 0x1

    move-object v11, v9

    invoke-direct/range {v11 .. v16}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v11, Lo/c1;

    const-string v19, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    const-string v20, "Arabic"

    const-string v18, "ar"

    const-string v21, "AR"

    const/16 v22, 0x1

    move-object/from16 v17, v11

    invoke-direct/range {v17 .. v22}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v18, Lo/c1;

    const/16 v17, 0x0

    const-string v13, "pt"

    const-string v14, "Portugu\u00eas"

    const-string v15, "Portuguese"

    const-string v16, "PT"

    move-object/from16 v12, v18

    invoke-direct/range {v12 .. v17}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v12, Lo/c1;

    const/16 v24, 0x0

    const-string v20, "es"

    const-string v21, "Espa\u00f1ol"

    const-string v22, "Spanish"

    const-string v23, "ES"

    move-object/from16 v19, v12

    invoke-direct/range {v19 .. v24}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v13, Lo/c1;

    const/16 v30, 0x0

    const-string v26, "zh"

    const-string v27, "\u7e41\u9ad4\u4e2d\u6587"

    const-string v28, "Chinese"

    const-string v29, "ZH"

    move-object/from16 v25, v13

    invoke-direct/range {v25 .. v30}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v14, Lo/c1;

    const/16 v24, 0x0

    const-string v20, "ru"

    const-string v21, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v22, "Russian"

    const-string v23, "RU"

    move-object/from16 v19, v14

    invoke-direct/range {v19 .. v24}, Lo/c1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v1, v0

    move-object v4, v10

    move-object v10, v11

    move-object/from16 v11, v18

    filled-new-array/range {v1 .. v14}, [Lo/c1;

    move-result-object v0

    invoke-static {v0}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lo/a;->b:Ljava/util/List;

    const-string v0, "en"

    sput-object v0, Lo/a;->c:Ljava/lang/String;

    sget-object v0, Lo/w;->a:Lo/w;

    sput-object v0, Lo/a;->d:Ljava/lang/Object;

    sput-object v0, Lo/a;->e:Ljava/util/Map;

    return-void
.end method

.method public static b(Ljava/lang/String;)Lo/c1;
    .registers 5

    const-string v0, "code"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toLowerCase(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lo/a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lo/c1;

    iget-object v3, v3, Lo/c1;->a:Ljava/lang/String;

    invoke-static {v3, p0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_3a

    :cond_39
    const/4 v2, 0x0

    :goto_3a
    check-cast v2, Lo/c1;

    if-nez v2, :cond_45

    invoke-static {v0}, Lo/l;->v(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lo/c1;

    :cond_45
    return-object v2
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    const-string v0, "preview"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "manual_lang_selected"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "preferred_lang"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const-string v4, "toLowerCase(...)"

    const-string v5, "ROOT"

    if-eqz v1, :cond_33

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_33

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v5, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_34

    :cond_33
    move-object v1, v3

    :goto_34
    if-nez v1, :cond_37

    move-object v1, v2

    :cond_37
    sget-object v6, Lo/a;->b:Ljava/util/List;

    if-eqz v0, :cond_5d

    if-eqz v6, :cond_44

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_44

    goto :goto_5d

    :cond_44
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_48
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lo/c1;

    iget-object v7, v7, Lo/c1;->a:Ljava/lang/String;

    invoke-static {v7, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    return-object v1

    :cond_5d
    :goto_5d
    const-string v0, "detected_lang"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7b

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7b

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v5, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_7b
    if-nez v3, :cond_7e

    goto :goto_7f

    :cond_7e
    move-object v2, v3

    :goto_7f
    if-eqz v6, :cond_88

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_88

    goto :goto_a1

    :cond_88
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo/c1;

    iget-object v0, v0, Lo/c1;->a:Ljava/lang/String;

    invoke-static {v0, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    return-object v2

    :cond_a1
    :goto_a1
    if-eqz v6, :cond_aa

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_aa

    goto :goto_c3

    :cond_aa
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_ae
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo/c1;

    iget-object v0, v0, Lo/c1;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    return-object v1

    :cond_c3
    :goto_c3
    const-string p0, "en"

    return-object p0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
    .registers 5

    const-string v0, "lang/"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const-string p1, "open(...)"

    invoke-static {p1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lo/k;->a:Ljava/nio/charset/Charset;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    new-instance p0, Ljava/io/BufferedReader;

    const/16 p1, 0x2000

    invoke-direct {p0, v0, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_2e
    .catchall {:try_start_2 .. :try_end_2e} :catchall_65

    :try_start_2e
    invoke-static {p0}, Lo/a1;->k(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p1
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_5e

    const/4 v0, 0x0

    :try_start_33
    invoke-static {p0, v0}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_48
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5d
    .catchall {:try_start_33 .. :try_end_5d} :catchall_65

    goto :goto_48

    :catchall_5e
    move-exception p1

    :try_start_5f
    throw p1
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_60

    :catchall_60
    move-exception v0

    :try_start_61
    invoke-static {p0, p1}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_65

    :catchall_65
    sget-object p1, Lo/w;->a:Lo/w;

    :cond_67
    return-object p1
.end method

.method public static e(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "en"

    sparse-switch v0, :sswitch_data_242

    goto/16 :goto_240

    :sswitch_23
    const-string v0, "YE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_2d
    const-string v0, "VN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    goto/16 :goto_240

    :cond_37
    const-string v1, "vi"

    goto/16 :goto_240

    :sswitch_3b
    const-string v0, "VE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_45
    const-string v0, "UZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_4f
    const-string v0, "UY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_59
    const-string v0, "UA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_63
    const-string v0, "TW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a1

    goto/16 :goto_240

    :sswitch_6d
    const-string v0, "TN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_77
    const-string v0, "TM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_81
    const-string v0, "TJ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_8b
    const-string v0, "TH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_95

    goto/16 :goto_240

    :cond_95
    const-string v1, "th"

    goto/16 :goto_240

    :sswitch_99
    const-string v0, "SY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_a3
    const-string v0, "SA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_ad
    const-string v0, "RU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_b7
    const-string v0, "QA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_c1
    const-string v0, "PY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_cb
    const-string v0, "PS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_d5
    const-string v0, "PK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_df

    goto/16 :goto_240

    :cond_df
    const-string v1, "ur"

    goto/16 :goto_240

    :sswitch_e3
    const-string v0, "PH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ed

    goto/16 :goto_240

    :cond_ed
    const-string v1, "tl"

    goto/16 :goto_240

    :sswitch_f1
    const-string v0, "PE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_fb
    const-string v0, "OM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_105
    const-string v0, "MY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10f

    goto/16 :goto_240

    :cond_10f
    const-string v1, "ms"

    goto/16 :goto_240

    :sswitch_113
    const-string v0, "MX"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_11d
    const-string v0, "MO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a1

    goto/16 :goto_240

    :sswitch_127
    const-string v0, "MD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_131
    const-string v0, "MA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_13b
    const-string v0, "LY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_145
    const-string v0, "LB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_14f
    const-string v0, "KZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_159
    const-string v0, "KW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_163
    const-string v0, "KG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_16d
    const-string v0, "JO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_177
    const-string v0, "IQ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_181
    const-string v0, "IN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto/16 :goto_240

    :sswitch_189
    const-string v0, "ID"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_193

    goto/16 :goto_240

    :cond_193
    const-string v1, "id"

    goto/16 :goto_240

    :sswitch_197
    const-string v0, "HK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a1

    goto/16 :goto_240

    :cond_1a1
    const-string v1, "zh"

    goto/16 :goto_240

    :sswitch_1a5
    const-string v0, "GE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto/16 :goto_240

    :sswitch_1af
    const-string v0, "EG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_1b9
    const-string v0, "EC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_1c3
    const-string v0, "DZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto/16 :goto_240

    :sswitch_1cd
    const-string v0, "CO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_1d7
    const-string v0, "CL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto/16 :goto_240

    :sswitch_1e1
    const-string v0, "BY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto :goto_240

    :sswitch_1ea
    const-string v0, "BR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f3

    goto :goto_240

    :cond_1f3
    const-string v1, "pt"

    goto :goto_240

    :sswitch_1f6
    const-string v0, "BO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto :goto_240

    :sswitch_1ff
    const-string v0, "BH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto :goto_240

    :sswitch_208
    const-string v0, "BD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_211

    goto :goto_240

    :cond_211
    const-string v1, "bn"

    goto :goto_240

    :sswitch_214
    const-string v0, "AZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto :goto_240

    :sswitch_21d
    const-string v0, "AR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_226

    goto :goto_240

    :cond_226
    const-string v1, "es"

    goto :goto_240

    :sswitch_229
    const-string v0, "AM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_232

    goto :goto_240

    :cond_232
    const-string v1, "ru"

    goto :goto_240

    :sswitch_235
    const-string v0, "AE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23e

    goto :goto_240

    :cond_23e
    const-string v1, "ar"

    :goto_240
    return-object v1

    nop

    :sswitch_data_242
    .sparse-switch
        0x824 -> :sswitch_235
        0x82c -> :sswitch_229
        0x831 -> :sswitch_21d
        0x839 -> :sswitch_214
        0x842 -> :sswitch_208
        0x846 -> :sswitch_1ff
        0x84d -> :sswitch_1f6
        0x850 -> :sswitch_1ea
        0x857 -> :sswitch_1e1
        0x869 -> :sswitch_1d7
        0x86c -> :sswitch_1cd
        0x896 -> :sswitch_1c3
        0x89e -> :sswitch_1b9
        0x8a2 -> :sswitch_1af
        0x8de -> :sswitch_1a5
        0x903 -> :sswitch_197
        0x91b -> :sswitch_189
        0x925 -> :sswitch_181
        0x928 -> :sswitch_177
        0x945 -> :sswitch_16d
        0x95c -> :sswitch_163
        0x96c -> :sswitch_159
        0x96f -> :sswitch_14f
        0x976 -> :sswitch_145
        0x98d -> :sswitch_13b
        0x994 -> :sswitch_131
        0x997 -> :sswitch_127
        0x9a2 -> :sswitch_11d
        0x9ab -> :sswitch_113
        0x9ac -> :sswitch_105
        0x9de -> :sswitch_fb
        0x9f5 -> :sswitch_f1
        0x9f8 -> :sswitch_e3
        0x9fb -> :sswitch_d5
        0xa03 -> :sswitch_cb
        0xa09 -> :sswitch_c1
        0xa10 -> :sswitch_b7
        0xa43 -> :sswitch_ad
        0xa4e -> :sswitch_a3
        0xa66 -> :sswitch_99
        0xa74 -> :sswitch_8b
        0xa76 -> :sswitch_81
        0xa79 -> :sswitch_77
        0xa7a -> :sswitch_6d
        0xa83 -> :sswitch_63
        0xa8c -> :sswitch_59
        0xaa4 -> :sswitch_4f
        0xaa5 -> :sswitch_45
        0xaaf -> :sswitch_3b
        0xab8 -> :sswitch_2d
        0xb0c -> :sswitch_23
    .end sparse-switch
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "key"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "fallback"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lo/a;->e:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    :goto_1d
    if-nez v0, :cond_20

    goto :goto_22

    :cond_20
    move-object p1, v0

    goto :goto_37

    :cond_22
    :goto_22
    sget-object v0, Lo/a;->d:Ljava/lang/Object;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_33

    move-object v1, p0

    :cond_33
    if-nez v1, :cond_36

    goto :goto_37

    :cond_36
    move-object p1, v1

    :goto_37
    return-object p1
.end method

.method public static varargs g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 9

    invoke-static {p0, p0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v1, v0, :cond_32

    aget-object v3, p1, v1

    add-int/lit8 v4, v2, 0x1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "{"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2a

    :cond_28
    const-string v3, ""

    :cond_2a
    invoke-static {p0, v2, v3}, Lo/m6;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    move v2, v4

    goto :goto_7

    :cond_32
    return-object p0
.end method


# virtual methods
.method public final declared-synchronized a(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    monitor-enter p0

    :try_start_1
    sget-object v0, Lo/a;->d:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "en"

    invoke-static {p1, v0}, Lo/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lo/a;->d:Ljava/lang/Object;

    goto :goto_14

    :catchall_12
    move-exception p1

    goto :goto_3f

    :cond_14
    :goto_14
    invoke-static {p1}, Lo/a;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lo/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    sget-object v1, Lo/a;->e:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3b

    :cond_28
    const-string v1, "en"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    sget-object p1, Lo/a;->d:Ljava/lang/Object;

    goto :goto_37

    :cond_33
    invoke-static {p1, v0}, Lo/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    :goto_37
    sput-object p1, Lo/a;->e:Ljava/util/Map;

    sput-object v0, Lo/a;->c:Ljava/lang/String;

    :cond_3b
    sget-object p1, Lo/a;->c:Ljava/lang/String;
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_12

    monitor-exit p0

    return-object p1

    :goto_3f
    :try_start_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_12

    throw p1
.end method

.method public final declared-synchronized h(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 8

    monitor-enter p0

    :try_start_1
    sget-object v0, Lo/a;->c:Ljava/lang/String;

    invoke-static {p2}, Lo/a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "preview"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "detected_lang"

    invoke-interface {v3, v4, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "manual_lang_selected"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "preferred_lang"

    invoke-interface {v3, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_28

    :catchall_26
    move-exception p1

    goto :goto_37

    :cond_28
    :goto_28
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0, p1}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_26

    xor-int/lit8 p1, p1, 0x1

    monitor-exit p0

    return p1

    :goto_37
    :try_start_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_26

    throw p1
.end method
