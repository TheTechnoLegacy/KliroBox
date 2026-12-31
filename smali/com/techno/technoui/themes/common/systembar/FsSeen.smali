.class public final Lcom/techno/technoui/themes/common/systembar/FsSeen;
.super Ljava/lang/Object;
.source "FsSeen.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 12
    const-string v1, "fs_seen"
    const/4 v2, 0
    invoke-virtual { p0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const/4 v2, 0
    invoke-interface { v1, p1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
  :L1
    move-result v0
  :L2
  .line 14
    return v0
  :L3
  .line 13
    move-exception v1
    goto :L2
.end method

.method public static save(Landroid/content/Context;Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 20
    const-string v0, "fs_seen"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 21
    const/4 v1, 0
    invoke-interface { v0, p1, v1 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-nez v1, :L1
  .line 22
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const/4 v1, 1
    invoke-interface { v0, p1, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
  .line 27
    return-void
  :L2
  .line 24
    move-exception v0
    goto :L1
.end method
