.class public Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
.super Landroid/app/Activity;
.source "LockActivity.java"

.field closing:Z

.field ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field recreating:Z

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 8
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method close()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 197
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
  .line 198
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :L0
  .line 199
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->finish()V
  .line 200
    invoke-virtual { p0, v1, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->overridePendingTransition(II)V
  :L0
  .line 202
    return-void
.end method

.method installCrashLog()V
  .registers 5
  .prologue
  .line 84
    invoke-static { }, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v0
  .line 85
    new-instance v1, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "lock_crash.txt"
    invoke-direct { v1, v2, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 86
    new-instance v2, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;
    invoke-direct { v2, p0, v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    invoke-static { v2 }, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
  .line 101
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .prologue
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->closePicker()Z
    move-result v0
    if-nez v0, :L1
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->closePicker()Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 226
    return-void
  :L2
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-eqz v0, :L3
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
  :L3
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    if-eqz v0, :L1
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->cancelGate()V
    goto :L1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .catch Ljava/lang/Throwable; { :L4 .. :L6 } :L7
  .catch Ljava/lang/Throwable; { :L8 .. :L14 } :L7
  .catch Ljava/lang/Throwable; { :L16 .. :L17 } :L23
  .catch Ljava/lang/Throwable; { :L19 .. :L22 } :L23
  .registers 6
  .prologue
    const/high16 v3, 0xc000000
    const/4 v2, 1
  .line 15
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 16
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-nez v0, :L2
  .line 19
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->takeCrash()Ljava/lang/String;
    move-result-object v0
  .line 20
    if-eqz v0, :L1
  .line 21
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "The lock screen froze or crashed last time. Tap this screen to close it.\n\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->showTrace(Ljava/lang/String;)V
  :L0
  .line 80
    return-void
  :L1
  .line 24
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->finish()V
    goto :L0
  :L2
  .line 27
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, 0x80000
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 28
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->installCrashLog()V
  .line 29
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->takeCrash()Ljava/lang/String;
    move-result-object v0
  .line 30
    if-eqz v0, :L3
  .line 31
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "The lock screen crashed last time. Tap this screen to close it.\n\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->showTrace(Ljava/lang/String;)V
    goto :L0
  :L3
  .line 34
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->startHangWatch()V
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockStyle;->of(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v1
  .line 36
    const-string v0, "android_1x"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "android_20"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "android_22"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "android_23"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "android_32"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "android_40"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "android_41"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L15
  :L4
  .line 38
    const-string v0, "android_41"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L5
  .line 39
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setContentView(Landroid/view/View;)V
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  :L6
    goto/16 :L0
  :L7
  .line 44
    move-exception v0
  .line 45
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "The lock screen failed to start. Tap this screen to close it.\n\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { v0 }, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->showTrace(Ljava/lang/String;)V
    goto/16 :L0
  :L8
  .line 38
    const-string v0, "android_40"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    goto :L5
  :L9
    const-string v0, "android_32"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    goto :L5
  :L10
    const-string v0, "android_22"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L11
    const-string v0, "android_23"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L12
  :L11
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const-string v3, "android_23"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-direct { v0, p0, v2, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Z)V
    goto :L5
  :L12
    const-string v0, "android_20"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    goto :L5
  :L13
    new-instance v0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L14
    goto/16 :L5
  :L15
  .line 50
    const-string v0, "android_44"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L16
  .line 52
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Window;->addFlags(I)V
  :L16
  .line 55
    const-string v0, "android_51"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L19
  .line 56
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, 0xc000000
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 57
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L17
  .line 65
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setContentView(Landroid/view/View;)V
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 69
    instance-of v0, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    if-eqz v0, :L24
  :L18
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-eqz v0, :L0
  .line 77
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 78
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 220
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v2, 0x3fc00000
    invoke-direct { v1, v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    goto/16 :L0
  :L19
  .line 59
    const-string v0, "android_44"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L21
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L20
    move-object v1, v0
    goto :L17
  :L21
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L22
    goto :L20
  :L23
  .line 61
    move-exception v0
  .line 62
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "The lock screen failed to start. Tap this screen to close it.\n\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { v0 }, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->showTrace(Ljava/lang/String;)V
    goto/16 :L0
  :L24
  .line 71
    instance-of v0, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L25
    move-object v0, v1
  .line 72
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->focusWidgetFromPrefs()V
    goto :L18
  :L25
    move-object v0, v1
  .line 74
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->focusWidgetFromPrefs()V
    goto :L18
.end method

.method protected onDestroy()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 272
    invoke-super { p0 }, Landroid/app/Activity;->onDestroy()V
  .line 273
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->recreating:Z
    if-eqz v0, :L1
  :L0
  .line 281
    return-void
  :L1
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    if-ne v0, p0, :L0
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    goto :L0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 206
    const/16 v0, 82
    if-ne p1, v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    if-eqz v0, :L1
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
  .line 208
    const/4 v0, 1
  :L0
  .line 210
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method protected onStart()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 261
    invoke-super { p0 }, Landroid/app/Activity;->onStart()V
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v0, :L0
  .line 263
    invoke-static { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->sendKeyguardVisibilityChanged(Z)V
  :L0
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L1
  .line 266
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sendKeyguardVisibilityChanged(Z)V
  :L1
  .line 268
    return-void
.end method

.method protected onStop()V
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v2, 0
  .line 230
    invoke-super { p0 }, Landroid/app/Activity;->onStop()V
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 232
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->recreating:Z
    if-eqz v1, :L1
  :L0
  .line 257
    return-void
  :L1
  .line 235
    if-eqz v0, :L2
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-nez v1, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v1
    if-nez v1, :L2
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v1, v1, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v1, :L2
  .line 238
    invoke-static { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v1
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->sendKeyguardVisibilityChanged(Z)V
  :L2
  .line 240
    if-eqz v0, :L3
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-nez v1, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v1
    if-nez v1, :L3
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v1, :L3
  .line 241
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v1
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sendKeyguardVisibilityChanged(Z)V
  :L3
  .line 243
    if-eqz v0, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-nez v1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v1
    if-nez v1, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-nez v1, :L0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    if-eqz v1, :L0
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    if-ne v1, p0, :L0
  .line 245
    iput-object v3, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 246
    iput-object v3, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 247
    iput-boolean v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 248
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->h:Landroid/os/Handler;
    new-instance v2, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    const-wide/16 v4, 150
    invoke-virtual { v1, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method public recreate()V
  .registers 2
  .prologue
  .line 192
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->recreating:Z
  .line 193
    invoke-super { p0 }, Landroid/app/Activity;->recreate()V
  .line 194
    return-void
.end method

.method showTrace(Ljava/lang/String;)V
  .registers 8
  .prologue
    const/16 v5, 3500
    const/16 v4, 16
  .line 169
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 170
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 171
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    if-le v2, v5, :L0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v3, 0
    invoke-virtual { p1, v3, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\n...(truncated)"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L0
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 172
    const/high16 v2, 0x41200000
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 173
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 174
    const/16 v2, 48
    invoke-virtual { v1, v4, v2, v4, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 175
    const/high16 v2, 0xff000000
    invoke-virtual { v0, v2 }, Landroid/widget/ScrollView;->setBackgroundColor(I)V
  .line 176
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 177
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 187
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setContentView(Landroid/view/View;)V
  .line 188
    return-void
.end method

.method startHangWatch()V
  .registers 10
  .prologue
    const/4 v8, 1
  .line 105
    new-instance v5, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getFilesDir()Ljava/io/File;
    move-result-object v0
    const-string v1, "lock_crash.txt"
    invoke-direct { v5, v0, v1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 106
    new-array v4, v8, [J
    const/4 v0, 0
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    aput-wide v2, v4, v0
  .line 107
    new-array v6, v8, [Z
  .line 108
    new-instance v2, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { v2, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 109
    new-instance v3, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;
    invoke-direct { v3, p0, v4, v6, v5 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;[J[ZLjava/io/File;)V
  .line 119
    new-instance v7, Ljava/lang/Thread;
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;
    move-object v1, p0
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Landroid/os/Handler;Ljava/lang/Runnable;[JLjava/io/File;[Z)V
    invoke-direct { v7, v0 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 143
    invoke-virtual { v7, v8 }, Ljava/lang/Thread;->setDaemon(Z)V
  .line 144
    invoke-virtual { v7 }, Ljava/lang/Thread;->start()V
  .line 145
    return-void
.end method

.method takeCrash()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L1 .. :L3 } :L4
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L4
  .registers 7
  .prologue
    const/4 v0, 0
  .line 148
    new-instance v1, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "lock_crash.txt"
    invoke-direct { v1, v2, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 149
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result v2
    if-nez v2, :L1
  :L0
  .line 164
    return-object v0
  :L1
  .line 153
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/FileReader;
    invoke-direct { v3, v1 }, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    invoke-direct { v2, v3 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  .line 154
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
  :L2
  .line 156
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :L5
  .line 157
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v5, 10
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L3
    goto :L2
  :L4
  .line 162
    move-exception v2
  .line 163
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
    goto :L0
  :L5
  .line 159
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  .line 160
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
  .line 161
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
  :L6
    move-result-object v0
    goto :L0
.end method
