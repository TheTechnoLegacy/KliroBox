.class final Lcom/techno/technoui/themes/eclair/statusbar/DateView;
.super Landroid/widget/TextView;
.source "DateView.java"

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private updating:Z

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 22
    invoke-direct { p0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 14
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/DateView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView$1;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/DateView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->receiver:Landroid/content/BroadcastReceiver;
  .line 23
    return-void
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 2
  .prologue
  .line 34
    const/4 v0, 0
    return v0
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 27
    invoke-super { p0 }, Landroid/widget/TextView;->onDetachedFromWindow()V
  .line 28
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setUpdates(Z)V
  .line 29
    return-void
.end method

.method setUpdates(Z)V
  .catch Ljava/lang/IllegalArgumentException; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
  .line 42
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->updating:Z
    if-eq p1, v0, :L0
  .line 43
    iput-boolean p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->updating:Z
  .line 44
    if-eqz p1, :L1
  .line 45
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 46
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 47
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 48
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->receiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 49
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->updateClock()V
  :L0
  .line 58
    return-void
  :L1
  .line 52
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->receiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L2
    goto :L0
  :L3
  .line 53
    move-exception v0
    goto :L0
.end method

.method updateClock()V
  .registers 3
  .prologue
  .line 38
    const/4 v0, 1
    invoke-static { v0 }, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;
    move-result-object v0
    new-instance v1, Ljava/util/Date;
    invoke-direct { v1 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setText(Ljava/lang/CharSequence;)V
  .line 39
    return-void
.end method
