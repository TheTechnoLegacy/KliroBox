.class public final Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;
.implements Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;
.source "Lock51.java"

.field private final static SCRIM_BEHIND_ALPHA_KEYGUARD:F = 0.55F

.field private final static SCRIM_BEHIND_ALPHA_UNLOCKING:F = 0.2F

.field private final bar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;

.field private done:Z

.field private expanded:Z

.field private final indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;

.field private final insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private final panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;

.field private final scrim:Landroid/view/View;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 7
  .prologue
    const/4 v3, -1
  .line 29
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 59
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->bar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
  .line 107
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$4;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
  .line 30
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 31
    invoke-static { p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->init(Landroid/content/Context;)V
  .line 32
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->scrim:Landroid/view/View;
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->scrim:Landroid/view/View;
    const/high16 v1, 0xff000000
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->scrim:Landroid/view/View;
    const v1, 1057803469
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->scrim:Landroid/view/View;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 36
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "notification_panel"
  .line 37
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->layout(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
  .line 36
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
  .line 38
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    invoke-direct { v1, p0, p0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;Landroid/view/View;F)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->setStatusBar(Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;)V
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->bar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->setBar(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;)V
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    const-string v1, "keyguard_bottom_area"
  .line 42
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
  .line 43
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->setActivityStarter(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;)V
  .line 44
    new-instance v2, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
  .line 45
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getIndicationView()Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;
    invoke-direct { v2, p1, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
  .line 46
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->setKeyguardIndicationController(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->setVisible(Z)V
  .line 48
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 57
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Z
  .registers 2
  .prologue
  .line 16
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->expanded:Z
    return v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;Z)Z
  .registers 2
  .prologue
  .line 16
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->expanded:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
  .registers 1
  .prologue
  .line 16
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->unlock()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Landroid/view/View;
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->scrim:Landroid/view/View;
    return-object v0
.end method

.method private unlock()V
  .registers 2
  .prologue
  .line 78
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->done:Z
    if-eqz v0, :L1
  :L0
  .line 83
    return-void
  :L1
  .line 81
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->done:Z
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 133
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 135
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 139
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 140
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->destroy()V
  .line 142
    return-void
.end method

.method public onHintFinished()V
  .registers 1
  .prologue
  .line 87
    return-void
.end method

.method public onUnlockHintStarted()V
  .registers 5
  .prologue
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    const-string v1, "keyguard_unlock"
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->showTransientIndication(I)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->indication:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
    const-wide/16 v2, 1200
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->hideTransientIndicationDelayed(J)V
  .line 91
    return-void
.end method

.method public rearm()V
  .registers 2
  .prologue
  .line 145
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->done:Z
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->expand()V
  .line 147
    return-void
.end method

.method reset()V
  .registers 2
  .prologue
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->panel:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->resetViews()V
  .line 152
    return-void
.end method

.method public startActivity(Landroid/content/Intent;Z)V
  .registers 7
  .prologue
  .line 95
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->done:Z
    if-eqz v0, :L1
  :L0
  .line 104
    return-void
  :L1
  .line 98
    const-string v0, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-virtual { p1 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->launchCamera()V
  :L2
  .line 103
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$3;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
    const-wide/16 v2, 150
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L3
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->launch(Landroid/content/Intent;)V
    goto :L2
.end method

.method public userActivity()V
  .registers 1
  .prologue
  .line 86
    return-void
.end method
