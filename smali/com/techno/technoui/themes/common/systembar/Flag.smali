.class public final Lcom/techno/technoui/themes/common/systembar/Flag;
.super Ljava/lang/Object;
.source "Flag.java"


# static fields
.field static final PAT:Ljava/util/regex/Pattern;

.field static final SLOTS:Ljava/lang/String; = "rotate,headset,bluetooth,alarm_clock,volume,zen,hotspot,cast,managed_profile,nfc,sync_failing,vpn,wifi,mobile,airplane,ethernet,call_strength,data_saver,location,speakerphone,tty,battery,clock,no_sim,mute,volte,ims_volte,wifi_calling,phone_evdo_signal,phone_signal,secure,screen_record,privacy,satellite,hearing_aid,nfc,alarm,stopwatch"

.field static final WATCH:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field static alt:Z

.field static applied:I

.field static firstColor:Ljava/lang/String;

.field static lastTick:J

.field static running:Z

.field static volatile want:I

.field static watching:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, -0x1

    .line 17
    const-string v0, "^(?!.*(keyguard|lockscreen|shade|qs_|volume|media|dialog|screenshot|biometric|udfps|wallpaper|notification_row|notification_shade|ongoing_activity|call_chip)).*(light_mode_icon|dark_mode_icon|^status_bar|notification_icon|batterymeter|battery|clock|percent|status_icon|statusbar|system_icon|signal).*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/techno/technoui/themes/common/systembar/Flag;->PAT:Ljava/util/regex/Pattern;

    .line 77
    sput v1, Lcom/techno/technoui/themes/common/systembar/Flag;->want:I

    .line 79
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/Flag$1;

    invoke-direct {v0}, Lcom/techno/technoui/themes/common/systembar/Flag$1;-><init>()V

    sput-object v0, Lcom/techno/technoui/themes/common/systembar/Flag;->WATCH:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 118
    sput v1, Lcom/techno/technoui/themes/common/systembar/Flag;->applied:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static app()Landroid/content/Context;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 53
    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 54
    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    :goto_0
    return-object v0

    .line 55
    :catch_0
    move-exception v0

    move-object v0, v1

    .line 56
    goto :goto_0
.end method

.method static apply(Z)V
    .locals 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 194
    .line 196
    :try_start_0
    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->app()Landroid/content/Context;

    move-result-object v2

    .line 197
    invoke-static {v2}, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 198
    invoke-static {v2}, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "use_notification_panel"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_1

    :goto_0
    move v2, v0

    .line 202
    :goto_1
    if-eqz p0, :cond_2

    const-string v0, "notification-icons system-icons clock home back recents search"

    move-object v1, v0

    .line 203
    :goto_2
    if-eqz v2, :cond_3

    const-string v0, " statusbar-expansion quick-settings"

    .line 204
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    .line 205
    const-string v0, "cmd statusbar send-disable-flag none 2>&1"

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/Flag;->su(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    :cond_0
    :goto_4
    new-instance v0, Lcom/techno/technoui/themes/common/systembar/Flag$4;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/common/systembar/Flag$4;-><init>(Z)V

    .line 263
    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/systembar/Flag$4;->go()V

    .line 264
    return-void

    :cond_1
    move v0, v1

    .line 198
    goto :goto_0

    .line 199
    :catch_0
    move-exception v0

    move v2, v1

    goto :goto_1

    .line 202
    :cond_2
    const-string v0, ""

    move-object v1, v0

    goto :goto_2

    .line 203
    :cond_3
    const-string v0, ""

    goto :goto_3

    .line 207
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd statusbar send-disable-flag "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 2>&1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/techno/technoui/themes/common/systembar/Flag;->su(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 208
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "back"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd statusbar send-disable-flag "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " back"

    const-string v5, ""

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>&1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/Flag;->su(Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_4
.end method

.method static colors(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 28
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 30
    const/4 v0, 0x1

    move v3, v0

    :goto_0
    const/16 v0, 0x30

    if-gt v3, v0, :cond_3

    move v2, v1

    move v0, v1

    .line 32
    :goto_1
    const/16 v6, 0x4000

    if-ge v2, v6, :cond_0

    const/16 v6, 0x190

    if-ge v0, v6, :cond_0

    .line 33
    const/high16 v6, 0x7f000000

    shl-int/lit8 v7, v3, 0x10

    or-int/2addr v6, v7

    or-int/2addr v6, v2

    .line 35
    :try_start_0
    const-string v7, "color"

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-nez v0, :cond_1

    .line 30
    :cond_0
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    .line 39
    :cond_1
    :try_start_1
    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    .line 40
    sget-object v6, Lcom/techno/technoui/themes/common/systembar/Flag;->PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 41
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :cond_2
    move v0, v1

    .line 32
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 43
    :catch_0
    move-exception v6

    .line 44
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 48
    :cond_3
    return-object v4

    .line 43
    :catch_1
    move-exception v0

    move v0, v1

    goto :goto_3
.end method

.method public static refresh()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 94
    const-class v2, Lcom/techno/technoui/themes/common/systembar/Flag;

    monitor-enter v2

    .line 95
    :try_start_0
    sget v0, Lcom/techno/technoui/themes/common/systembar/Flag;->applied:I

    const/4 v3, -0x1

    if-ne v0, v3, :cond_1

    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/Flag;->running:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 96
    :goto_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    if-eqz v0, :cond_0

    .line 98
    invoke-static {v1}, Lcom/techno/technoui/themes/common/systembar/Flag;->set(Z)V

    .line 100
    :cond_0
    return-void

    :cond_1
    move v0, v1

    .line 95
    goto :goto_0

    .line 96
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static declared-synchronized set(Z)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 123
    const-class v3, Lcom/techno/technoui/themes/common/systembar/Flag;

    monitor-enter v3

    :try_start_0
    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->watch()V

    .line 124
    if-eqz p0, :cond_0

    move v2, v0

    :goto_0
    sput v2, Lcom/techno/technoui/themes/common/systembar/Flag;->want:I

    .line 125
    sget-boolean v2, Lcom/techno/technoui/themes/common/systembar/Flag;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 159
    :goto_1
    monitor-exit v3

    return-void

    :cond_0
    move v2, v1

    .line 124
    goto :goto_0

    .line 128
    :cond_1
    const/4 v2, 0x1

    :try_start_1
    sput-boolean v2, Lcom/techno/technoui/themes/common/systembar/Flag;->running:Z

    .line 129
    if-nez p0, :cond_2

    .line 130
    :goto_2
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/techno/technoui/themes/common/systembar/Flag$2;

    invoke-direct {v2, v0}, Lcom/techno/technoui/themes/common/systembar/Flag$2;-><init>(Z)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 158
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 123
    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_2
    move v0, v1

    .line 129
    goto :goto_2
.end method

.method static su(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .prologue
    .line 62
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "su"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 64
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 65
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 67
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 68
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 72
    :catch_0
    move-exception v0

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "su failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    .line 70
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 71
    const-string v0, "UTF-8"

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_1
.end method

.method public static tick()V
    .locals 10

    .prologue
    const/4 v0, 0x1

    .line 168
    const-class v1, Lcom/techno/technoui/themes/common/systembar/Flag;

    monitor-enter v1

    .line 169
    :try_start_0
    sget-object v2, Lcom/techno/technoui/themes/common/systembar/Flag;->firstColor:Ljava/lang/String;

    .line 170
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 171
    sget v3, Lcom/techno/technoui/themes/common/systembar/Flag;->applied:I

    if-ne v3, v0, :cond_0

    if-eqz v2, :cond_0

    sget-wide v6, Lcom/techno/technoui/themes/common/systembar/Flag;->lastTick:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x9c4

    cmp-long v3, v6, v8

    if-gez v3, :cond_1

    .line 172
    :cond_0
    monitor-exit v1

    .line 191
    :goto_0
    return-void

    .line 174
    :cond_1
    sput-wide v4, Lcom/techno/technoui/themes/common/systembar/Flag;->lastTick:J

    .line 175
    sget-boolean v3, Lcom/techno/technoui/themes/common/systembar/Flag;->alt:Z

    if-nez v3, :cond_2

    :goto_1
    sput-boolean v0, Lcom/techno/technoui/themes/common/systembar/Flag;->alt:Z

    .line 176
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/Flag;->alt:Z

    if-eqz v0, :cond_3

    const-string v0, "0x01000000"

    .line 178
    :goto_2
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/techno/technoui/themes/common/systembar/Flag$3;

    invoke-direct {v3, v2, v0}, Lcom/techno/technoui/themes/common/systembar/Flag$3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 190
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 175
    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    .line 176
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 177
    :cond_3
    const-string v0, "0x00000000"

    goto :goto_2
.end method

.method public static watch()V
    .locals 2

    .prologue
    .line 103
    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/Flag;->watching:Z

    if-eqz v0, :cond_1

    .line 116
    :cond_0
    :goto_0
    return-void

    .line 106
    :cond_1
    invoke-static {}, Lcom/techno/technoui/themes/common/systembar/Flag;->app()Landroid/content/Context;

    move-result-object v0

    .line 107
    if-eqz v0, :cond_0

    .line 111
    :try_start_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Lcom/techno/technoui/themes/common/systembar/Flag;->WATCH:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 112
    const/4 v0, 0x1

    sput-boolean v0, Lcom/techno/technoui/themes/common/systembar/Flag;->watching:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 113
    :catch_0
    move-exception v0

    goto :goto_0
.end method
