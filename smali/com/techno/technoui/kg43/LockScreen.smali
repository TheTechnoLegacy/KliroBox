.class public final Lcom/techno/technoui/kg43/LockScreen;
.super Ljava/lang/Object;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/kg43/LockScreen$Root;
  }
.end annotation

.field static inst:Lcom/techno/technoui/kg43/LockScreen;

.field attached:Z

.field final h:Landroid/os/Handler;

.field final rcv:Landroid/content/BroadcastReceiver;

.field root:Lcom/techno/technoui/kg43/LockScreen$Root;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field testMode:Z

.field final wm:Landroid/view/WindowManager;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 4
  .prologue
  .line 73
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->h:Landroid/os/Handler;
  .line 78
    new-instance v0, Lcom/techno/technoui/kg43/LockScreen$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/kg43/LockScreen$1;-><init>(Lcom/techno/technoui/kg43/LockScreen;)V
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->rcv:Landroid/content/BroadcastReceiver;
  .line 74
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 75
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->wm:Landroid/view/WindowManager;
  .line 76
    return-void
.end method

.method public static start(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 2
  .prologue
  .line 50
    invoke-static { }, Lcom/techno/technoui/kg43/LockScreen;->stop()V
  .line 51
    new-instance v0, Lcom/techno/technoui/kg43/LockScreen;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/kg43/LockScreen;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    sput-object v0, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
  .line 52
    sget-object v0, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->register()V
  .line 53
    return-void
.end method

.method public static stop()V
  .registers 1
  .prologue
  .line 56
    sget-object v0, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    if-eqz v0, :L0
  .line 57
    sget-object v0, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->unregister()V
  .line 58
    sget-object v0, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->hide()V
  .line 59
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
  :L0
  .line 61
    return-void
.end method

.method public static test()Z
  .registers 2
  .prologue
    const/4 v0, 1
  .line 65
    sget-object v1, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    if-nez v1, :L1
  .line 66
    const/4 v0, 0
  :L0
  .line 70
    return v0
  :L1
  .line 68
    sget-object v1, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    iput-boolean v0, v1, Lcom/techno/technoui/kg43/LockScreen;->testMode:Z
  .line 69
    sget-object v1, Lcom/techno/technoui/kg43/LockScreen;->inst:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v1 }, Lcom/techno/technoui/kg43/LockScreen;->show()V
    goto :L0
.end method

.method enabled()Z
  .registers 4
  .prologue
  .line 118
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_lock_screen"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method hide()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  .prologue
    const/4 v2, 0
  .line 178
    iget-boolean v0, p0, Lcom/techno/technoui/kg43/LockScreen;->attached:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
    if-eqz v0, :L1
  :L0
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 185
    iput-boolean v2, p0, Lcom/techno/technoui/kg43/LockScreen;->attached:Z
  .line 186
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
  .line 187
    iput-boolean v2, p0, Lcom/techno/technoui/kg43/LockScreen;->testMode:Z
  .line 188
    return-void
  :L2
  .line 181
    move-exception v0
    goto :L1
.end method

.method launch(Landroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 192
    const/high16 v0, 0x10200000
  :L0
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, p1 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 197
    return-void
  :L2
  .line 194
    move-exception v0
    goto :L1
.end method

.method locked()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 4
  :L0
  .prologue
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "keyguard"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
  .line 124
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 22
    if-lt v1, v2, :L2
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    move-result v0
  :L1
  .line 126
    return v0
  :L2
  .line 124
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z
  :L3
    move-result v0
    goto :L1
  :L4
  .line 125
    move-exception v0
  .line 126
    const/4 v0, 1
    goto :L1
.end method

.method prefs()Landroid/content/SharedPreferences;
  .registers 2
  .prologue
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/ics/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method register()V
  .registers 4
  .prologue
  .line 98
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 99
    const-string v1, "android.intent.action.SCREEN_ON"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 100
    const-string v1, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 101
    const-string v1, "android.intent.action.USER_PRESENT"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 102
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 103
    return-void
.end method

.method sbHeight()I
  .registers 5
  .prologue
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "status_bar_height"
    const-string v2, "dimen"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 132
    if-lez v0, :L1
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  :L0
    return v0
  :L1
    const/high16 v0, 0x41c80000
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    goto :L0
.end method

.method show()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 7
  .prologue
    const/4 v1, -1
  .line 136
    iget-boolean v0, p0, Lcom/techno/technoui/kg43/LockScreen;->attached:Z
    if-eqz v0, :L1
  :L0
  .line 175
    return-void
  :L1
  .line 139
    new-instance v0, Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v2, p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;-><init>(Landroid/content/Context;Lcom/techno/technoui/kg43/LockScreen;)V
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
  .line 140
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const v4, 17301768
    const/4 v5, -3
    move v2, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 144
    const/16 v1, 51
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 145
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen;->sbHeight()I
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 146
    new-instance v1, Landroid/util/DisplayMetrics;
    invoke-direct { v1 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 147
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen;->wm:Landroid/view/WindowManager;
    invoke-interface { v2 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V
  .line 148
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I
  :L2
  .line 150
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen;->wm:Landroid/view/WindowManager;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
    invoke-interface { v1, v2, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 151
    const/4 v1, 1
    iput-boolean v1, p0, Lcom/techno/technoui/kg43/LockScreen;->attached:Z
  .line 153
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 154
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
  .line 155
    iget-object v3, p0, Lcom/techno/technoui/kg43/LockScreen;->h:Landroid/os/Handler;
    new-instance v4, Lcom/techno/technoui/kg43/LockScreen$2;
    invoke-direct { v4, p0, v2, v1, v0 }, Lcom/techno/technoui/kg43/LockScreen$2;-><init>(Lcom/techno/technoui/kg43/LockScreen;Landroid/view/View;ILandroid/view/WindowManager$LayoutParams;)V
    invoke-virtual { v3, v4 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L3
    goto :L0
  :L4
  .line 172
    move-exception v0
  .line 173
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->root:Lcom/techno/technoui/kg43/LockScreen$Root;
    goto :L0
.end method

.method unregister()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 111
    return-void
  :L2
  .line 108
    move-exception v0
    goto :L1
.end method
