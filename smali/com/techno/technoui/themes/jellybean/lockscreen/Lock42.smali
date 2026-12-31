.class public final Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;
.source "Lock42.java"

.field private done:Z

.field final host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.field final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 7
  .prologue
    const/4 v3, -1
  .line 21
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 22
    iput-object p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 23
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->init(Landroid/content/Context;)V
  .line 24
    invoke-static { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
  .line 25
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 26
    const-string v1, "keyguard_host_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->setViewMediatorCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;)V
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iput-object p0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mPickerHost:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;
  .line 29
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 30
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->show()V
  .line 31
    return-void
.end method

.method static synthetic access$000(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .registers 3
  .prologue
  .line 14
    invoke-static { p0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->tree(Landroid/view/View;ILjava/lang/StringBuilder;)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 14
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->dump(Ljava/lang/String;)V
    return-void
.end method

.method private dump(Ljava/lang/String;)V
  .registers 6
  .prologue
    const/16 v3, 16
    const/4 v2, -1
  .line 76
    new-instance v0, Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 77
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 78
    const/high16 v1, 0x41100000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 79
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 80
    const/high16 v1, 0xe0000000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 81
    const/16 v1, 48
    invoke-virtual { v0, v3, v1, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 82
    new-instance v1, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$2;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 87
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v2, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 88
    return-void
.end method

.method private static tree(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .registers 6
  .prologue
    const/16 v2, 32
    const/4 v0, 0
  .line 58
    const/16 v1, 9
    if-le p1, v1, :L1
  :L0
  .line 73
    return-void
  :L1
    move v1, v0
  :L2
  .line 61
    if-ge v1, p1, :L3
  .line 62
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 61
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 64
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v2, 120
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " vis="
  .line 65
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/view/View;->getVisibility()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " a="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/view/View;->getAlpha()F
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " tx="
  .line 66
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/view/View;->getTranslationX()F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " ty="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/view/View;->getTranslationY()F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v2, 10
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 67
    instance-of v1, p0, Landroid/view/ViewGroup;
    if-eqz v1, :L0
  .line 68
    check-cast p0, Landroid/view/ViewGroup;
  :L4
  .line 69
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L0
  .line 70
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    add-int/lit8 v2, p1, 1
    invoke-static { v1, v2, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->tree(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .line 69
    add-int/lit8 v0, v0, 1
    goto :L4
.end method

.method public closePicker()Z
  .registers 2
  .prologue
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;->picker:Landroid/view/View;
    if-eqz v0, :L1
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;->closePicker()V
  .line 112
    const/4 v0, 1
  :L0
  .line 114
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public focusWidgetFromPrefs()V
  .registers 3
  .prologue
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
    if-lez v0, :L0
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget v1, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->goToWidget(I)V
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, -1
    iput v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
  :L0
  .line 103
    return-void
.end method

.method public keyguardDone(Z)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
  .line 137
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->done:Z
    if-eqz v0, :L1
  :L0
  .line 143
    return-void
  :L1
  .line 140
    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->done:Z
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
    goto :L0
.end method

.method public keyguardDoneDrawing()V
  .registers 1
  .prologue
  .line 150
    return-void
.end method

.method public keyguardDonePending()V
  .registers 2
  .prologue
  .line 146
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->keyguardDone(Z)V
  .line 147
    return-void
.end method

.method protected onAttachedToWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 35
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  :L0
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->onScreenTurnedOn()V
  :L1
  .line 42
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;)V
    const-wide/16 v2, 900
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->postDelayed(Ljava/lang/Runnable;J)Z
  :L2
  .line 55
    return-void
  :L3
  .line 38
    move-exception v0
  .line 39
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "onScreenTurnedOn threw:\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { v0 }, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->dump(Ljava/lang/String;)V
    goto :L2
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 92
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->onScreenTurnedOff()V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->cleanUp()V
  .line 95
    return-void
.end method

.method public onUserActivityTimeoutChanged()V
  .registers 1
  .prologue
  .line 156
    return-void
.end method

.method public rearm()V
  .registers 2
  .prologue
  .line 106
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->done:Z
  .line 107
    return-void
.end method

.method public setNeedsInput(Z)V
  .registers 2
  .prologue
  .line 153
    return-void
.end method

.method public showWidgetPicker(I)V
  .registers 6
  .prologue
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    if-nez v0, :L0
  .line 120
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->appWidgetHost()Landroid/appwidget/AppWidgetHost;
    move-result-object v3
    invoke-direct { v0, v1, v2, p0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHost;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
  :L0
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->picker42:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;->showPicker()V
  .line 123
    return-void
.end method

.method public userActivity()V
  .registers 1
  .prologue
  .line 130
    return-void
.end method

.method public userActivity(J)V
  .registers 3
  .prologue
  .line 133
    return-void
.end method

.method public wakeUp()V
  .registers 1
  .prologue
  .line 127
    return-void
.end method
