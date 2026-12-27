.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
.super Ljava/lang/Object;
.source "KeyguardIndicationController51.java"

.field private final static MSG_HIDE_TRANSIENT:I = 1

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private mPowerCharged:Z

.field private mPowerPluggedIn:Z

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private mRestingIndication:Ljava/lang/String;

.field private final mTextView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;

.field private mTransientIndication:Ljava/lang/String;

.field private mVisible:Z

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;)V
  .registers 6
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 100
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mReceiver:Landroid/content/BroadcastReceiver;
  .line 104
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mHandler:Landroid/os/Handler;
  .line 29
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mContext:Landroid/content/Context;
  .line 30
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTextView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mReceiver:Landroid/content/BroadcastReceiver;
    new-instance v1, Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v1, v2 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0, v1 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 32
    if-eqz v0, :L0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->update(Landroid/content/Intent;)V
  :L0
  .line 33
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;Landroid/content/Intent;)V
  .registers 2
  .prologue
  .line 17
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->update(Landroid/content/Intent;)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 17
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
    return-object p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
  .registers 1
  .prologue
  .line 17
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->updateIndication()V
    return-void
.end method

.method private computeIndication()Ljava/lang/String;
  .registers 3
  .prologue
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
  :L0
  .line 86
    return-object v0
  :L1
  .line 82
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mPowerPluggedIn:Z
    if-eqz v0, :L4
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 84
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mPowerCharged:Z
    if-eqz v0, :L3
    const-string v0, "keyguard_charged"
  :L2
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v0
  .line 83
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 84
    const-string v0, "keyguard_plugged_in"
    goto :L2
  :L4
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mRestingIndication:Ljava/lang/String;
    goto :L0
.end method

.method private update(Landroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v5, 5
    const/4 v1, 1
    const/4 v2, 0
  .line 90
    const-string v0, "status"
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 91
    const-string v0, "plugged"
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
  .line 92
    const/4 v0, 2
    if-eq v3, v0, :L0
    if-ne v3, v5, :L5
  :L0
    move v0, v1
  :L1
  .line 94
    if-eqz v4, :L6
    if-eqz v0, :L6
    move v0, v1
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mPowerPluggedIn:Z
  .line 95
    if-eq v3, v5, :L3
    const-string v0, "level"
  .line 96
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    const/16 v3, 100
    if-lt v0, v3, :L4
  :L3
    move v2, v1
  :L4
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mPowerCharged:Z
  .line 97
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->updateIndication()V
  .line 98
    return-void
  :L5
    move v0, v2
  .line 92
    goto :L1
  :L6
    move v0, v2
  .line 94
    goto :L2
.end method

.method private updateIndication()V
  .registers 3
  .prologue
  .line 77
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mVisible:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTextView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->computeIndication()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->switchIndication(Ljava/lang/CharSequence;)V
  :L0
  .line 78
    return-void
.end method

.method public destroy()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mContext:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mHandler:Landroid/os/Handler;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  .line 38
    return-void
  :L2
  .line 36
    move-exception v0
    goto :L1
.end method

.method public hideTransientIndication()V
  .registers 3
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
    if-eqz v0, :L0
  .line 70
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mHandler:Landroid/os/Handler;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
  .line 72
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->updateIndication()V
  :L0
  .line 74
    return-void
.end method

.method public hideTransientIndicationDelayed(J)V
  .registers 6
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mHandler:Landroid/os/Handler;
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1, p1, p2 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
  .line 56
    return-void
.end method

.method public setRestingIndication(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 50
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mRestingIndication:Ljava/lang/String;
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->updateIndication()V
  .line 52
    return-void
.end method

.method public setVisible(Z)V
  .registers 4
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mVisible:Z
  .line 42
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTextView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;
    if-eqz p1, :L2
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->setVisibility(I)V
  .line 43
    if-eqz p1, :L1
  .line 44
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->hideTransientIndication()V
  .line 45
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->updateIndication()V
  :L1
  .line 47
    return-void
  :L2
  .line 42
    const/16 v0, 8
    goto :L0
.end method

.method public showTransientIndication(I)V
  .registers 3
  .prologue
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->showTransientIndication(Ljava/lang/String;)V
  .line 60
    return-void
.end method

.method public showTransientIndication(Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 63
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mTransientIndication:Ljava/lang/String;
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->mHandler:Landroid/os/Handler;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
  .line 65
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;->updateIndication()V
  .line 66
    return-void
.end method
