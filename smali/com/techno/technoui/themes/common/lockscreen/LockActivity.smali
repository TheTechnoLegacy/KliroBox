.class public Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
.super Landroid/app/Activity;
.source "LockActivity.java"

.field closing:Z

.field private content:Landroid/view/View;

.field ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field recreating:Z

.field private slideStyle:Z

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 20
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method private adopt()V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    sget-object v2, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 87
    return-void
  :L1
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 76
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->slideStyle:Z
    if-eqz v0, :L4
    move-object v0, v1
  :L2
    iput-object v0, v2, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->slideStyle:Z
    if-eqz v2, :L3
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
  :L3
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v0, :L5
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->rearm()V
    goto :L0
  :L4
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    goto :L2
  :L5
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L6
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->rearm()V
    goto :L0
  :L6
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    if-eqz v0, :L0
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->rearm()V
    goto :L0
.end method

.method private build()V
  .catch Ljava/lang/Throwable; { :L0 .. :L5 } :L6
  .catch Ljava/lang/Throwable; { :L7 .. :L12 } :L6
  .catch Ljava/lang/Throwable; { :L14 .. :L15 } :L21
  .catch Ljava/lang/Throwable; { :L17 .. :L20 } :L21
  .registers 7
  .prologue
    const/high16 v5, 0xc000000
    const/4 v4, 0
    const/4 v3, 1
    const/4 v2, 0
  .line 104
    iput-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockStyle;->of(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v1
  .line 106
    const-string v0, "android_1x"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_20"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_22"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_23"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_32"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_40"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_41"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
  :L0
  .line 108
    const-string v0, "android_41"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L1
  .line 109
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setContentView(Landroid/view/View;)V
  .line 110
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
  .line 111
    const/4 v2, 1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->slideStyle:Z
  .line 112
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v3, 0
    iput-object v3, v2, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 113
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v0, v2, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v2, 1
    iput-boolean v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v2, 0
    iput-object v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v2, 0
    iput-boolean v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gateDirect:Z
  .line 118
    const-string v0, "android_40"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "android_41"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->patternPending()Z
    move-result v0
    if-eqz v0, :L3
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gateDirect:Z
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->showGate(Landroid/content/Intent;)V
  :L3
  .line 163
    return-void
  :L4
  .line 108
    const-string v0, "android_40"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L5
    goto :L1
  :L6
  .line 124
    move-exception v0
  .line 125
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
    goto :L3
  :L7
  .line 108
    const-string v0, "android_32"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    goto/16 :L1
  :L8
    const-string v0, "android_22"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L9
    const-string v0, "android_23"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  :L9
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const-string v3, "android_23"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    invoke-direct { v0, p0, v2, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Z)V
    goto/16 :L1
  :L10
    const-string v0, "android_20"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
    goto/16 :L1
  :L11
    new-instance v0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L12
    goto/16 :L1
  :L13
  .line 130
    const-string v0, "android_44"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L14
  .line 132
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/Window;->addFlags(I)V
  :L14
  .line 135
    const-string v0, "android_51"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L17
  .line 136
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, 0xc000000
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 137
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L15
  .line 145
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setContentView(Landroid/view/View;)V
  .line 146
    iput-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->content:Landroid/view/View;
  .line 147
    iput-boolean v4, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->slideStyle:Z
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->slide:Landroid/view/View;
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v3, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 152
    instance-of v0, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    if-eqz v0, :L22
  :L16
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-eqz v0, :L3
  .line 160
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 161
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
    goto/16 :L3
  :L17
  .line 139
    const-string v0, "android_44"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L19
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L18
    move-object v1, v0
    goto :L15
  :L19
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  :L20
    goto :L18
  :L21
  .line 141
    move-exception v0
  .line 142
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
    goto/16 :L3
  :L22
  .line 154
    instance-of v0, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L23
    move-object v0, v1
  .line 155
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->focusWidgetFromPrefs()V
    goto :L16
  :L23
    move-object v0, v1
  .line 157
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->focusWidgetFromPrefs()V
    goto :L16
.end method

.method close()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 281
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
  .line 282
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :L0
  .line 283
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->finish()V
  .line 284
    invoke-virtual { p0, v1, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->overridePendingTransition(II)V
  :L0
  .line 286
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 91
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 92
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->adopt()V
  :L0
  .line 94
    invoke-super { p0, p1 }, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method

.method installCrashLog()V
  .registers 5
  .prologue
  .line 167
    invoke-static { }, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v0
  .line 168
    new-instance v1, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "lock_crash.txt"
    invoke-direct { v1, v2, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 169
    new-instance v2, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;
    invoke-direct { v2, p0, v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    invoke-static { v2 }, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
  .line 184
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .prologue
  .line 299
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
  .line 310
    return-void
  :L2
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-eqz v0, :L3
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
  :L3
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->gate:Landroid/view/View;
    if-eqz v0, :L1
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->cancelGate()V
    goto :L1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 5
  .prologue
  .line 30
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 31
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-nez v0, :L2
  .line 34
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->takeCrash()Ljava/lang/String;
    move-result-object v0
  .line 35
    if-eqz v0, :L1
  .line 36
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
  .line 51
    return-void
  :L1
  .line 39
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->finish()V
    goto :L0
  :L2
  .line 42
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, 0x80000
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 43
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->installCrashLog()V
  .line 44
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->takeCrash()Ljava/lang/String;
    move-result-object v0
  .line 45
    if-eqz v0, :L3
  .line 46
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
  .line 49
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->startHangWatch()V
  .line 50
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->build()V
    goto :L0
.end method

.method protected onDestroy()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 358
    invoke-super { p0 }, Landroid/app/Activity;->onDestroy()V
  .line 359
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->recreating:Z
    if-eqz v0, :L1
  :L0
  .line 367
    return-void
  :L1
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    if-ne v0, p0, :L0
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 365
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
    goto :L0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 290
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
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
  .line 292
    const/4 v0, 1
  :L0
  .line 294
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
  .registers 3
  .prologue
  .line 59
    invoke-super { p0, p1 }, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V
  .line 60
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setIntent(Landroid/content/Intent;)V
  .line 61
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->inst:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 62
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-nez v0, :L1
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->finish()V
  :L0
  .line 68
    return-void
  :L1
  .line 67
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->build()V
    goto :L0
.end method

.method protected onResume()V
  .registers 1
  .prologue
  .line 99
    invoke-super { p0 }, Landroid/app/Activity;->onResume()V
  .line 100
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->adopt()V
  .line 101
    return-void
.end method

.method protected onStart()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 346
    invoke-super { p0 }, Landroid/app/Activity;->onStart()V
  .line 347
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->adopt()V
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v0, :L0
  .line 349
    invoke-static { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->sendKeyguardVisibilityChanged(Z)V
  :L0
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v0, :L1
  .line 352
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sendKeyguardVisibilityChanged(Z)V
  :L1
  .line 354
    return-void
.end method

.method protected onStop()V
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v2, 0
  .line 314
    invoke-super { p0 }, Landroid/app/Activity;->onStop()V
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 316
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->recreating:Z
    if-eqz v1, :L1
  :L0
  .line 342
    return-void
  :L1
  .line 319
    if-eqz v0, :L2
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-nez v1, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v1
    if-nez v1, :L2
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v1, v1, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    if-eqz v1, :L2
  .line 322
    invoke-static { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v1
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->sendKeyguardVisibilityChanged(Z)V
  :L2
  .line 324
    if-eqz v0, :L3
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-nez v1, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->isFinishing()Z
    move-result v1
    if-nez v1, :L3
    iget-object v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
    instance-of v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    if-eqz v1, :L3
  .line 325
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v1
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sendKeyguardVisibilityChanged(Z)V
  :L3
  .line 327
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
  .line 329
    iput-object v3, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->act:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
  .line 330
    iput-object v3, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->root:Landroid/view/View;
  .line 331
    iput-boolean v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 332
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
  .line 276
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->recreating:Z
  .line 277
    invoke-super { p0 }, Landroid/app/Activity;->recreate()V
  .line 278
    return-void
.end method

.method showTrace(Ljava/lang/String;)V
  .registers 8
  .prologue
    const/16 v5, 3500
    const/16 v4, 16
  .line 252
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 253
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 254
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
  .line 255
    const/high16 v2, 0x41200000
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 256
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 257
    const/16 v2, 48
    invoke-virtual { v1, v4, v2, v4, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 258
    const/high16 v2, 0xff000000
    invoke-virtual { v0, v2 }, Landroid/widget/ScrollView;->setBackgroundColor(I)V
  .line 259
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 260
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 271
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->setContentView(Landroid/view/View;)V
  .line 272
    return-void
.end method

.method startHangWatch()V
  .registers 10
  .prologue
    const/4 v8, 1
  .line 188
    new-instance v5, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getFilesDir()Ljava/io/File;
    move-result-object v0
    const-string v1, "lock_crash.txt"
    invoke-direct { v5, v0, v1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 189
    new-array v4, v8, [J
    const/4 v0, 0
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    aput-wide v2, v4, v0
  .line 190
    new-array v6, v8, [Z
  .line 191
    new-instance v2, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { v2, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 192
    new-instance v3, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;
    invoke-direct { v3, p0, v4, v6, v5 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;[J[ZLjava/io/File;)V
  .line 202
    new-instance v7, Ljava/lang/Thread;
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;
    move-object v1, p0
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Landroid/os/Handler;Ljava/lang/Runnable;[JLjava/io/File;[Z)V
    invoke-direct { v7, v0 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 226
    invoke-virtual { v7, v8 }, Ljava/lang/Thread;->setDaemon(Z)V
  .line 227
    invoke-virtual { v7 }, Ljava/lang/Thread;->start()V
  .line 228
    return-void
.end method

.method takeCrash()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L1 .. :L3 } :L4
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L4
  .registers 7
  .prologue
    const/4 v0, 0
  .line 231
    new-instance v1, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "lock_crash.txt"
    invoke-direct { v1, v2, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 232
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result v2
    if-nez v2, :L1
  :L0
  .line 247
    return-object v0
  :L1
  .line 236
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/FileReader;
    invoke-direct { v3, v1 }, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    invoke-direct { v2, v3 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  .line 237
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
  :L2
  .line 239
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :L5
  .line 240
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v5, 10
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L3
    goto :L2
  :L4
  .line 245
    move-exception v2
  .line 246
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
    goto :L0
  :L5
  .line 242
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  .line 243
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
  .line 244
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
  :L6
    move-result-object v0
    goto :L0
.end method
