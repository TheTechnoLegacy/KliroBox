.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Wifi"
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
  .line 105
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
  .line 106
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->mContext:Landroid/content/Context;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;)V
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
  .line 112
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;)V
  .registers 1
  .prologue
  .line 101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->refreshState()V
    return-void
.end method

.method public createTileView(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
  .registers 3
  .prologue
  .line 121
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;-><init>(Landroid/content/Context;)V
    return-object v0
.end method

.method protected handleClick()V
  .registers 3
  .prologue
  .line 140
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->wm()Landroid/net/wifi/WifiManager;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->wm()Landroid/net/wifi/WifiManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v0
    if-nez v0, :L2
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z
    move-result v0
    if-nez v0, :L1
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.WIFI_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  :L1
  .line 143
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->refreshState()V
  .line 144
    return-void
  :L2
  .line 140
    const/4 v0, 0
    goto :L0
.end method

.method protected handleLongClick()V
  .registers 3
  .prologue
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.WIFI_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  .line 154
    return-void
.end method

.method protected handleSecondaryClick()V
  .registers 3
  .prologue
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.WIFI_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  .line 149
    return-void
.end method

.method protected handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;Ljava/lang/Object;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L10
  .catch Ljava/lang/Throwable; { :L2 .. :L4 } :L11
  .catch Ljava/lang/Throwable; { :L7 .. :L9 } :L11
  .registers 12
  .prologue
    const/4 v3, 0
    const/4 v5, 1
  .line 158
    iput-boolean v5, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->visible:Z
  .line 159
    iput-boolean v5, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->filter:Z
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->mContext:Landroid/content/Context;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_wifi_label:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
  .line 161
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_no_network:I
  :L0
  .line 164
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->wm()Landroid/net/wifi/WifiManager;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
  :L1
    move-result v4
  :L2
  .line 165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->wm()Landroid/net/wifi/WifiManager;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v2
  .line 166
    if-eqz v4, :L3
    if-eqz v2, :L3
    invoke-virtual { v2 }, Landroid/net/wifi/WifiInfo;->getNetworkId()I
    move-result v6
    const/4 v7, -1
    if-eq v6, v7, :L3
    move v3, v5
  :L3
  .line 167
    if-nez v4, :L6
  .line 168
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_disabled:I
  :L4
    move v2, v3
  :L5
  .line 184
    iput-boolean v4, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->enabled:Z
  .line 185
    iput-boolean v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->connected:Z
  .line 186
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->get(I)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    move-result-object v0
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .line 187
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->label:Ljava/lang/String;
  .line 188
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->contentDescription:Ljava/lang/String;
  .line 189
    iput-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->dualLabelContentDescription:Ljava/lang/String;
  .line 190
    return-void
  :L6
  .line 169
    if-eqz v3, :L4
  .line 170
    const/4 v6, 5
  :L7
    new-array v6, v6, [I
    const/4 v7, 0
    sget v8, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_full_0:I
    aput v8, v6, v7
    const/4 v7, 1
    sget v8, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_full_1:I
    aput v8, v6, v7
    const/4 v7, 2
    sget v8, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_full_2:I
    aput v8, v6, v7
    const/4 v7, 3
    sget v8, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_full_3:I
    aput v8, v6, v7
    const/4 v7, 4
    sget v8, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_wifi_full_4:I
    aput v8, v6, v7
  .line 172
    invoke-virtual { v2 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v7
    const/4 v8, 5
    invoke-static { v7, v8 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
    move-result v7
    aget v0, v6, v7
  .line 173
    invoke-virtual { v2 }, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;
    move-result-object v2
  .line 174
    if-eqz v2, :L8
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v6
    if-le v6, v5, :L8
    const-string v5, "\""
    invoke-virtual { v2, v5 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L8
  .line 175
    const/4 v5, 1
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v6
    add-int/lit8 v6, v6, -1
    invoke-virtual { v2, v5, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
  :L8
  .line 177
    if-eqz v2, :L4
    const-string v5, "unknown"
    invoke-virtual { v2, v5 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
  :L9
    move-result v5
    if-nez v5, :L4
    move-object v1, v2
  .line 178
    goto :L4
  :L10
  .line 181
    move-exception v2
    move v2, v3
    move v4, v3
    goto :L5
  :L11
    move-exception v2
    move v2, v3
    goto :L5
.end method

.method protected bridge synthetic handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;Ljava/lang/Object;)V
  .registers 3
  .prologue
  .line 101
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;Ljava/lang/Object;)V
    return-void
.end method

.method protected newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
  .registers 2
  .prologue
  .line 126
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;-><init>()V
    return-object v0
.end method

.method protected bridge synthetic newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .registers 2
  .prologue
  .line 101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
    move-result-object v0
    return-object v0
.end method

.method public setListening(Z)V
  .registers 3
  .prologue
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->set(Z)V
  .line 132
    return-void
.end method

.method public supportsDualTargets()Z
  .registers 2
  .prologue
  .line 116
    const/4 v0, 1
    return v0
.end method

.method wm()Landroid/net/wifi/WifiManager;
  .registers 3
  .prologue
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "wifi"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
    return-object v0
.end method
