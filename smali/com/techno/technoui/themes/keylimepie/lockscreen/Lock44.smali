.class public final Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;
.source "Lock44.java"

.field private done:Z

.field final host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.field private final insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 7
  .prologue
    const/4 v3, -1
  .line 21
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 35
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
  .line 22
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 23
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->init(Landroid/content/Context;)V
  .line 24
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->init(Landroid/content/Context;)V
  .line 25
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
  .line 26
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 27
    const-string v1, "keyguard_host_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->setViewMediatorCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;)V
  .line 29
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iput-object p0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mPickerHost:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;
  .line 30
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->show()V
  .line 32
    return-void
.end method

.method static synthetic access$000(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .registers 3
  .prologue
  .line 14
    invoke-static { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->tree(Landroid/view/View;ILjava/lang/StringBuilder;)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 14
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->dump(Ljava/lang/String;)V
    return-void
.end method

.method private dump(Ljava/lang/String;)V
  .registers 6
  .prologue
    const/16 v3, 16
    const/4 v2, -1
  .line 103
    new-instance v0, Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 104
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 105
    const/high16 v1, 0x41100000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 106
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 107
    const/high16 v1, 0xe0000000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 108
    const/16 v1, 48
    invoke-virtual { v0, v3, v1, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 109
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 114
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v2, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 115
    return-void
.end method

.method private static tree(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .registers 6
  .prologue
    const/16 v2, 32
    const/4 v0, 0
  .line 85
    const/16 v1, 9
    if-le p1, v1, :L1
  :L0
  .line 100
    return-void
  :L1
    move v1, v0
  :L2
  .line 88
    if-ge v1, p1, :L3
  .line 89
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 88
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 91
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
  .line 92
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
  .line 93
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
  .line 94
    instance-of v1, p0, Landroid/view/ViewGroup;
    if-eqz v1, :L0
  .line 95
    check-cast p0, Landroid/view/ViewGroup;
  :L4
  .line 96
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L0
  .line 97
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    add-int/lit8 v2, p1, 1
    invoke-static { v1, v2, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->tree(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .line 96
    add-int/lit8 v0, v0, 1
    goto :L4
.end method

.method public closePicker()Z
  .registers 2
  .prologue
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->picker:Landroid/view/View;
    if-eqz v0, :L1
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->closePicker()V
  .line 140
    const/4 v0, 1
  :L0
  .line 142
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public focusWidgetFromPrefs()V
  .registers 3
  .prologue
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
    if-lez v0, :L0
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget v1, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->goToWidget(I)V
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, -1
    iput v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->focusWidget:I
  :L0
  .line 131
    return-void
.end method

.method public keyguardDone(Z)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
  .line 165
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->done:Z
    if-eqz v0, :L1
  :L0
  .line 171
    return-void
  :L1
  .line 168
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->done:Z
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
    goto :L0
.end method

.method public keyguardDoneDrawing()V
  .registers 1
  .prologue
  .line 178
    return-void
.end method

.method public keyguardDonePending()V
  .registers 2
  .prologue
  .line 174
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->keyguardDone(Z)V
  .line 175
    return-void
.end method

.method protected onAttachedToWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 61
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 62
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  :L0
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->onScreenTurnedOn()V
  :L1
  .line 69
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;)V
    const-wide/16 v2, 900
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->postDelayed(Ljava/lang/Runnable;J)Z
  :L2
  .line 82
    return-void
  :L3
  .line 65
    move-exception v0
  .line 66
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
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->dump(Ljava/lang/String;)V
    goto :L2
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 119
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->insetFix:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 120
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->onScreenTurnedOff()V
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->cleanUp()V
  .line 123
    return-void
.end method

.method public onUserActivityTimeoutChanged()V
  .registers 1
  .prologue
  .line 184
    return-void
.end method

.method public rearm()V
  .registers 2
  .prologue
  .line 134
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->done:Z
  .line 135
    return-void
.end method

.method public setNeedsInput(Z)V
  .registers 2
  .prologue
  .line 181
    return-void
.end method

.method public showWidgetPicker(I)V
  .registers 6
  .prologue
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    if-nez v0, :L0
  .line 148
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->appWidgetHost()Landroid/appwidget/AppWidgetHost;
    move-result-object v3
    invoke-direct { v0, v1, v2, p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHost;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
  :L0
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->picker42:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->showPicker()V
  .line 151
    return-void
.end method

.method public userActivity()V
  .registers 1
  .prologue
  .line 158
    return-void
.end method

.method public userActivity(J)V
  .registers 3
  .prologue
  .line 161
    return-void
.end method

.method public wakeUp()V
  .registers 1
  .prologue
  .line 155
    return-void
.end method
