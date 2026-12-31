.class public final Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
.super Ljava/lang/Object;
.source "LockScreen.java"

.field static inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.field attached:Z

.field bypassGate:Z

.field public focusWidget:I

.field gate:Landroid/view/View;

.field gateDirect:Z

.field final h:Landroid/os/Handler;

.field held:Z

.field leftAt:J

.field pendingLaunch:Landroid/content/Intent;

.field final rcv:Landroid/content/BroadcastReceiver;

.field root:Landroid/view/View;

.field slide:Landroid/view/View;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field testMode:Z

.field public unlocked:Z

.field final wm:Landroid/view/WindowManager;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 4
  .prologue
  .line 159
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->h:Landroid/os/Handler;
  .line 164
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->rcv:Landroid/content/BroadcastReceiver;
  .line 257
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
  .line 160
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 161
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->wm:Landroid/view/WindowManager;
  .line 162
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 1
  .prologue
  .line 50
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->left()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 1
  .prologue
  .line 50
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->removeGate()V
    return-void
.end method

.method public static holding()Z
  .registers 2
  .prologue
  .line 90
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 91
    if-eqz v0, :L1
    iget-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
    if-eqz v1, :L1
    iget-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-nez v1, :L1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->enabled()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private left()V
  .registers 2
  .prologue
  .line 102
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->enabled()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 113
    return-void
  :L1
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 106
    if-eqz v0, :L2
  .line 107
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->hasWindowFocus()Z
    move-result v0
    if-nez v0, :L0
  .line 110
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  :L2
  .line 112
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->comeBack()V
    goto :L0
.end method

.method private removeGate()V
  .registers 3
  .prologue
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    if-eqz v0, :L1
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 327
    if-eqz v0, :L0
  .line 328
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
  .line 330
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
  :L1
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    if-eqz v0, :L2
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L2
  .line 335
    return-void
.end method

.method public static start(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 2
  .prologue
  .line 65
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->stop()V
  .line 66
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 67
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->register()V
  .line 68
    return-void
.end method

.method public static stay()V
  .registers 1
  .prologue
  .line 96
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->holding()Z
    move-result v0
    if-eqz v0, :L0
  .line 97
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->left()V
  :L0
  .line 99
    return-void
.end method

.method public static stop()V
  .registers 1
  .prologue
  .line 71
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
  .line 72
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unregister()V
  .line 73
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
  .line 74
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  :L0
  .line 76
    return-void
.end method

.method public static test()Z
  .registers 2
  .prologue
    const/4 v0, 1
  .line 80
    sget-object v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-nez v1, :L1
  .line 81
    const/4 v0, 0
  :L0
  .line 85
    return v0
  :L1
  .line 83
    sget-object v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v0, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
  .line 84
    sget-object v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->show()V
    goto :L0
.end method

.method cancelGate()V
  .registers 3
  .prologue
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gateDirect:Z
    if-eqz v0, :L1
  :L0
  .line 362
    return-void
  :L1
  .line 342
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->removeGate()V
  .line 343
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    if-eqz v0, :L2
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 347
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    if-eqz v0, :L3
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->onPause()V
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->onResume()V
  :L2
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v0, :L4
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->rearm()V
    goto :L0
  :L3
  .line 350
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    if-eqz v0, :L2
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->onPause()V
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->onResume()V
    goto :L2
  :L4
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L5
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->rearm()V
    goto :L0
  :L5
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    if-eqz v0, :L0
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->rearm()V
    goto :L0
.end method

.method comeBack()V
  .registers 6
  .prologue
    const/4 v4, 0
    const/4 v3, 0
    const/4 v2, 1
  .line 120
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    if-eqz v0, :L1
  :L0
  .line 157
    return-void
  :L1
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_screen_root"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 23
    if-lt v0, v1, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
  :L2
  .line 124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->show()V
    goto :L0
  :L3
  .line 127
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 128
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
  .line 129
    iput-boolean v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
  .line 130
    iput-boolean v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->bypassGate:Z
  .line 131
    iput-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 132
    iput-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
  .line 133
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 156
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method enabled()Z
  .registers 4
  .prologue
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_lock_screen"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method gateNeeded()Z
  .registers 2
  .prologue
  .line 268
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->bypassGate:Z
    if-nez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hasRealPattern()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method hasRealPattern()Z
  .registers 2
  .prologue
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method hide()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 442
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
  .line 443
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 444
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 446
    if-eqz v0, :L0
  .line 447
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->close()V
  :L0
  .line 449
    return-void
.end method

.method public hideAnimated()V
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L6
  .registers 8
  .prologue
    const/4 v5, 1
    const/high16 v4, 0x40000000
    const/4 v3, 0
  .line 387
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gateNeeded()Z
    move-result v0
    if-eqz v0, :L1
  .line 388
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->showGate(Landroid/content/Intent;)V
  :L0
  .line 439
    return-void
  :L1
  .line 391
    iput-boolean v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 393
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 394
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    if-eqz v2, :L2
    if-eqz v0, :L2
    if-nez v1, :L3
  :L2
  .line 395
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
    goto :L0
  :L3
  .line 398
    iput-boolean v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 399
    iput-boolean v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
  .line 400
    iput-boolean v5, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
  :L4
  .line 402
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v2, v4
    invoke-virtual { v1, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 403
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v2, v4
    invoke-virtual { v1, v2 }, Landroid/view/View;->setPivotY(F)V
  .line 404
    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;
    const/4 v3, 2
    new-array v3, v3, [F
    fill-array-data v3, :L7
    invoke-static { v1, v2, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 405
    sget-object v3, Landroid/view/View;->SCALE_Y:Landroid/util/Property;
    const/4 v4, 2
    new-array v4, v4, [F
    fill-array-data v4, :L8
    invoke-static { v1, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
  .line 406
    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;
    const/4 v5, 2
    new-array v5, v5, [F
    fill-array-data v5, :L9
    invoke-static { v1, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v1
  .line 407
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v5, 0x40200000
    invoke-direct { v4, v5 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v2, v4 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 408
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v5, 0x40200000
    invoke-direct { v4, v5 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v3, v4 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 409
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v5, 0x3f800000
    invoke-direct { v4, v5 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v1, v4 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 410
    new-instance v4, Landroid/animation/AnimatorSet;
    invoke-direct { v4 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 411
    const/4 v5, 3
    new-array v5, v5, [Landroid/animation/Animator;
    const/4 v6, 0
    aput-object v2, v5, v6
    const/4 v2, 1
    aput-object v3, v5, v2
    const/4 v2, 2
    aput-object v1, v5, v2
    invoke-virtual { v4, v5 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 412
    const-wide/16 v2, 200
    invoke-virtual { v4, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 413
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
    invoke-virtual { v4, v1 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 426
    invoke-virtual { v4 }, Landroid/animation/AnimatorSet;->start()V
  .line 428
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->h:Landroid/os/Handler;
    new-instance v2, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
    const-wide/16 v4, 600
    invoke-virtual { v1, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L5
    goto/16 :L0
  :L6
  .line 436
    move-exception v1
  .line 437
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->close()V
    goto/16 :L0
  .line 404
  .line 405
  .line 406
  :L7
  .array-data 4
    0x3f800000
    0x3f8ccccd
  .end array-data
  :L8
  .array-data 4
    0x3f800000
    0x3f8ccccd
  .end array-data
  :L9
  .array-data 4
    0x3f800000
    0x0
  .end array-data
.end method

.method public launch(Landroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L8
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L9
  .catch Ljava/lang/Throwable; { :L6 .. :L7 } :L8
  .registers 6
  .prologue
  .line 479
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gateNeeded()Z
    move-result v0
    if-eqz v0, :L1
  .line 480
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->showGate(Landroid/content/Intent;)V
  :L0
  .line 496
    return-void
  :L1
  .line 484
    const/high16 v0, 0x10200000
  :L2
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  :L3
  .line 486
    const/4 v0, 0
  :L4
  .line 488
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v1, v2, v3 }, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
  :L5
    move-result-object v0
  :L6
  .line 492
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  :L7
    goto :L0
  :L8
  .line 493
    move-exception v0
    goto :L0
  :L9
  .line 489
    move-exception v1
    goto :L6
.end method

.method public launchCamera()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L6
  .registers 5
  .prologue
  .line 453
    new-instance v1, Landroid/content/Intent;
    const-string v0, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v1, v0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  :L0
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "keyguard"
    invoke-virtual { v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
  .line 456
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardSecure()Z
    move-result v0
    if-eqz v0, :L8
  .line 457
    new-instance v0, Landroid/content/Intent;
    const-string v2, "android.media.action.STILL_IMAGE_CAMERA_SECURE"
    invoke-direct { v0, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 458
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v2, v0, v3 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
  :L1
    move-result-object v2
    if-eqz v2, :L8
  :L2
    move-object v1, v0
  :L3
  .line 465
    const/high16 v0, 0x24000000
    invoke-virtual { v1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  :L4
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "keyguard"
    invoke-virtual { v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
  .line 468
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardSecure()Z
    move-result v0
    if-nez v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/IcsRoot;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L5
  .line 469
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/RootShell;->dismissKeyguard()V
  :L5
  .line 474
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->bypassGate:Z
  .line 475
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->launch(Landroid/content/Intent;)V
  .line 476
    return-void
  :L6
  .line 471
    move-exception v0
    goto :L5
  :L7
  .line 462
    move-exception v0
    goto :L3
  :L8
    move-object v0, v1
    goto :L2
.end method

.method locked()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 4
  :L0
  .prologue
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "keyguard"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
  .line 245
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 22
    if-lt v1, v2, :L2
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    move-result v0
  :L1
  .line 247
    return v0
  :L2
  .line 245
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z
  :L3
    move-result v0
    goto :L1
  :L4
  .line 246
    move-exception v0
  .line 247
    const/4 v0, 1
    goto :L1
.end method

.method patternPending()Z
  .registers 2
  .prologue
  .line 278
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
    if-nez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public prefs()Landroid/content/SharedPreferences;
  .registers 2
  .prologue
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method register()V
  .registers 4
  .prologue
  .line 201
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 202
    const-string v1, "android.intent.action.SCREEN_ON"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 203
    const-string v1, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 204
    const-string v1, "android.intent.action.USER_PRESENT"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 205
    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 206
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 207
    return-void
.end method

.method sbHeight()I
  .registers 5
  .prologue
  .line 252
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "status_bar_height"
    const-string v2, "dimen"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 253
    if-lez v0, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  :L0
    return v0
  :L1
    const/high16 v0, 0x41c80000
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    goto :L0
.end method

.method shouldLock()Z
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 4
  .prologue
    const/4 v1, 1
  .line 232
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->locked()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 238
    return v1
  :L1
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "keyguard"
    invoke-virtual { v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardSecure()Z
  :L2
    move-result v0
    if-nez v0, :L4
    move v0, v1
  :L3
    move v1, v0
    goto :L0
  :L4
    const/4 v0, 0
    goto :L3
  :L5
  .line 237
    move-exception v0
    goto :L0
.end method

.method show()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
    const/4 v3, 0
  .line 366
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    if-eqz v0, :L1
  :L0
  .line 383
    return-void
  :L1
  .line 370
    new-instance v0, Landroid/content/Intent;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-class v2, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 371
    const/high16 v1, 0x54810000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 373
    const/4 v1, 1
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 374
    const/4 v1, 1
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
  .line 375
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
  .line 376
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->bypassGate:Z
  .line 377
    const/4 v1, 0
    iput-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 378
    const/4 v1, 0
    iput-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
  .line 379
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L2
    goto :L0
  :L3
  .line 380
    move-exception v0
  .line 381
    iput-boolean v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    goto :L0
.end method

.method showGate(Landroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v5, 4
    const/4 v4, -1
  .line 291
    if-eqz p1, :L0
  .line 292
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  :L0
  .line 294
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    if-nez v0, :L1
    if-nez v1, :L2
  :L1
  .line 322
    return-void
  :L2
  .line 298
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockStyle;->of(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v2
  .line 299
    new-instance v3, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .line 314
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->supports(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L6
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;)V
  :L3
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    if-eqz v0, :L4
  .line 316
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    invoke-virtual { v0, v5 }, Landroid/view/View;->setVisibility(I)V
  :L4
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    if-eqz v0, :L5
  .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
    invoke-virtual { v0, v5 }, Landroid/view/View;->setVisibility(I)V
  :L5
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L1
  :L6
  .line 314
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;)V
    goto :L3
.end method

.method sysWall()Z
  .registers 4
  .prologue
  .line 223
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_screen_wallpaper"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public unlockHide()V
  .registers 2
  .prologue
  .line 283
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gateNeeded()Z
    move-result v0
    if-eqz v0, :L1
  .line 284
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->showGate(Landroid/content/Intent;)V
  :L0
  .line 288
    return-void
  :L1
  .line 286
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
    goto :L0
.end method

.method unregister()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 215
    return-void
  :L2
  .line 212
    move-exception v0
    goto :L1
.end method
