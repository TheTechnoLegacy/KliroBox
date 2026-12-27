.class public final Lcom/techno/technoui/themes/common/lockscreen/IcsRoot;
.super Ljava/lang/Object;
.source "IcsRoot.java"

.method constructor <init>()V
  .registers 1
  .prologue
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
  .registers 4
  .prologue
  .line 9
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_screen_root"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method
