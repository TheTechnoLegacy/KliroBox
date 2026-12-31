.class public final Lcom/techno/technoui/themes/common/util/SettingsButtonApp;
.super Ljava/lang/Object;
.source "SettingsButtonApp.java"

.field public final static KEY:Ljava/lang/String; = "settings_button_app"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    return-void
.end method

.method public static intent(Landroid/content/Context;)Landroid/content/Intent;
  .registers 4
  .prologue
  .line 34
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 35
    const-string v1, "android_40"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android_41"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android_41_43"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android_44"
  .line 36
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android_51"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  :L0
    const/4 v0, 1
  :L1
  .line 37
    if-eqz v0, :L5
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->picked(Landroid/content/Context;)Landroid/content/ComponentName;
    move-result-object v0
  :L2
  .line 38
    if-nez v0, :L6
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.SETTINGS"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  :L3
  .line 41
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
    return-object v0
  :L4
  .line 36
    const/4 v0, 0
    goto :L1
  :L5
  .line 37
    const/4 v0, 0
    goto :L2
  :L6
  .line 40
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.MAIN"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "android.intent.category.LAUNCHER"
  .line 39
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 0x200000
  .line 40
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
    goto :L3
.end method

.method public static picked(Landroid/content/Context;)Landroid/content/ComponentName;
  .catch Ljava/lang/Throwable; { :L0 .. :L5 } :L8
  .registers 5
  .prologue
    const/4 v1, 0
  :L0
  .line 21
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "settings_button_app"
    const/4 v3, 0
    invoke-interface { v0, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 22
    if-nez v0, :L3
    move-object v0, v1
  :L1
  .line 23
    if-nez v0, :L4
  :L2
  .line 29
    return-object v1
  :L3
  .line 22
    invoke-static { v0 }, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;
    move-result-object v0
    goto :L1
  :L4
  .line 26
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v2, v0, v3 }, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v2
  .line 27
    iget-boolean v3, v2, Landroid/content/pm/ActivityInfo;->enabled:Z
    if-eqz v3, :L7
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget-boolean v2, v2, Landroid/content/pm/ApplicationInfo;->enabled:Z
  :L5
    if-eqz v2, :L7
  :L6
    move-object v1, v0
    goto :L2
  :L7
    move-object v0, v1
    goto :L6
  :L8
  .line 28
    move-exception v0
    goto :L2
.end method
