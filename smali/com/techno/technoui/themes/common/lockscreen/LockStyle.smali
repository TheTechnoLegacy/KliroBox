.class public final Lcom/techno/technoui/themes/common/lockscreen/LockStyle;
.super Ljava/lang/Object;
.source "LockStyle.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 8
    return-void
.end method

.method public static of(Landroid/content/SharedPreferences;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 11
    const-string v0, "theme"
    const-string v1, "android_40"
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 12
    const-string v1, "android_10_22"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 13
    const-string v0, "20"
    const-string v1, "classic_era"
    const-string v2, "20"
    invoke-interface { p0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 14
    const-string v0, "android_1x"
  :L0
  .line 21
    return-object v0
  :L1
  .line 16
    const-string v0, "android_20"
    const-string v1, "lock_screen_style"
    const-string v2, "android_22"
    invoke-interface { p0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "android_20"
    goto :L0
  :L2
    const-string v0, "android_22"
    goto :L0
  :L3
  .line 18
    const-string v1, "android_41_43"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 19
    const-string v0, "android_42"
    goto :L0
.end method
