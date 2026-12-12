.class public Lcom/techno/technoui/l51/L51Qs;
.super Landroid/view/ViewGroup;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/l51/L51Qs$Closer;,
    Lcom/techno/technoui/l51/L51Qs$Tile;
  }
.end annotation

.field final static COLUMNS:I = 3

.field final static IDS:[Ljava/lang/String;

.field final static TILE_ASPECT:F = 1.2F

.field final brightTop:I

.field final brightness:Landroid/widget/SeekBar;

.field final brightnessView:Landroid/widget/LinearLayout;

.field final cellH:I

.field final cellW:I

.field final closer:Lcom/techno/technoui/l51/L51Qs$Closer;

.field final h:Landroid/os/Handler;

.field final largeH:I

.field final largeW:I

.field final obs:Landroid/database/ContentObserver;

.field final padBottom:I

.field final rx:Landroid/content/BroadcastReceiver;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field final tiles:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/l51/L51Qs$Tile;",
      ">;"
    }
  .end annotation
.end field

.field torch:Z

.field final underlap:I

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 44
    const/16 v0, 10
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "wifi"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "bt"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "inversion"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "cell"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "airplane"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "rotation"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "flashlight"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "location"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "cast"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "hotspot"
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/l51/L51Qs;->IDS:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/l51/L51Qs$Closer;)V
  .registers 10
  .prologue
    const/high16 v6, 0x41a00000
    const/high16 v4, 0x41000000
    const v3, 1067030938
    const/high16 v5, 0x41800000
    const/4 v0, 0
  .line 205
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 48
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
  .line 51
    new-instance v1, Landroid/os/Handler;
    invoke-direct { v1 }, Landroid/os/Handler;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->h:Landroid/os/Handler;
  .line 191
    new-instance v1, Lcom/techno/technoui/l51/L51Qs$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Qs$1;-><init>(Lcom/techno/technoui/l51/L51Qs;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->rx:Landroid/content/BroadcastReceiver;
  .line 197
    new-instance v1, Lcom/techno/technoui/l51/L51Qs$2;
    new-instance v2, Landroid/os/Handler;
    invoke-direct { v2 }, Landroid/os/Handler;-><init>()V
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/l51/L51Qs$2;-><init>(Lcom/techno/technoui/l51/L51Qs;Landroid/os/Handler;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->obs:Landroid/database/ContentObserver;
  .line 206
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 207
    iput-object p2, p0, Lcom/techno/technoui/l51/L51Qs;->closer:Lcom/techno/technoui/l51/L51Qs$Closer;
  .line 208
    const/high16 v1, 0x42b00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->cellH:I
  .line 209
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->cellH:I
    int-to-float v1, v1
    mul-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->cellW:I
  .line 210
    const/high16 v1, 0x42e00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->largeH:I
  .line 211
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->largeH:I
    int-to-float v1, v1
    mul-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->largeW:I
  .line 212
    invoke-static { p1, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->padBottom:I
  .line 213
    invoke-static { p1, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->underlap:I
  .line 214
    const/high16 v1, 0x40c00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightTop:I
  .line 216
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
  .line 217
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    invoke-static { p1, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p1, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v1, v2, v0, v3, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 218
    new-instance v1, Landroid/widget/SeekBar;
    invoke-direct { v1, p1 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
  .line 219
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    const/16 v2, 255
    invoke-virtual { v1, v2 }, Landroid/widget/SeekBar;->setMax(I)V
  .line 220
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    invoke-static { p1, v6 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p1, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p1, v6 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p1, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/SeekBar;->setPadding(IIII)V
  .line 221
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    const/4 v2, -1
    invoke-static { v2 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
  .line 222
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    const v2, 1308622847
    invoke-static { v2 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .line 223
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    invoke-virtual { v1, v0 }, Landroid/widget/SeekBar;->setSplitTrack(Z)V
  .line 224
    const-string v1, "ic_brightness_thumb"
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 225
    if-eqz v1, :L0
  .line 226
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    invoke-virtual { v2, v1 }, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 228
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    new-instance v2, Lcom/techno/technoui/l51/L51Qs$3;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/l51/L51Qs$3;-><init>(Lcom/techno/technoui/l51/L51Qs;)V
    invoke-virtual { v1, v2 }, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 250
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -2
    const/high16 v5, 0x3f800000
    invoke-direct { v3, v0, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 251
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Qs;->addView(Landroid/view/View;)V
  .line 252
    sget-object v1, Lcom/techno/technoui/l51/L51Qs;->IDS:[Ljava/lang/String;
    array-length v2, v1
  :L1
    if-ge v0, v2, :L2
    aget-object v3, v1, v0
  .line 253
    new-instance v4, Lcom/techno/technoui/l51/L51Qs$Tile;
    invoke-direct { v4, p0, p1, v3 }, Lcom/techno/technoui/l51/L51Qs$Tile;-><init>(Lcom/techno/technoui/l51/L51Qs;Landroid/content/Context;Ljava/lang/String;)V
  .line 254
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 255
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/l51/L51Qs;->addView(Landroid/view/View;)V
  .line 252
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 257
    return-void
.end method

.method click(Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L7
  .catch Ljava/lang/Throwable; { :L4 .. :L6 } :L7
  .catch Ljava/lang/Throwable; { :L8 .. :L11 } :L7
  .catch Ljava/lang/Throwable; { :L12 .. :L15 } :L16
  .catch Ljava/lang/Throwable; { :L17 .. :L31 } :L7
  .catch Ljava/lang/Throwable; { :L32 .. :L34 } :L35
  .catch Ljava/lang/Throwable; { :L36 .. :L40 } :L7
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 440
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Qs;->svc:Landroid/accessibilityservice/AccessibilityService;
  :L0
  .line 442
    const-string v0, "wifi"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 443
    invoke-virtual { v4 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "wifi"
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
  .line 444
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v3
    if-nez v3, :L3
  :L1
    invoke-virtual { v0, v1 }, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z
    move-result v0
    if-nez v0, :L2
  .line 445
    const-string v0, "android.settings.WIFI_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
  :L2
  .line 487
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->h:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/l51/L51Qs$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Qs$4;-><init>(Lcom/techno/technoui/l51/L51Qs;)V
    const-wide/16 v2, 150
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 493
    return-void
  :L3
    move v1, v2
  .line 444
    goto :L1
  :L4
  .line 447
    const-string v0, "bt"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  .line 448
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v0
  .line 449
    if-eqz v0, :L9
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    move-result v3
    if-eqz v3, :L8
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->disable()Z
    move-result v0
    if-eqz v0, :L9
  :L5
  .line 450
    if-nez v1, :L2
  .line 451
    const-string v0, "android.settings.BLUETOOTH_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
  :L6
    goto :L2
  :L7
  .line 484
    move-exception v0
  .line 485
    iput-boolean v2, p0, Lcom/techno/technoui/l51/L51Qs;->torch:Z
    goto :L2
  :L8
  .line 449
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->enable()Z
    move-result v0
    if-nez v0, :L5
  :L9
    move v1, v2
    goto :L5
  :L10
  .line 453
    const-string v0, "airplane"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L21
  .line 454
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "airplane_mode_on"
    const/4 v5, 0
    invoke-static { v0, v3, v5 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L11
    move-result v0
    if-eqz v0, :L18
    move v0, v1
  :L12
  .line 456
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v5
    const-string v6, "airplane_mode_on"
    if-eqz v0, :L19
    move v3, v2
  :L13
    invoke-static { v5, v6, v3 }, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  .line 457
    new-instance v3, Landroid/content/Intent;
    const-string v5, "android.intent.action.AIRPLANE_MODE"
    invoke-direct { v3, v5 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v5, "state"
    if-nez v0, :L20
  :L14
    invoke-virtual { v3, v5, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
  :L15
    goto :L2
  :L16
  .line 458
    move-exception v0
  :L17
  .line 459
    const-string v0, "android.settings.AIRPLANE_MODE_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L2
  :L18
    move v0, v2
  .line 454
    goto :L12
  :L19
    move v3, v1
  .line 456
    goto :L13
  :L20
    move v1, v2
  .line 457
    goto :L14
  :L21
  .line 461
    const-string v0, "rotation"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L25
  .line 462
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "accelerometer_rotation"
    const/4 v5, 1
    invoke-static { v0, v3, v5 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L24
    move v0, v1
  :L22
  .line 463
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "accelerometer_rotation"
    if-eqz v0, :L23
    move v1, v2
  :L23
    invoke-static { v3, v4, v1 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    goto/16 :L2
  :L24
    move v0, v2
  .line 462
    goto :L22
  :L25
  .line 464
    const-string v0, "flashlight"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L28
  .line 465
    const-string v0, "camera"
    invoke-virtual { v4, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/hardware/camera2/CameraManager;
  .line 466
    iget-boolean v3, p0, Lcom/techno/technoui/l51/L51Qs;->torch:Z
    if-nez v3, :L27
  :L26
    iput-boolean v1, p0, Lcom/techno/technoui/l51/L51Qs;->torch:Z
  .line 467
    invoke-virtual { v0 }, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;
    move-result-object v1
    const/4 v3, 0
    aget-object v1, v1, v3
    iget-boolean v3, p0, Lcom/techno/technoui/l51/L51Qs;->torch:Z
    invoke-virtual { v0, v1, v3 }, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    goto/16 :L2
  :L27
    move v1, v2
  .line 466
    goto :L26
  :L28
  .line 468
    const-string v0, "cell"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L29
  .line 469
    const-string v0, "android.settings.DATA_ROAMING_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto/16 :L2
  :L29
  .line 470
    const-string v0, "location"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L30
  .line 471
    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto/16 :L2
  :L30
  .line 472
    const-string v0, "inversion"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L38
  .line 473
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "accessibility_display_inversion_enabled"
    const/4 v5, 0
    invoke-static { v0, v3, v5 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L31
    move-result v0
    if-eqz v0, :L37
    move v0, v1
  :L32
  .line 475
    invoke-virtual { v4 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "accessibility_display_inversion_enabled"
    if-eqz v0, :L33
    move v1, v2
  :L33
    invoke-static { v3, v4, v1 }, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L34
    goto/16 :L2
  :L35
  .line 476
    move-exception v0
  :L36
  .line 477
    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto/16 :L2
  :L37
    move v0, v2
  .line 473
    goto :L32
  :L38
  .line 479
    const-string v0, "cast"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L39
  .line 480
    const-string v0, "android.settings.CAST_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto/16 :L2
  :L39
  .line 481
    const-string v0, "hotspot"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 482
    const-string v0, "android.settings.TETHER_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
  :L40
    goto/16 :L2
.end method

.method cols(I)I
  .registers 5
  .prologue
  .line 293
    const/4 v0, 0
  .line 294
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v1, v0
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/l51/L51Qs$Tile;
  .line 295
    iget v0, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
    if-ne v0, p1, :L3
  .line 296
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
  .line 298
    goto :L0
  :L2
  .line 299
    return v1
  :L3
    move v0, v1
    goto :L1
.end method

.method longClick(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 496
    const-string v0, "wifi"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 497
    const-string v0, "android.settings.WIFI_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
  :L0
  .line 515
    return-void
  :L1
  .line 498
    const-string v0, "bt"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 499
    const-string v0, "android.settings.BLUETOOTH_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L2
  .line 500
    const-string v0, "cell"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 501
    const-string v0, "android.settings.DATA_ROAMING_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L3
  .line 502
    const-string v0, "airplane"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 503
    const-string v0, "android.settings.AIRPLANE_MODE_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L4
  .line 504
    const-string v0, "location"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 505
    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L5
  .line 506
    const-string v0, "rotation"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 507
    const-string v0, "android.settings.DISPLAY_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L6
  .line 508
    const-string v0, "inversion"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  .line 509
    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L7
  .line 510
    const-string v0, "cast"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
  .line 511
    const-string v0, "android.settings.CAST_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
  :L8
  .line 512
    const-string v0, "hotspot"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 513
    const-string v0, "android.settings.TETHER_SETTINGS"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->settings(Ljava/lang/String;)V
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .prologue
    const/4 v3, 1
  .line 327
    invoke-super { p0 }, Landroid/view/ViewGroup;->onAttachedToWindow()V
  .line 328
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 329
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 330
    const-string v1, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 331
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 332
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 333
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 334
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 335
    const-string v1, "android.location.MODE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 336
    const-string v1, "android.location.PROVIDERS_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 337
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 338
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v3, v2 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 339
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v3, v2 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 340
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->refresh()V
  .line 341
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 345
    invoke-super { p0 }, Landroid/view/ViewGroup;->onDetachedFromWindow()V
  :L0
  .line 347
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 348
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L1
  .line 352
    return-void
  :L2
  .line 349
    move-exception v0
    goto :L1
.end method

.method protected onLayout(ZIIII)V
  .registers 13
  .prologue
  .line 304
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs;->getWidth()I
    move-result v2
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    const/4 v1, 0
    iget v3, p0, Lcom/techno/technoui/l51/L51Qs;->brightTop:I
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    invoke-virtual { v4 }, Landroid/widget/LinearLayout;->getMeasuredWidth()I
    move-result v4
    iget v5, p0, Lcom/techno/technoui/l51/L51Qs;->brightTop:I
    iget-object v6, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    invoke-virtual { v6 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v6
    add-int/2addr v5, v6
    invoke-virtual { v0, v1, v3, v4, v5 }, Landroid/widget/LinearLayout;->layout(IIII)V
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/l51/L51Qs$Tile;
  .line 307
    iget v1, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Qs;->cols(I)I
    move-result v4
  .line 308
    iget v1, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
    if-nez v1, :L2
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->largeW:I
  :L1
  .line 309
    mul-int v5, v1, v4
    sub-int v5, v2, v5
    add-int/lit8 v4, v4, 1
    div-int v4, v5, v4
  .line 310
    iget v5, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->col:I
    mul-int/2addr v1, v5
    iget v5, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->col:I
    add-int/lit8 v5, v5, 1
    mul-int/2addr v4, v5
    add-int/2addr v1, v4
  .line 311
    iget v4, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/l51/L51Qs;->rowTop(I)I
    move-result v4
  .line 312
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->getMeasuredWidth()I
    move-result v5
    add-int/2addr v5, v1
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->getMeasuredHeight()I
    move-result v6
    add-int/2addr v6, v4
    invoke-virtual { v0, v1, v4, v5, v6 }, Lcom/techno/technoui/l51/L51Qs$Tile;->layout(IIII)V
    goto :L0
  :L2
  .line 308
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->cellW:I
    goto :L1
  :L3
  .line 314
    return-void
.end method

.method protected onMeasure(II)V
  .registers 13
  .prologue
    const/high16 v9, 0x40000000
    const/4 v5, -1
    const/4 v2, 0
  .line 261
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v7
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    invoke-static { v7, v9 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->measure(II)V
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v8
    move v1, v2
    move v3, v2
    move v4, v5
    move v6, v5
  :L0
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/l51/L51Qs$Tile;
  .line 266
    if-eq v6, v5, :L1
    const/4 v3, 2
    if-eq v4, v3, :L1
    iget-boolean v3, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    if-eq v1, v3, :L3
  :L1
  .line 267
    add-int/lit8 v6, v6, 1
  .line 269
    iget-boolean v1, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    move v4, v2
  :L2
  .line 273
    iput v6, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
  .line 274
    iput v4, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->col:I
  .line 275
    add-int/lit8 v0, v6, 1
    move v3, v0
  .line 276
    goto :L0
  :L3
  .line 271
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L5
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L10
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/l51/L51Qs$Tile;
  .line 278
    iget v1, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
    if-nez v1, :L8
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->largeW:I
  :L6
    iget v2, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->row:I
    if-nez v2, :L9
    iget v2, p0, Lcom/techno/technoui/l51/L51Qs;->largeH:I
  :L7
  .line 279
    invoke-static { v1, v9 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
    invoke-static { v2, v9 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/l51/L51Qs$Tile;->measure(II)V
    goto :L5
  :L8
  .line 278
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->cellW:I
    goto :L6
  :L9
    iget v2, p0, Lcom/techno/technoui/l51/L51Qs;->cellH:I
    goto :L7
  :L10
  .line 281
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Qs;->rowTop(I)I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->padBottom:I
    add-int/2addr v0, v1
    invoke-virtual { p0, v7, v0 }, Lcom/techno/technoui/l51/L51Qs;->setMeasuredDimension(II)V
  .line 282
    return-void
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L59
  .catch Ljava/lang/Throwable; { :L1 .. :L3 } :L31
  .catch Ljava/lang/Throwable; { :L3 .. :L5 } :L38
  .catch Ljava/lang/Throwable; { :L8 .. :L12 } :L49
  .catch Ljava/lang/Throwable; { :L19 .. :L20 } :L58
  .catch Ljava/lang/Throwable; { :L26 .. :L30 } :L31
  .catch Ljava/lang/Throwable; { :L32 .. :L33 } :L31
  .catch Ljava/lang/Throwable; { :L35 .. :L37 } :L38
  .catch Ljava/lang/Throwable; { :L39 .. :L40 } :L38
  .catch Ljava/lang/Throwable; { :L44 .. :L48 } :L49
  .registers 10
  .prologue
    const/4 v8, 2
    const/4 v2, 0
    const/4 v1, 1
  .line 355
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Qs;->svc:Landroid/accessibilityservice/AccessibilityService;
  :L0
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->brightness:Landroid/widget/SeekBar;
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "screen_brightness"
    const/16 v6, 128
    invoke-static { v3, v4, v6 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/widget/SeekBar;->setProgress(I)V
  :L1
  .line 363
    invoke-virtual { v5 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "wifi"
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
  .line 364
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v3
  .line 365
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v4
  .line 366
    if-eqz v4, :L24
    if-eqz v3, :L24
    invoke-virtual { v3 }, Landroid/net/wifi/WifiInfo;->getNetworkId()I
    move-result v0
    const/4 v6, -1
    if-eq v0, v6, :L24
    move v0, v1
  :L2
  .line 367
    if-nez v4, :L25
  .line 368
    const-string v0, "wifi"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_wifi_disabled"
    const-string v4, "Wi\u2011Fi"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 384
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v0
  .line 385
    if-eqz v0, :L4
    invoke-virtual { v0 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    move-result v3
    if-nez v3, :L34
  :L4
  .line 386
    const-string v0, "bt"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_bluetooth_off"
    const-string v4, "Bluetooth"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L5
  .line 397
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "accessibility_display_inversion_enabled"
    invoke-static { v0, v3, v2 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L41
    move v0, v1
  :L6
  .line 398
    const-string v3, "inversion"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v3
    if-eqz v0, :L42
    const-string v0, "ic_invert_colors_enable"
  :L7
    const-string v4, "Invert colors"
    invoke-virtual { v3, v0, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L8
  .line 401
    const-string v0, "phone"
    invoke-virtual { v5, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 402
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v3
  .line 403
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    const-string v6, "airplane_mode_on"
    const/4 v7, 0
    invoke-static { v4, v6, v7 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v4
    if-eqz v4, :L43
    move v4, v1
  :L9
  .line 404
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
    if-eq v0, v1, :L10
    if-eqz v4, :L45
  :L10
  .line 405
    const-string v0, "cell"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v3
    const-string v6, "ic_qs_signal_no_signal"
    if-eqz v4, :L44
    const-string v0, "Airplane mode"
  :L11
    invoke-virtual { v3, v6, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L12
  .line 412
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "airplane_mode_on"
    invoke-static { v0, v3, v2 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L51
    move v0, v1
  :L13
  .line 413
    const-string v3, "airplane"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v3
    if-eqz v0, :L52
    const-string v0, "ic_signal_airplane_enable"
  :L14
    const-string v4, "Airplane mode"
    invoke-virtual { v3, v0, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 414
    invoke-virtual { v5 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "accelerometer_rotation"
    invoke-static { v0, v3, v1 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L53
    move v0, v1
  :L15
  .line 415
    const-string v3, "rotation"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v4
    if-eqz v0, :L54
    const-string v3, "ic_portrait_to_auto_rotate"
  :L16
    if-eqz v0, :L55
    const-string v0, "Auto-rotate"
  :L17
    invoke-virtual { v4, v3, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 416
    const-string v0, "flashlight"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v3
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Qs;->torch:Z
    if-eqz v0, :L56
    const-string v0, "ic_signal_flashlight_enable"
  :L18
    const-string v4, "Flashlight"
    invoke-virtual { v3, v0, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L19
  .line 419
    const-string v0, "location"
    invoke-virtual { v5, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/location/LocationManager;
  .line 420
    const-string v3, "gps"
    invoke-virtual { v0, v3 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L21
    const-string v3, "network"
    invoke-virtual { v0, v3 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
  :L20
    move-result v0
    if-eqz v0, :L22
  :L21
    move v2, v1
  :L22
  .line 424
    const-string v0, "location"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v1
    if-eqz v2, :L57
    const-string v0, "ic_signal_location_enable"
  :L23
    const-string v2, "Location"
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 425
    const-string v0, "cast"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v1, "ic_qs_cast_off"
    const-string v2, "Cast screen"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 426
    const-string v0, "hotspot"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v1, "ic_hotspot_disable"
    const-string v2, "Hotspot"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 427
    return-void
  :L24
    move v0, v2
  .line 366
    goto/16 :L2
  :L25
  .line 369
    if-eqz v0, :L32
  :L26
  .line 370
    invoke-virtual { v3 }, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;
    move-result-object v0
  .line 371
    if-eqz v0, :L27
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v4
    if-le v4, v1, :L27
    const-string v4, "\""
    invoke-virtual { v0, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L27
  .line 372
    const/4 v4, 1
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v6
    add-int/lit8 v6, v6, -1
    invoke-virtual { v0, v4, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  :L27
  .line 374
    const-string v4, "wifi"
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v4
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "ic_qs_wifi_full_"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v3 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v3
    const/4 v7, 5
    invoke-static { v3, v7 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
    move-result v3
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 375
    if-eqz v0, :L28
    const-string v6, "unknown"
    invoke-virtual { v0, v6 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    if-eqz v6, :L29
  :L28
    const-string v0, "Wi\u2011Fi"
  :L29
  .line 374
    invoke-virtual { v4, v3, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L30
    goto/16 :L3
  :L31
  .line 379
    move-exception v0
  .line 380
    const-string v0, "wifi"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_wifi_no_network"
    const-string v4, "Wi\u2011Fi"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
    goto/16 :L3
  :L32
  .line 377
    const-string v0, "wifi"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_wifi_no_network"
    const-string v4, "Not connected"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L33
    goto/16 :L3
  :L34
  .line 387
    const/4 v3, 1
  :L35
    invoke-virtual { v0, v3 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v3
    if-eq v3, v8, :L36
    const/4 v3, 2
  .line 388
    invoke-virtual { v0, v3 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v0
    if-ne v0, v8, :L39
  :L36
  .line 389
    const-string v0, "bt"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_bluetooth_connected"
    const-string v4, "Connected"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L37
    goto/16 :L5
  :L38
  .line 393
    move-exception v0
  .line 394
    const-string v0, "bt"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_bluetooth_off"
    const-string v4, "Bluetooth"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
    goto/16 :L5
  :L39
  .line 391
    const-string v0, "bt"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_bluetooth_on"
    const-string v4, "Not connected"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L40
    goto/16 :L5
  :L41
    move v0, v2
  .line 397
    goto/16 :L6
  :L42
  .line 398
    const-string v0, "ic_invert_colors_disable"
    goto/16 :L7
  :L43
    move v4, v2
  .line 403
    goto/16 :L9
  :L44
  .line 405
    const-string v0, "No SIM"
    goto/16 :L11
  :L45
  .line 407
    const-string v0, "cell"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v4
    const-string v6, "ic_qs_signal_full_4"
    if-eqz v3, :L46
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L50
  :L46
    const-string v0, "Cellular data"
  :L47
    invoke-virtual { v4, v6, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
  :L48
    goto/16 :L12
  :L49
  .line 409
    move-exception v0
  .line 410
    const-string v0, "cell"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs;->tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
    move-result-object v0
    const-string v3, "ic_qs_signal_disabled"
    const-string v4, "Cellular data"
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/l51/L51Qs$Tile;->set(Ljava/lang/String;Ljava/lang/String;)V
    goto/16 :L12
  :L50
    move-object v0, v3
  .line 407
    goto :L47
  :L51
    move v0, v2
  .line 412
    goto/16 :L13
  :L52
  .line 413
    const-string v0, "ic_signal_airplane_disable"
    goto/16 :L14
  :L53
    move v0, v2
  .line 414
    goto/16 :L15
  :L54
  .line 415
    const-string v3, "ic_portrait_from_auto_rotate"
    goto/16 :L16
  :L55
    const-string v0, "Portrait"
    goto/16 :L17
  :L56
  .line 416
    const-string v0, "ic_signal_flashlight_disable"
    goto/16 :L18
  :L57
  .line 424
    const-string v0, "ic_signal_location_disable"
    goto/16 :L23
  :L58
  .line 421
    move-exception v0
    goto/16 :L22
  :L59
  .line 358
    move-exception v0
    goto/16 :L1
.end method

.method rowTop(I)I
  .registers 5
  .prologue
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->brightnessView:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->brightTop:I
    add-int/2addr v0, v1
  .line 286
    if-gtz p1, :L1
  :L0
  .line 289
    return v0
  :L1
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->largeH:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs;->underlap:I
    sub-int/2addr v0, v1
    add-int/lit8 v1, p1, -1
    iget v2, p0, Lcom/techno/technoui/l51/L51Qs;->cellH:I
    mul-int/2addr v1, v2
    add-int/2addr v0, v1
    goto :L0
.end method

.method settings(Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 431
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0, p1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 432
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->closer:Lcom/techno/technoui/l51/L51Qs$Closer;
    invoke-interface { v0 }, Lcom/techno/technoui/l51/L51Qs$Closer;->close()V
  .line 437
    return-void
  :L2
  .line 433
    move-exception v0
    goto :L1
.end method

.method tile(Ljava/lang/String;)Lcom/techno/technoui/l51/L51Qs$Tile;
  .registers 5
  .prologue
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/l51/L51Qs$Tile;
  .line 318
    iget-object v2, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->id:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  :L1
  .line 322
    return-object v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
