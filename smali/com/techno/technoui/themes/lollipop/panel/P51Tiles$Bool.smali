.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Bool"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
    "<",
    "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;",
    ">;"
  }
.end annotation

.field final id:Ljava/lang/String;

.field final watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 263
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
  .line 264
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
  .line 265
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mContext:Landroid/content/Context;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;)V
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
  .line 271
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;)V
  .registers 1
  .prologue
  .line 258
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->refreshState()V
    return-void
.end method

.method protected handleClick()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Throwable; { :L3 .. :L5 } :L6
  .catch Ljava/lang/Throwable; { :L7 .. :L8 } :L6
  .catch Ljava/lang/Throwable; { :L9 .. :L11 } :L12
  .catch Ljava/lang/Throwable; { :L13 .. :L16 } :L6
  .catch Ljava/lang/Throwable; { :L17 .. :L20 } :L21
  .catch Ljava/lang/Throwable; { :L22 .. :L26 } :L6
  .catch Ljava/lang/Throwable; { :L27 .. :L29 } :L30
  .catch Ljava/lang/Throwable; { :L31 .. :L39 } :L6
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 290
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mContext:Landroid/content/Context;
  :L0
  .line 292
    const-string v0, "bt"
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  .line 293
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v0
  .line 294
    if-eqz v0, :L4
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    move-result v1
    if-eqz v1, :L3
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->disable()Z
  :L1
    move-result v0
    if-eqz v0, :L4
  :L2
  .line 329
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->refreshState()V
  .line 330
    return-void
  :L3
  .line 294
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->enable()Z
    move-result v0
    if-nez v0, :L2
  :L4
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.BLUETOOTH_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  :L5
    goto :L2
  :L6
  .line 326
    move-exception v0
  .line 327
    sput-boolean v2, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->torch:Z
    goto :L2
  :L7
  .line 297
    const-string v0, "inversion"
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L15
  .line 298
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v4, "accessibility_display_inversion_enabled"
    const/4 v5, 0
    invoke-static { v0, v4, v5 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L8
    move-result v0
    if-eqz v0, :L14
    move v0, v1
  :L9
  .line 300
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "accessibility_display_inversion_enabled"
    if-eqz v0, :L10
    move v1, v2
  :L10
    invoke-static { v3, v4, v1 }, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L11
    goto :L2
  :L12
  .line 301
    move-exception v0
  :L13
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    goto :L2
  :L14
    move v0, v2
  .line 298
    goto :L9
  :L15
  .line 304
    const-string v0, "airplane"
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L25
  .line 305
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->airplane(Landroid/content/Context;)Z
  :L16
    move-result v4
  :L17
  .line 307
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v5
    const-string v6, "airplane_mode_on"
    if-eqz v4, :L23
    move v0, v2
  :L18
    invoke-static { v5, v6, v0 }, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  .line 308
    new-instance v0, Landroid/content/Intent;
    const-string v5, "android.intent.action.AIRPLANE_MODE"
    invoke-direct { v0, v5 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v5, "state"
    if-nez v4, :L24
  :L19
    invoke-virtual { v0, v5, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
  :L20
    goto :L2
  :L21
  .line 309
    move-exception v0
  :L22
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.AIRPLANE_MODE_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    goto :L2
  :L23
    move v0, v1
  .line 307
    goto :L18
  :L24
    move v1, v2
  .line 308
    goto :L19
  :L25
  .line 312
    const-string v0, "rotation"
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L33
  .line 313
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v4, "accelerometer_rotation"
    const/4 v5, 1
    invoke-static { v0, v4, v5 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L26
    move-result v0
    if-eqz v0, :L32
    move v0, v1
  :L27
  .line 315
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "accelerometer_rotation"
    if-eqz v0, :L28
    move v1, v2
  :L28
    invoke-static { v3, v4, v1 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L29
    goto/16 :L2
  :L30
  .line 316
    move-exception v0
  :L31
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    const-string v1, "android.settings.DISPLAY_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    goto/16 :L2
  :L32
    move v0, v2
  .line 313
    goto :L27
  :L33
  .line 319
    const-string v0, "flashlight"
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L38
  .line 320
    const-string v0, "camera"
    invoke-virtual { v3, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/hardware/camera2/CameraManager;
  .line 321
    invoke-virtual { v0 }, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0
    aget-object v4, v3, v4
    sget-boolean v3, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->torch:Z
    if-nez v3, :L36
    move v3, v1
  :L34
    invoke-virtual { v0, v4, v3 }, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
  .line 322
    sget-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->torch:Z
    if-nez v0, :L37
  :L35
    sput-boolean v1, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->torch:Z
    goto/16 :L2
  :L36
    move v3, v2
  .line 321
    goto :L34
  :L37
    move v1, v2
  .line 322
    goto :L35
  :L38
  .line 324
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->handleLongClick()V
  :L39
    goto/16 :L2
.end method

.method protected handleLongClick()V
  .registers 3
  .prologue
  .line 339
    const-string v0, "bt"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "android.settings.BLUETOOTH_SETTINGS"
  :L0
  .line 346
    if-eqz v0, :L1
  .line 347
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  :L1
  .line 349
    return-void
  :L2
  .line 340
    const-string v0, "airplane"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "android.settings.AIRPLANE_MODE_SETTINGS"
    goto :L0
  :L3
  .line 341
    const-string v0, "location"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"
    goto :L0
  :L4
  .line 342
    const-string v0, "rotation"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
    const-string v0, "android.settings.DISPLAY_SETTINGS"
    goto :L0
  :L5
  .line 343
    const-string v0, "cast"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
    const-string v0, "android.settings.CAST_SETTINGS"
    goto :L0
  :L6
  .line 344
    const-string v0, "hotspot"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
    const-string v0, "android.settings.TETHER_SETTINGS"
    goto :L0
  :L7
  .line 345
    const-string v0, "inversion"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"
    goto :L0
  :L8
    const/4 v0, 0
    goto :L0
.end method

.method protected handleSecondaryClick()V
  .registers 1
  .prologue
  .line 334
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->handleLongClick()V
  .line 335
    return-void
.end method

.method protected handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;Ljava/lang/Object;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L69
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L70
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L71
  .catch Ljava/lang/Throwable; { :L5 .. :L8 } :L72
  .catch Ljava/lang/Throwable; { :L13 .. :L14 } :L72
  .catch Ljava/lang/Throwable; { :L15 .. :L16 } :L69
  .catch Ljava/lang/Throwable; { :L17 .. :L18 } :L70
  .catch Ljava/lang/Throwable; { :L19 .. :L23 } :L71
  .catch Ljava/lang/Throwable; { :L24 .. :L25 } :L69
  .catch Ljava/lang/Throwable; { :L26 .. :L27 } :L70
  .catch Ljava/lang/Throwable; { :L28 .. :L31 } :L71
  .catch Ljava/lang/Throwable; { :L32 .. :L33 } :L69
  .catch Ljava/lang/Throwable; { :L35 .. :L36 } :L70
  .catch Ljava/lang/Throwable; { :L37 .. :L38 } :L71
  .catch Ljava/lang/Throwable; { :L40 .. :L41 } :L70
  .catch Ljava/lang/Throwable; { :L42 .. :L43 } :L71
  .catch Ljava/lang/Throwable; { :L44 .. :L45 } :L69
  .catch Ljava/lang/Throwable; { :L45 .. :L46 } :L70
  .catch Ljava/lang/Throwable; { :L47 .. :L50 } :L71
  .catch Ljava/lang/Throwable; { :L51 .. :L52 } :L69
  .catch Ljava/lang/Throwable; { :L54 .. :L55 } :L70
  .catch Ljava/lang/Throwable; { :L56 .. :L60 } :L71
  .catch Ljava/lang/Throwable; { :L61 .. :L62 } :L69
  .catch Ljava/lang/Throwable; { :L62 .. :L63 } :L73
  .catch Ljava/lang/Throwable; { :L64 .. :L65 } :L69
  .catch Ljava/lang/Throwable; { :L65 .. :L66 } :L73
  .registers 12
  .prologue
    const/4 v8, 2
    const/4 v2, 1
    const/4 v4, 0
  .line 353
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->mContext:Landroid/content/Context;
  .line 354
    iput-boolean v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->visible:Z
  :L0
  .line 359
    const-string v0, "bt"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L15
  .line 360
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v6
  .line 361
    if-eqz v6, :L12
    invoke-virtual { v6 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
  :L1
    move-result v0
    if-eqz v0, :L12
    move v3, v2
  :L2
  .line 362
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_bluetooth_label:I
  :L3
  .line 363
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_bluetooth_off:I
  :L4
  .line 364
    if-eqz v3, :L8
  .line 365
    const/4 v7, 1
  :L5
    invoke-virtual { v6, v7 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v7
    if-eq v7, v8, :L6
    const/4 v7, 2
  .line 366
    invoke-virtual { v6, v7 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v6
    if-ne v6, v8, :L7
  :L6
    move v4, v2
  :L7
  .line 367
    if-eqz v4, :L13
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_bluetooth_connected:I
  :L8
    move v2, v0
  :L9
  .line 400
    iput-boolean v3, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->value:Z
  .line 401
    if-nez v2, :L67
    const/4 v0, 0
  :L10
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
  .line 402
    if-nez v1, :L68
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
  :L11
  .line 403
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->label:Ljava/lang/String;
  .line 404
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->contentDescription:Ljava/lang/String;
  .line 405
    iput-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;->dualLabelContentDescription:Ljava/lang/String;
  .line 406
    return-void
  :L12
    move v3, v4
  .line 361
    goto :L2
  :L13
  .line 367
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_bluetooth_on:I
  :L14
    goto :L8
  :L15
  .line 369
    const-string v0, "inversion"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L24
  .line 370
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "accessibility_display_inversion_enabled"
    const/4 v3, 0
    invoke-static { v0, v1, v3 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L16
    move-result v0
    if-eqz v0, :L21
    move v3, v2
  :L17
  .line 371
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_inversion_label:I
  :L18
  .line 372
    if-eqz v3, :L22
  :L19
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_invert_colors_enable:I
  :L20
    move v2, v0
    goto :L9
  :L21
    move v3, v4
  .line 370
    goto :L17
  :L22
  .line 372
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_invert_colors_disable:I
  :L23
    goto :L20
  :L24
  .line 373
    const-string v0, "airplane"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L32
  .line 374
    invoke-static { v5 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->airplane(Landroid/content/Context;)Z
  :L25
    move-result v3
  :L26
  .line 375
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_airplane_mode_label:I
  :L27
  .line 376
    if-eqz v3, :L30
  :L28
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_signal_airplane_enable:I
  :L29
    move v2, v0
    goto :L9
  :L30
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_signal_airplane_disable:I
  :L31
    goto :L29
  :L32
  .line 377
    const-string v0, "rotation"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L44
  .line 378
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "accelerometer_rotation"
    const/4 v3, 1
    invoke-static { v0, v1, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L33
    move-result v0
    if-eqz v0, :L39
    move v3, v2
  :L34
  .line 379
    if-eqz v3, :L40
  :L35
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_rotation_unlocked_label:I
  :L36
  .line 380
    if-eqz v3, :L42
  :L37
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_portrait_to_auto_rotate:I
  :L38
    move v2, v0
    goto :L9
  :L39
    move v3, v4
  .line 378
    goto :L34
  :L40
  .line 379
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_rotation_locked_portrait_label:I
  :L41
    goto :L36
  :L42
  .line 380
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_portrait_from_auto_rotate:I
  :L43
    goto :L38
  :L44
  .line 381
    const-string v0, "flashlight"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L51
  .line 382
    sget-boolean v3, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->torch:Z
  :L45
  .line 383
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_flashlight_label:I
  :L46
  .line 384
    if-eqz v3, :L49
  :L47
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_signal_flashlight_enable:I
  :L48
    move v2, v0
    goto/16 :L9
  :L49
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_signal_flashlight_disable:I
  :L50
    goto :L48
  :L51
  .line 385
    const-string v0, "location"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L61
  .line 386
    const-string v0, "location"
    invoke-virtual { v5, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/location/LocationManager;
  .line 387
    const-string v1, "gps"
    invoke-virtual { v0, v1 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L53
    const-string v1, "network"
    invoke-virtual { v0, v1 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
  :L52
    move-result v0
    if-eqz v0, :L58
  :L53
    move v3, v2
  :L54
  .line 388
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_location_label:I
  :L55
  .line 389
    if-eqz v3, :L59
  :L56
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_signal_location_enable:I
  :L57
    move v2, v0
  .line 390
    goto/16 :L9
  :L58
    move v3, v4
  .line 387
    goto :L54
  :L59
  .line 389
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_signal_location_disable:I
  :L60
    goto :L57
  :L61
  .line 390
    const-string v0, "cast"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L64
  .line 391
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_cast_title:I
  :L62
  .line 392
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_cast_off:I
  :L63
    move v1, v0
    move v3, v4
    goto/16 :L9
  :L64
  .line 394
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$string;->quick_settings_hotspot_label:I
  :L65
  .line 395
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_hotspot_disable:I
  :L66
    move v1, v0
    move v3, v4
    goto/16 :L9
  :L67
  .line 401
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->get(I)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    move-result-object v0
    goto/16 :L10
  :L68
  .line 402
    invoke-virtual { v5, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L11
  :L69
  .line 397
    move-exception v0
    move v1, v4
    move v2, v4
    move v3, v4
    goto/16 :L9
  :L70
    move-exception v0
    move v1, v4
    move v2, v4
    goto/16 :L9
  :L71
    move-exception v0
    move v2, v4
    goto/16 :L9
  :L72
    move-exception v2
    move v2, v0
    goto/16 :L9
  :L73
    move-exception v1
    move v1, v0
    move v2, v4
    move v3, v4
    goto/16 :L9
.end method

.method protected bridge synthetic handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;Ljava/lang/Object;)V
  .registers 3
  .prologue
  .line 258
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->handleUpdateState(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;Ljava/lang/Object;)V
    return-void
.end method

.method protected newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;
  .registers 2
  .prologue
  .line 280
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;-><init>()V
    return-object v0
.end method

.method protected bridge synthetic newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;
  .registers 2
  .prologue
  .line 258
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->newTileState()Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$BooleanState;
    move-result-object v0
    return-object v0
.end method

.method public setListening(Z)V
  .registers 3
  .prologue
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->watch:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->set(Z)V
  .line 286
    return-void
.end method

.method public supportsDualTargets()Z
  .registers 3
  .prologue
  .line 275
    const-string v0, "bt"
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method
