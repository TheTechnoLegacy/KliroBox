.class public final Lcom/techno/technoui/themes/keylimepie/statusbar/KkAuto;
.super Ljava/lang/Object;
.source "KkAuto.java"

.field final static ATTR_IS_FLOATING:I = 16842839

.field final static ATTR_IS_TRANSLUCENT:I = 16842840

.field final static ATTR_SHOW_WALLPAPER:I = 16843410

.field final static ATTR_TRANSLUCENT_STATUS:I = 16843957

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    return-void
.end method

.method static flag(Landroid/content/res/Resources$Theme;ILandroid/util/TypedValue;)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 93
    invoke-virtual { p0, p1, p2, v0 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v1
    if-eqz v1, :L1
    iget v1, p2, Landroid/util/TypedValue;->data:I
    if-eqz v1, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public static onEvent(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L7 } :L4
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L8 .. :L9 } :L21
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L4
  .catch Ljava/lang/Throwable; { :L10 .. :L18 } :L4
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  :L0
  .line 33
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I
    move-result v0
    const/16 v3, 32
    if-eq v0, v3, :L2
  :L1
  .line 90
    return-void
  :L2
  .line 36
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 37
    const-string v3, "android_44"
    const-string v4, "theme"
    const-string v5, ""
    invoke-interface { v0, v4, v5 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
    const-string v3, "system_bar_transparent"
    const/4 v4, 0
    invoke-interface { v0, v3, v4 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :L3
    const-string v3, "kk_auto_opaque"
    const/4 v4, 1
  .line 38
    invoke-interface { v0, v3, v4 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L5
  :L3
  .line 39
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->auto(Z)V
    goto :L1
  :L4
  .line 88
    move-exception v0
    goto :L1
  :L5
  .line 42
    const-string v0, "keyguard"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
  .line 43
    if-eqz v0, :L6
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    move-result v0
    if-eqz v0, :L6
  .line 44
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->auto(Z)V
    goto :L1
  :L6
  .line 47
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v0
  .line 48
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;
    move-result-object v3
  .line 49
    if-eqz v0, :L1
    if-eqz v3, :L1
  .line 52
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
  .line 53
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L1
    const-string v4, "android"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L1
    const-string v4, "com.android.systemui"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L1
  .line 56
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
  :L7
    move-result-object v4
  :L8
  .line 59
    new-instance v5, Landroid/content/ComponentName;
    invoke-interface { v3 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v5, v0, v3 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v3, 0
    invoke-virtual { v4, v5, v3 }, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
  :L9
    move-result-object v3
  :L10
  .line 63
    new-instance v5, Landroid/content/Intent;
    const-string v6, "android.intent.action.MAIN"
    invoke-direct { v5, v6 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v6, "android.intent.category.HOME"
    invoke-virtual { v5, v6 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v5
  .line 64
    const/high16 v6, 0x10000
    invoke-virtual { v4, v5, v6 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v5
  .line 65
    if-eqz v5, :L11
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-eqz v6, :L11
    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    invoke-virtual { v0, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
  .line 66
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->auto(Z)V
    goto/16 :L1
  :L11
  .line 69
    iget-object v0, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    invoke-virtual { v4, v0 }, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;
    move-result-object v0
  .line 70
    invoke-virtual { v0 }, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;
    move-result-object v4
  .line 71
    const v0, 16974120
    const/4 v5, 1
    invoke-virtual { v4, v0, v5 }, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V
  .line 72
    invoke-virtual { v3 }, Landroid/content/pm/ActivityInfo;->getThemeResource()I
    move-result v0
  .line 73
    if-nez v0, :L12
  .line 74
    iget-object v0, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->theme:I
  :L12
  .line 76
    if-eqz v0, :L13
  .line 77
    const/4 v3, 1
    invoke-virtual { v4, v0, v3 }, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V
  :L13
  .line 79
    new-instance v3, Landroid/util/TypedValue;
    invoke-direct { v3 }, Landroid/util/TypedValue;-><init>()V
  .line 80
    const v0, 16842839
    invoke-static { v4, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/statusbar/KkAuto;->flag(Landroid/content/res/Resources$Theme;ILandroid/util/TypedValue;)Z
    move-result v0
    if-nez v0, :L1
  .line 83
    const v0, 16843957
    invoke-static { v4, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/statusbar/KkAuto;->flag(Landroid/content/res/Resources$Theme;ILandroid/util/TypedValue;)Z
    move-result v0
    if-nez v0, :L14
    const v0, 16843410
    invoke-static { v4, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/statusbar/KkAuto;->flag(Landroid/content/res/Resources$Theme;ILandroid/util/TypedValue;)Z
    move-result v0
    if-eqz v0, :L19
  :L14
    move v0, v1
  :L15
  .line 84
    if-nez v0, :L16
    const v5, 16842840
    invoke-static { v4, v5, v3 }, Lcom/techno/technoui/themes/keylimepie/statusbar/KkAuto;->flag(Landroid/content/res/Resources$Theme;ILandroid/util/TypedValue;)Z
    move-result v3
    if-nez v3, :L1
  :L16
  .line 87
    if-nez v0, :L20
    move v0, v1
  :L17
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->auto(Z)V
  :L18
    goto/16 :L1
  :L19
    move v0, v2
  .line 83
    goto :L15
  :L20
    move v0, v2
  .line 87
    goto :L17
  :L21
  .line 60
    move-exception v0
    goto/16 :L1
.end method
