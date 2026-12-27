.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Cell"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
    "<",
    "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;",
    ">;"
  }
.end annotation

.field final watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
  .registers 5
  .prologue
  .line 197
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
  .line 198
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->mContext:Landroid/content/Context;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;)V
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
  .line 204
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;)V
  .registers 1
  .prologue
  .line 193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->refreshState()V
    return-void
.end method

.method public createTileView(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
  .registers 3
  .prologue
  .line 208
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;-><init>(Landroid/content/Context;)V
    return-object v0
.end method

.method protected handleClick()V
  .registers 3
  .prologue
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.DATA_ROAMING_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  .line 224
    return-void
.end method

.method protected handleLongClick()V
  .registers 1
  .prologue
  .line 228
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->handleClick()V
  .line 229
    return-void
.end method

.method protected handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;Ljava/lang/Object;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L6
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L6
  .registers 8
  .prologue
    const/4 v4, 1
  .line 233
    iput-boolean v4, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->visible:Z
  .line 234
    iput-boolean v4, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->filter:Z
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->mContext:Landroid/content/Context;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_rssi_emergency_only:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 236
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_signal_disabled:I
  :L0
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->mContext:Landroid/content/Context;
    const-string v2, "phone"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 239
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v2
    if-eq v2, v4, :L1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->mContext:Landroid/content/Context;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->airplane(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L4
  :L1
  .line 240
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_signal_no_signal:I
  :L2
    move-object v2, v3
  :L3
  .line 251
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->get(I)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    move-result-object v0
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .line 252
    iput-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->label:Ljava/lang/String;
  .line 253
    iput-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->contentDescription:Ljava/lang/String;
  .line 254
    iput-object v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->dualLabelContentDescription:Ljava/lang/String;
  .line 255
    return-void
  :L4
  .line 242
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_signal_full_4:I
  .line 243
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v2
  .line 244
    if-eqz v2, :L7
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
  :L5
    move-result v0
    if-lez v0, :L7
    move v0, v1
  .line 245
    goto :L3
  :L6
  .line 248
    move-exception v0
    move v0, v1
    move-object v2, v3
    goto :L3
  :L7
    move v0, v1
    move-object v2, v3
    goto :L3
.end method

.method protected bridge synthetic handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;Ljava/lang/Object;)V
  .registers 3
  .prologue
  .line 193
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;Ljava/lang/Object;)V
    return-void
.end method

.method protected newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
  .registers 2
  .prologue
  .line 213
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;-><init>()V
    return-object v0
.end method

.method protected bridge synthetic newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .registers 2
  .prologue
  .line 193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
    move-result-object v0
    return-object v0
.end method

.method public setListening(Z)V
  .registers 3
  .prologue
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;->watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->set(Z)V
  .line 219
    return-void
.end method
