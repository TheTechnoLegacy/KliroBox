.class public final Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
.super Ljava/lang/Object;
.source "H32Status.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  }
.end annotation

.field airplane:Z

.field batLevel:I

.field btConnected:Z

.field btEnabled:Z

.field final c:Landroid/content/Context;

.field charging:Z

.field data:Z

.field dir:I

.field netText:Ljava/lang/String;

.field netType:I

.field noService:Z

.field final pl:Landroid/telephony/PhoneStateListener;

.field plugged:Z

.field roaming:Z

.field final rx:Landroid/content/BroadcastReceiver;

.field sigLevel:I

.field started:Z

.field tm:Landroid/telephony/TelephonyManager;

.field validated:Z

.field final views:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;",
      ">;"
    }
  .end annotation
.end field

.field wifi:Z

.field wifiInet:Z

.field wifiLevel:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->views:Ljava/util/ArrayList;
  .line 25
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->batLevel:I
  .line 28
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifiInet:Z
  .line 30
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->noService:Z
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->validated:Z
  .line 33
    const-string v0, ""
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netText:Ljava/lang/String;
  .line 56
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Status;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->rx:Landroid/content/BroadcastReceiver;
  .line 123
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$2;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Status;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->pl:Landroid/telephony/PhoneStateListener;
  .line 43
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
  .line 44
    return-void
.end method

.method BluetoothAdapterState()V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L6
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 207
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v3
  .line 208
    if-eqz v3, :L4
    invoke-virtual { v3 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    move-result v2
    if-eqz v2, :L4
    move v2, v0
  :L1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->btEnabled:Z
  .line 209
    if-eqz v3, :L5
    const/4 v2, 1
    invoke-virtual { v3, v2 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v2
    const/4 v3, 2
    if-ne v2, v3, :L5
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->btConnected:Z
  :L3
  .line 214
    return-void
  :L4
    move v2, v1
  .line 208
    goto :L1
  :L5
    move v0, v1
  .line 209
    goto :L2
  :L6
  .line 211
    move-exception v0
  .line 212
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->btEnabled:Z
    goto :L3
.end method

.method apply(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)V
  .registers 12
  .prologue
    const/4 v9, 3
    const/4 v8, 2
    const/4 v7, 1
    const/4 v6, 4
    const/4 v5, 0
  .line 237
    iget-object v0, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->batLevel:I
    if-ltz v0, :L1
  .line 238
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->batLevel:I
  .line 239
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->charging:Z
    if-eqz v0, :L9
    const-string v0, "stat_sys_battery_charge"
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 240
    if-eqz v0, :L1
  .line 241
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
  .line 242
    iget-object v1, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 245
    iget-object v0, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->batText:Landroid/widget/TextView;
    if-eqz v0, :L2
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->batLevel:I
    if-ltz v0, :L2
  .line 246
    iget-object v0, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->batText:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->batLevel:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "%"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 249
    iget-object v0, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    if-eqz v0, :L4
  .line 250
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->btEnabled:Z
    if-eqz v0, :L11
  .line 251
    iget-object v1, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->btConnected:Z
    if-eqz v0, :L10
    const-string v0, "stat_sys_data_bluetooth_connected"
  :L3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 252
    iget-object v0, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L4
  .line 258
    const/4 v1, 0
  .line 259
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netText:Ljava/lang/String;
  .line 260
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->airplane:Z
    if-eqz v0, :L12
  .line 261
    const-string v0, "stat_sys_signal_flightmode"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 262
    const-string v0, ""
    move-object v3, v2
  :L5
  .line 278
    iget-object v2, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->signal:Landroid/widget/ImageView;
    if-eqz v2, :L6
  .line 279
    iget-object v2, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->signal:Landroid/widget/ImageView;
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L6
  .line 281
    iget-object v2, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->type:Landroid/widget/ImageView;
    if-eqz v2, :L7
  .line 282
    iget-object v2, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->type:Landroid/widget/ImageView;
    invoke-virtual { v2, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L7
  .line 284
    iget-object v1, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->netText:Landroid/widget/TextView;
    if-eqz v1, :L8
  .line 285
    iget-object v1, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->netText:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L8
  .line 287
    return-void
  :L9
  .line 239
    const-string v0, "stat_sys_battery"
    goto :L0
  :L10
  .line 251
    const-string v0, "stat_sys_data_bluetooth"
    goto :L3
  :L11
  .line 254
    iget-object v0, p1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L4
  :L12
  .line 263
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifi:Z
    if-eqz v0, :L15
  .line 264
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "stat_sys_wifi_signal_"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifiLevel:I
    invoke-static { v5, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-static { v6, v3 }, Ljava/lang/Math;->min(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->validated:Z
    if-eqz v0, :L14
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifiLevel:I
    if-lez v0, :L14
    const-string v0, "_fully"
  :L13
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    move-object v0, v2
    goto :L5
  :L14
    const-string v0, ""
    goto :L13
  :L15
  .line 265
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->noService:Z
    if-nez v0, :L16
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    if-nez v0, :L17
  :L16
  .line 266
    const-string v0, "stat_sys_signal_null"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    move-object v0, v2
    goto :L5
  :L17
  .line 268
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->roaming:Z
    if-eqz v0, :L23
    const-string v0, "stat_sys_r_signal_"
  :L18
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->sigLevel:I
    invoke-static { v6, v3 }, Ljava/lang/Math;->min(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->validated:Z
    if-eqz v0, :L24
    const-string v0, "_fully"
  :L19
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 269
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->data:Z
    if-eqz v0, :L29
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    if-lez v0, :L29
  .line 270
    const/4 v0, 7
    new-array v4, v0, [Ljava/lang/String;
    const-string v0, ""
    aput-object v0, v4, v5
    const-string v0, "g"
    aput-object v0, v4, v7
    const-string v0, "e"
    aput-object v0, v4, v8
    const-string v0, "3g"
    aput-object v0, v4, v9
    const-string v0, "h"
    aput-object v0, v4, v6
    const/4 v0, 5
    const-string v1, "4g"
    aput-object v1, v4, v0
    const/4 v0, 6
    const-string v1, "1x"
    aput-object v1, v4, v0
  .line 271
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->dir:I
    if-ne v0, v7, :L25
    const-string v0, "in_"
  :L20
  .line 272
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    iget-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->validated:Z
    if-eqz v1, :L28
    const-string v1, "stat_sys_data_fully_"
  :L21
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->dir:I
    if-nez v5, :L22
    iget-boolean v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->validated:Z
    if-nez v5, :L22
    const-string v0, ""
  :L22
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    aget-object v1, v4, v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 273
    if-nez v1, :L29
  .line 274
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "stat_sys_data_connected_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    aget-object v1, v4, v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    move-object v0, v2
    goto/16 :L5
  :L23
  .line 268
    const-string v0, "stat_sys_signal_"
    goto/16 :L18
  :L24
    const-string v0, ""
    goto/16 :L19
  :L25
  .line 271
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->dir:I
    if-ne v0, v8, :L26
    const-string v0, "out_"
    goto :L20
  :L26
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->dir:I
    if-ne v0, v9, :L27
    const-string v0, "inandout_"
    goto :L20
  :L27
    const-string v0, "connected_"
    goto :L20
  :L28
  .line 272
    const-string v1, "stat_sys_data_connected_"
    goto :L21
  :L29
    move-object v0, v2
    goto/16 :L5
.end method

.method public bind(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  .registers 3
  .prologue
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->views:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 48
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->refresh()V
  .line 49
    return-object p1
.end method

.method d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .registers 3
  .prologue
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method isAirplane()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 218
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "airplane_mode_on"
    const/4 v3, 0
    invoke-static { v1, v2, v3 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L1
    move-result v1
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
  .line 220
    return v0
  :L3
  .line 219
    move-exception v1
    goto :L2
.end method

.method pollNetwork()V
  .catch Ljava/lang/Throwable; { :L0 .. :L18 } :L8
  .registers 5
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  :L0
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->BluetoothAdapterState()V
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    const-string v3, "connectivity"
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/ConnectivityManager;
  .line 157
    invoke-virtual { v0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object v3
  .line 158
    if-eqz v3, :L4
    invoke-virtual { v3 }, Landroid/net/NetworkInfo;->getType()I
    move-result v0
    if-ne v0, v1, :L4
    invoke-virtual { v3 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v0
    if-eqz v0, :L4
    move v0, v1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifi:Z
  .line 159
    if-eqz v3, :L5
    invoke-virtual { v3 }, Landroid/net/NetworkInfo;->getType()I
    move-result v0
    if-nez v0, :L5
    invoke-virtual { v3 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v0
    if-eqz v0, :L5
    move v0, v1
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->data:Z
  .line 160
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifi:Z
    if-eqz v0, :L6
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "wifi"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
  .line 162
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v1
  .line 163
    const/4 v2, 5
    invoke-static { v1, v2 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->wifiLevel:I
  .line 164
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;
    move-result-object v0
    const-string v1, "\""
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netText:Ljava/lang/String;
  :L3
  .line 202
    return-void
  :L4
    move v0, v2
  .line 158
    goto :L1
  :L5
    move v0, v2
  .line 159
    goto :L2
  :L6
  .line 165
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->data:Z
    if-eqz v0, :L15
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    if-eqz v0, :L15
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netText:Ljava/lang/String;
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkType()I
    move-result v0
  .line 168
    packed-switch v0, :L19
  :L7
  .line 193
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L8
  .line 199
    move-exception v0
    goto :L3
  :L9
  .line 170
    const/4 v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L10
  .line 173
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L11
  .line 178
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L12
  .line 184
    const/4 v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L13
  .line 187
    const/4 v0, 5
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L14
  .line 190
    const/4 v0, 6
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L15
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    if-eqz v0, :L17
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->airplane:Z
    if-nez v0, :L17
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v0
  :L16
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netText:Ljava/lang/String;
  .line 197
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->netType:I
    goto :L3
  :L17
  .line 196
    const-string v0, ""
  :L18
    goto :L16
  .line 168
  :L19
  .packed-switch 1
    :L9
    :L10
    :L11
    :L14
    :L11
    :L11
    :L7
    :L12
    :L12
    :L12
    :L7
    :L7
    :L13
    :L7
    :L12
  .end packed-switch
.end method

.method refresh()V
  .registers 3
  .prologue
  .line 225
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->isAirplane()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->airplane:Z
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->views:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  .line 227
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->apply(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)V
    goto :L0
  :L1
  .line 229
    return-void
.end method

.method public start()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L5
  .registers 4
  .prologue
  .line 76
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->started:Z
    if-eqz v0, :L1
  :L0
  .line 102
    return-void
  :L1
  .line 79
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->started:Z
  .line 80
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 81
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 82
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 83
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 84
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 85
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 86
    const-string v1, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 87
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 88
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  :L2
  .line 90
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L3
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->pl:Landroid/telephony/PhoneStateListener;
    const/16 v2, 449
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L4
  .line 101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->pollNetwork()V
    goto :L0
  :L5
  .line 98
    move-exception v0
  .line 99
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    goto :L4
  :L6
  .line 91
    move-exception v0
    goto :L3
.end method

.method public stop()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L5
  .registers 4
  .prologue
    const/4 v1, 0
  .line 105
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->started:Z
    if-nez v0, :L1
  :L0
  .line 121
    return-void
  :L1
  .line 108
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->started:Z
  :L2
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L3
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    if-eqz v0, :L0
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->tm:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->pl:Landroid/telephony/PhoneStateListener;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L4
    goto :L0
  :L5
  .line 118
    move-exception v0
    goto :L0
  :L6
  .line 111
    move-exception v0
    goto :L3
.end method

.method public unbind(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)V
  .registers 3
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->views:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 54
    return-void
.end method
