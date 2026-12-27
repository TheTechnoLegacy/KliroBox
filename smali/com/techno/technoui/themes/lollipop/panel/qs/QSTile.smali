.class public abstract Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/Listenable;
.source "QSTile.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$AnimationIcon;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<TState:",
    "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/Listenable;"
  }
.end annotation

.field protected final static DEBUG:Z

.field protected final TAG:Ljava/lang/String;

.field private mAnnounceNextStateChange:Z

.field private mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;

.field protected final mContext:Landroid/content/Context;

.field protected final mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<TTState;>.H;"
    }
  .end annotation
.end field

.field protected final mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;

.field protected final mState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TTState;"
    }
  .end annotation
.end field

.field private final mTmpState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TTState;"
    }
  .end annotation
.end field

.field protected final mUiHandler:Landroid/os/Handler;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 46
    const-string v0, "QSTile"
    const/4 v1, 3
    invoke-static { v0, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    sput-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->DEBUG:Z
    return-void
.end method

.method protected constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
  .registers 5
  .prologue
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 45
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "QSTile."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->TAG:Ljava/lang/String;
  .line 51
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mUiHandler:Landroid/os/Handler;
  .line 54
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .line 55
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mTmpState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .line 63
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
  .line 64
    invoke-interface { p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;->getContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mContext:Landroid/content/Context;
  .line 65
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    invoke-interface { p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;->getLooper()Landroid/os/Looper;
    move-result-object v1
    const/4 v2, 0
    invoke-direct { v0, p0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Landroid/os/Looper;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
  .line 66
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;)V
  .registers 2
  .prologue
  .line 44
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleSetCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;)V
    return-void
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)Z
  .registers 2
  .prologue
  .line 44
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mAnnounceNextStateChange:Z
    return p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)V
  .registers 2
  .prologue
  .line 44
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleShowDetail(Z)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)V
  .registers 2
  .prologue
  .line 44
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleToggleStateChanged(Z)V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)V
  .registers 2
  .prologue
  .line 44
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleScanStateChanged(Z)V
    return-void
.end method

.method private handleScanStateChanged(Z)V
  .registers 3
  .prologue
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    if-eqz v0, :L0
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;->onScanStateChanged(Z)V
  :L0
  .line 203
    return-void
.end method

.method private handleSetCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;)V
  .registers 3
  .prologue
  .line 145
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
  .line 146
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleRefreshState(Ljava/lang/Object;)V
  .line 147
    return-void
.end method

.method private handleShowDetail(Z)V
  .registers 3
  .prologue
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    if-eqz v0, :L0
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;->onShowDetail(Z)V
  :L0
  .line 191
    return-void
.end method

.method private handleStateChanged()V
  .registers 4
  .prologue
  .line 166
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->shouldAnnouncementBeDelayed()Z
    move-result v0
  .line 167
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    if-eqz v1, :L0
  .line 168
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    invoke-interface { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;->onStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .line 169
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mAnnounceNextStateChange:Z
    if-eqz v1, :L0
    if-nez v0, :L0
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->composeChangeAnnouncement()Ljava/lang/String;
    move-result-object v1
  .line 171
    if-eqz v1, :L0
  .line 172
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    invoke-interface { v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;->onAnnouncementRequested(Ljava/lang/CharSequence;)V
  :L0
  .line 176
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mAnnounceNextStateChange:Z
    if-eqz v1, :L2
    if-eqz v0, :L2
    const/4 v0, 1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mAnnounceNextStateChange:Z
  .line 177
    return-void
  :L2
  .line 176
    const/4 v0, 0
    goto :L1
.end method

.method private handleToggleStateChanged(Z)V
  .registers 3
  .prologue
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    if-eqz v0, :L0
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;->onToggleStateChanged(Z)V
  :L0
  .line 197
    return-void
.end method

.method public click()V
  .registers 3
  .prologue
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->sendEmptyMessage(I)Z
  .line 100
    return-void
.end method

.method protected composeChangeAnnouncement()Ljava/lang/String;
  .registers 2
  .prologue
  .line 184
    const/4 v0, 0
    return-object v0
.end method

.method public createTileView(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
  .registers 3
  .prologue
  .line 77
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;-><init>(Landroid/content/Context;)V
    return-object v0
.end method

.method public destroy()V
  .registers 3
  .prologue
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->sendEmptyMessage(I)Z
  .line 136
    return-void
.end method

.method public fireScanStateChanged(Z)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 131
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/16 v3, 9
    if-eqz p1, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->obtainMessage(III)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 132
    return-void
  :L1
    move v0, v1
  .line 131
    goto :L0
.end method

.method public fireToggleStateChanged(Z)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/16 v3, 8
    if-eqz p1, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->obtainMessage(III)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 128
    return-void
  :L1
    move v0, v1
  .line 127
    goto :L0
.end method

.method public getDetailAdapter()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
  .registers 2
  .prologue
  .line 81
    const/4 v0, 0
    return-object v0
.end method

.method public getHost()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
  .registers 2
  .prologue
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    return-object v0
.end method

.method public getState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TTState;"
    }
  .end annotation
  .registers 2
  .prologue
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    return-object v0
.end method

.method protected abstract handleClick()V
.end method

.method protected handleDestroy()V
  .registers 2
  .prologue
  .line 210
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->setListening(Z)V
  .line 211
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
  .line 212
    return-void
.end method

.method protected handleLongClick()V
  .registers 1
  .prologue
  .line 155
    return-void
.end method

.method protected handleRefreshState(Ljava/lang/Object;)V
  .registers 4
  .prologue
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mTmpState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;Ljava/lang/Object;)V
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mTmpState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mState:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->copyTo(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)Z
    move-result v0
  .line 160
    if-eqz v0, :L0
  .line 161
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleStateChanged()V
  :L0
  .line 163
    return-void
.end method

.method protected handleSecondaryClick()V
  .registers 1
  .prologue
  .line 151
    return-void
.end method

.method protected abstract handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TTState;",
      "Ljava/lang/Object;",
      ")V"
    }
  .end annotation
.end method

.method protected handleUserSwitch(I)V
  .registers 3
  .prologue
  .line 206
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleRefreshState(Ljava/lang/Object;)V
  .line 207
    return-void
.end method

.method public longClick()V
  .registers 3
  .prologue
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->sendEmptyMessage(I)Z
  .line 108
    return-void
.end method

.method protected abstract newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TTState;"
    }
  .end annotation
.end method

.method protected final refreshState()V
  .registers 2
  .prologue
  .line 115
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->refreshState(Ljava/lang/Object;)V
  .line 116
    return-void
.end method

.method protected final refreshState(Ljava/lang/Object;)V
  .registers 4
  .prologue
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v1, 5
    invoke-virtual { v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 120
    return-void
.end method

.method public secondaryClick()V
  .registers 3
  .prologue
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->sendEmptyMessage(I)Z
  .line 104
    return-void
.end method

.method public setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;)V
  .registers 4
  .prologue
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v1, 1
    invoke-virtual { v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 96
    return-void
.end method

.method protected shouldAnnouncementBeDelayed()Z
  .registers 2
  .prologue
  .line 180
    const/4 v0, 0
    return v0
.end method

.method public showDetail(Z)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 111
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v3, 6
    if-eqz p1, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->obtainMessage(III)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 112
    return-void
  :L1
    move v0, v1
  .line 111
    goto :L0
.end method

.method public supportsDualTargets()Z
  .registers 2
  .prologue
  .line 69
    const/4 v0, 0
    return v0
.end method

.method public userSwitch(I)V
  .registers 5
  .prologue
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
    const/4 v1, 7
    const/4 v2, 0
    invoke-virtual { v0, v1, p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->obtainMessage(III)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 124
    return-void
.end method
