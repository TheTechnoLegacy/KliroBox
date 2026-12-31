.class public Lcom/techno/technoui/themes/common/systembar/Flag$1;
.super Ljava/lang/Object;
.source "Flag.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/common/systembar/Flag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 83
    const-string v1, "use_notification_panel"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "system_bar_method"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 84
    :cond_0
    const-class v1, Lcom/techno/technoui/themes/common/systembar/Flag;

    monitor-enter v1

    .line 85
    const/4 v2, -0x2

    :try_start_0
    sput v2, Lcom/techno/technoui/themes/common/systembar/Flag;->applied:I

    .line 86
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    sget v1, Lcom/techno/technoui/themes/common/systembar/Flag;->want:I

    if-ne v1, v0, :cond_2

    :goto_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/Flag;->set(Z)V

    .line 89
    :cond_1
    return-void

    .line 86
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 87
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method
