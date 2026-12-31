.class public final Lcom/techno/technoui/themes/common/quicksettings/QsExtra;
.super Ljava/lang/Object;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;,
    Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;
  }
.end annotation

.field final static CAFFEINE_MS:I = 1800000

.field final static GLYPH:[Ljava/lang/String;

.field final static ICO:[Z

.field final static TIMEOUTS:[I

.field static recording:Z

.field static torch:Z

.field static torchId:Ljava/lang/String;

.field static torchInit:Z

.method static constructor <clinit>()V
  .registers 4
  .prologue
    const/16 v1, 15
    const/4 v3, 6
  .line 26
    new-array v0, v3, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->TIMEOUTS:[I
  .line 28
    new-array v0, v1, [Z
    fill-array-data v0, :L1
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->ICO:[Z
  .line 31
    new-array v0, v1, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "\u2600"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "\u266a"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "\u2298"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "\u25d4"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "\u25c9"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "NFC"
    aput-object v2, v0, v1
    const-string v1, "\u21c5"
    aput-object v1, v0, v3
    const/4 v1, 7
    const-string v2, "\u25a3"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "\u25a0"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "\u2299"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "\u25cf"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "\u2615"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "\u27f3"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "\u25d0"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "\u25d9"
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->GLYPH:[Ljava/lang/String;
    return-void
  .line 26
  .line 28
  :L0
  .array-data 4
    0x3a98
    0x7530
    0xea60
    0x1d4c0
    0x493e0
    0x927c0
  .end array-data
  :L1
  .array-data 1
    1t
    0t
    1t
    1t
    1t
    1t
    0t
    1t
    1t
    1t
    1t
    1t
    1t
    1t
    1t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static apply(Landroid/content/Context;ILandroid/widget/ImageView;Landroid/widget/TextView;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L50
  .catch Ljava/lang/Throwable; { :L10 .. :L11 } :L52
  .catch Ljava/lang/Throwable; { :L15 .. :L46 } :L49
  .registers 12
  .prologue
    const/4 v5, 2
    const/4 v4, 0
    const/4 v2, 0
    const/4 v1, 1
  .line 252
    if-nez p2, :L1
    if-nez p3, :L1
  :L0
  .line 341
    return-void
  :L1
  .line 255
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->label(I)Ljava/lang/String;
    move-result-object v7
  .line 257
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->GLYPH:[Ljava/lang/String;
    add-int/lit8 v3, p1, -11
    aget-object v6, v0, v3
  .line 261
    packed-switch p1, :L54
  :L2
    move-object v3, v4
    move-object v5, v4
  :L3
  .line 308
    if-eqz p3, :L4
  .line 309
    invoke-virtual { p3, v7 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L4
  .line 311
    if-eqz p2, :L0
  .line 313
    if-eqz v3, :L53
  :L5
  .line 315
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0, v3, v2, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 316
    if-eqz v0, :L7
  .line 317
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L6
    move-result-object v4
  :L7
    move-object v0, v4
  :L8
  .line 322
    if-nez v0, :L9
    sget-object v2, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->ICO:[Z
    add-int/lit8 v3, p1, -11
    aget-boolean v2, v2, v3
    if-eqz v2, :L9
  .line 323
    new-instance v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    invoke-direct { v0, p1, v2 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;-><init>(IF)V
  :L9
  .line 325
    if-nez v0, :L12
    if-eqz v5, :L12
  :L10
  .line 327
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v2
  .line 328
    const-string v3, "drawable"
    const-string v4, "android"
    invoke-virtual { v2, v5, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 329
    if-eqz v3, :L12
  .line 330
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L11
    move-result-object v0
  :L12
  .line 335
    if-nez v0, :L13
  .line 336
    new-instance v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    invoke-direct { v0, v6, v2 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;-><init>(Ljava/lang/String;F)V
  :L13
  .line 338
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 339
    if-eqz v1, :L51
    const/high16 v0, 0x3f800000
  :L14
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setAlpha(F)V
    goto :L0
  :L15
  .line 263
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->initTorch(Landroid/content/Context;)V
  .line 264
    sget-boolean v1, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torch:Z
    move-object v3, v4
    move-object v5, v4
  .line 265
    goto :L3
  :L16
  .line 267
    const-string v0, "audio"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
  .line 268
    if-ne v0, v5, :L21
    const-string v7, "Sound"
  :L17
  .line 269
    if-ne v0, v5, :L23
    const-string v6, "\u266a"
  :L18
  .line 270
    if-nez v0, :L25
    const-string v5, "ic_lock_silent_mode"
  :L19
  .line 271
    if-eqz v0, :L26
    move v0, v1
  :L20
    move-object v3, v4
    move v1, v0
  .line 272
    goto/16 :L3
  :L21
  .line 268
    if-ne v0, v1, :L22
    const-string v7, "Vibrate"
    goto :L17
  :L22
    const-string v7, "Silent"
    goto :L17
  :L23
  .line 269
    if-ne v0, v1, :L24
    const-string v6, "\u224b"
    goto :L18
  :L24
    const-string v6, "\u2298"
    goto :L18
  :L25
  .line 270
    const-string v5, "ic_lock_silent_mode_off"
    goto :L19
  :L26
    move v0, v2
  .line 271
    goto :L20
  :L27
  .line 275
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    invoke-virtual { v0 }, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I
    move-result v0
    if-le v0, v1, :L29
  :L28
    move-object v3, v4
    move-object v5, v4
  .line 276
    goto/16 :L3
  :L29
    move v1, v2
  .line 275
    goto :L28
  :L30
  .line 278
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "screen_off_timeout"
    const v3, 60000
    invoke-static { v0, v2, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->timeoutText(I)Ljava/lang/String;
    move-result-object v0
    move-object v3, v4
    move-object v5, v4
    move-object v7, v0
  .line 279
    goto/16 :L3
  :L31
    move-object v3, v4
    move-object v5, v4
    move v1, v2
  .line 282
    goto/16 :L3
  :L32
  .line 284
    invoke-static { p0 }, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;
    move-result-object v0
  .line 285
    if-eqz v0, :L34
    invoke-virtual { v0 }, Landroid/nfc/NfcAdapter;->isEnabled()Z
    move-result v0
    if-eqz v0, :L34
  :L33
    move-object v3, v4
    move-object v5, v4
  .line 286
    goto/16 :L3
  :L34
    move v1, v2
  .line 285
    goto :L33
  :L35
  .line 289
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "mobile_data"
    const/4 v5, 1
    invoke-static { v0, v3, v5 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L37
  :L36
  .line 290
    const-string v0, "jb_qs_signal_4g"
    move-object v3, v0
    move-object v5, v4
  .line 291
    goto/16 :L3
  :L37
    move v1, v2
  .line 289
    goto :L36
  :L38
  .line 293
    sget-boolean v1, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->recording:Z
  .line 294
    sget-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->recording:Z
    if-eqz v0, :L40
    const-string v0, "Stop recording"
  :L39
    move-object v3, v4
    move-object v5, v4
    move-object v7, v0
  .line 295
    goto/16 :L3
  :L40
  .line 294
    const-string v0, "Screen recording"
    goto :L39
  :L41
  .line 297
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "screen_off_timeout"
    const v5, 60000
    invoke-static { v0, v3, v5 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    const v3, 1800000
    if-lt v0, v3, :L43
  :L42
    move-object v3, v4
    move-object v5, v4
  .line 298
    goto/16 :L3
  :L43
    move v1, v2
  .line 297
    goto :L42
  :L44
  .line 300
    invoke-static { }, Landroid/content/ContentResolver;->getMasterSyncAutomatically()Z
    move-result v1
    move-object v3, v4
    move-object v5, v4
  .line 301
    goto/16 :L3
  :L45
  .line 303
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "accessibility_display_inversion_enabled"
    const/4 v5, 0
    invoke-static { v0, v3, v5 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L46
    move-result v0
    if-eqz v0, :L48
  :L47
    move-object v3, v4
    move-object v5, v4
    goto/16 :L3
  :L48
    move v1, v2
    goto :L47
  :L49
  .line 306
    move-exception v0
    move-object v3, v4
    move-object v5, v4
    goto/16 :L3
  :L50
  .line 319
    move-exception v0
    move-object v0, v4
    goto/16 :L8
  :L51
  .line 339
    const v0, 1055286886
    goto/16 :L14
  :L52
  .line 332
    move-exception v2
    goto/16 :L12
  :L53
    move-object v0, v4
    goto/16 :L8
  .line 261
  :L54
  .packed-switch 11
    :L15
    :L16
    :L27
    :L30
    :L31
    :L32
    :L35
    :L2
    :L2
    :L2
    :L38
    :L41
    :L44
    :L45
  .end packed-switch
.end method

.method public static click(Landroid/accessibilityservice/AccessibilityService;ILjava/lang/Runnable;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L6 } :L3
  .catch Ljava/lang/Throwable; { :L7 .. :L8 } :L9
  .catch Ljava/lang/Throwable; { :L10 .. :L20 } :L3
  .catch Ljava/lang/Throwable; { :L20 .. :L21 } :L21
  .catch Ljava/lang/Throwable; { :L22 .. :L23 } :L3
  .catch Ljava/lang/Throwable; { :L25 .. :L26 } :L21
  .catch Ljava/lang/Throwable; { :L27 .. :L41 } :L3
  .catch Ljava/lang/Throwable; { :L42 .. :L43 } :L43
  .catch Ljava/lang/Throwable; { :L44 .. :L46 } :L3
  .catch Ljava/lang/Throwable; { :L47 .. :L48 } :L43
  .catch Ljava/lang/Throwable; { :L49 .. :L53 } :L3
  .catch Ljava/lang/Throwable; { :L54 .. :L56 } :L57
  .catch Ljava/lang/Throwable; { :L58 .. :L64 } :L3
  .registers 9
  .prologue
    const v0, 1800000
    const/4 v3, 2
    const/4 v1, 1
    const/4 v2, 0
  .line 102
    packed-switch p1, :L65
  :L0
  .line 226
    return-void
  :L1
  .line 104
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->initTorch(Landroid/content/Context;)V
  .line 105
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torchId:Ljava/lang/String;
    if-eqz v0, :L0
  .line 106
    const-string v0, "camera"
    invoke-virtual { p0, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/hardware/camera2/CameraManager;
    sget-object v3, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torchId:Ljava/lang/String;
    sget-boolean v4, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torch:Z
    if-nez v4, :L4
  :L2
    invoke-virtual { v0, v3, v1 }, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    goto :L0
  :L3
  .line 224
    move-exception v0
    goto :L0
  :L4
    move v1, v2
  .line 106
    goto :L2
  :L5
  .line 110
    const-string v0, "audio"
    invoke-virtual { p0, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
  .line 111
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
  :L6
    move-result v4
  .line 112
    if-ne v4, v3, :L11
  :L7
  .line 115
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L8
    goto :L0
  :L9
  .line 116
    move-exception v1
  .line 117
    const/4 v1, 2
  :L10
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
    goto :L0
  :L11
  .line 113
    if-ne v4, v1, :L12
    move v1, v2
    goto :L7
  :L12
    move v1, v3
    goto :L7
  :L13
  .line 122
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 123
    invoke-virtual { v0 }, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I
    move-result v0
    if-le v0, v1, :L16
  :L14
  .line 124
    if-eqz v1, :L17
    const-string v0, "cmd notification set_dnd off"
  :L15
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
    goto :L0
  :L16
    move v1, v2
  .line 123
    goto :L14
  :L17
  .line 124
    const-string v0, "cmd notification set_dnd priority"
    goto :L15
  :L18
  .line 128
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "screen_off_timeout"
    const v3, 60000
    invoke-static { v0, v1, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
  .line 129
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->TIMEOUTS:[I
    const/4 v3, 0
    aget v0, v0, v3
  :L19
  .line 130
    sget-object v3, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->TIMEOUTS:[I
    array-length v3, v3
    if-ge v2, v3, :L20
  .line 131
    sget-object v3, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->TIMEOUTS:[I
    aget v3, v3, v2
    if-le v3, v1, :L24
  .line 132
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->TIMEOUTS:[I
    aget v0, v0, v2
  :L20
  .line 137
    invoke-static { p0 }, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :L25
  .line 138
    new-instance v1, Ljava/lang/SecurityException;
    invoke-direct { v1 }, Ljava/lang/SecurityException;-><init>()V
    throw v1
  :L21
  .line 141
    move-exception v1
  :L22
  .line 142
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "settings put system screen_off_timeout "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
  :L23
    goto/16 :L0
  :L24
  .line 130
    add-int/lit8 v2, v2, 1
    goto :L19
  :L25
  .line 140
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "screen_off_timeout"
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L26
    goto/16 :L0
  :L27
  .line 147
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0 }, Landroid/content/Intent;-><init>()V
  .line 148
    const-string v1, "com.android.settings"
    const-string v2, "com.android.settings.TetherSettings"
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
  .line 149
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->open(Landroid/content/Context;Landroid/content/Intent;)V
  .line 150
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
    goto/16 :L0
  :L28
  .line 154
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.NFC_SETTINGS"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->open(Landroid/content/Context;Landroid/content/Intent;)V
  .line 155
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
    goto/16 :L0
  :L29
  .line 158
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "mobile_data"
    const/4 v4, 1
    invoke-static { v0, v3, v4 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L32
  :L30
  .line 159
    if-eqz v1, :L33
    const-string v0, "svc data disable"
  :L31
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
    goto/16 :L0
  :L32
    move v1, v2
  .line 158
    goto :L30
  :L33
  .line 159
    const-string v0, "svc data enable"
    goto :L31
  :L34
  .line 165
    const/16 v0, 18
    if-ne p1, v0, :L36
    const/16 v0, 9
  :L35
  .line 166
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
  .line 167
    new-instance v1, Landroid/os/Handler;
    invoke-direct { v1 }, Landroid/os/Handler;-><init>()V
    new-instance v2, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$3;-><init>(Landroid/accessibilityservice/AccessibilityService;I)V
    const-wide/16 v4, 450
    invoke-virtual { v1, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto/16 :L0
  :L36
  .line 165
    const/16 v0, 19
    if-ne p1, v0, :L37
    const/16 v0, 8
    goto :L35
  :L37
    const/4 v0, 6
    goto :L35
  :L38
  .line 175
    sget-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->recording:Z
    if-eqz v0, :L39
  .line 176
    const-string v0, "pkill -2 screenrecord"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
    goto/16 :L0
  :L39
  .line 178
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
  .line 179
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$4;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$4;-><init>()V
    const-wide/16 v2, 700
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto/16 :L0
  :L40
  .line 188
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "screen_off_timeout"
    const v3, 60000
    invoke-static { v1, v2, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
  .line 189
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
  .line 191
    if-lt v1, v0, :L45
  .line 192
    const-string v0, "qs_caffeine_prev"
    const v1, 60000
    invoke-interface { v2, v0, v1 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
  :L41
    move-result v0
  :L42
  .line 198
    invoke-static { p0 }, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :L47
  .line 199
    new-instance v1, Ljava/lang/SecurityException;
    invoke-direct { v1 }, Ljava/lang/SecurityException;-><init>()V
    throw v1
  :L43
  .line 202
    move-exception v1
  :L44
  .line 203
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "settings put system screen_off_timeout "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
    goto/16 :L0
  :L45
  .line 194
    invoke-interface { v2 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "qs_caffeine_prev"
    invoke-interface { v2, v3, v1 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface { v1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  :L46
    goto :L42
  :L47
  .line 201
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "screen_off_timeout"
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L48
    goto/16 :L0
  :L49
  .line 208
    invoke-static { }, Landroid/content/ContentResolver;->getMasterSyncAutomatically()Z
    move-result v0
    if-nez v0, :L51
  :L50
    invoke-static { v1 }, Landroid/content/ContentResolver;->setMasterSyncAutomatically(Z)V
    goto/16 :L0
  :L51
    move v1, v2
    goto :L50
  :L52
  .line 211
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "accessibility_display_inversion_enabled"
    const/4 v4, 0
    invoke-static { v0, v3, v4 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L53
    move-result v0
    if-eqz v0, :L60
    move v0, v1
  :L54
  .line 213
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    const-string v5, "accessibility_display_inversion_enabled"
    if-eqz v0, :L61
    move v3, v2
  :L55
    invoke-static { v4, v5, v3 }, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L56
    goto/16 :L0
  :L57
  .line 214
    move-exception v3
  :L58
  .line 215
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "settings put secure accessibility_display_inversion_enabled "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    if-eqz v0, :L62
  :L59
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
    goto/16 :L0
  :L60
    move v0, v2
  .line 211
    goto :L54
  :L61
    move v3, v1
  .line 213
    goto :L55
  :L62
    move v2, v1
  .line 215
    goto :L59
  :L63
  .line 220
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->open(Landroid/content/Context;Landroid/content/Intent;)V
  .line 221
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
  :L64
    goto/16 :L0
  .line 102
  :L65
  .packed-switch 11
    :L1
    :L5
    :L13
    :L18
    :L27
    :L28
    :L29
    :L34
    :L34
    :L34
    :L38
    :L40
    :L49
    :L52
    :L63
  .end packed-switch
.end method

.method static initTorch(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L5 } :L6
  .registers 8
  .prologue
  .line 75
    sget-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torchInit:Z
    if-eqz v0, :L1
  :L0
  .line 98
    return-void
  :L1
  .line 78
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torchInit:Z
  :L2
  .line 80
    const-string v0, "camera"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/hardware/camera2/CameraManager;
  .line 81
    invoke-virtual { v0 }, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;
    move-result-object v3
    array-length v4, v3
    const/4 v1, 0
    move v2, v1
  :L3
    if-ge v2, v4, :L4
    aget-object v5, v3, v2
  .line 82
    invoke-virtual { v0, v5 }, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;
    move-result-object v1
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-virtual { v1, v6 }, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Boolean;
  .line 83
    if-eqz v1, :L7
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-eqz v1, :L7
  .line 84
    sput-object v5, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torchId:Ljava/lang/String;
  :L4
  .line 88
    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$2;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$2;-><init>()V
    new-instance v2, Landroid/os/Handler;
    invoke-direct { v2 }, Landroid/os/Handler;-><init>()V
    invoke-virtual { v0, v1, v2 }, Landroid/hardware/camera2/CameraManager;->registerTorchCallback(Landroid/hardware/camera2/CameraManager$TorchCallback;Landroid/os/Handler;)V
  :L5
    goto :L0
  :L6
  .line 96
    move-exception v0
    goto :L0
  :L7
  .line 81
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L3
.end method

.method public static label(I)Ljava/lang/String;
  .registers 2
  .prologue
  .line 34
    packed-switch p0, :L16
  .line 51
    const-string v0, ""
  :L0
    return-object v0
  :L1
  .line 35
    const-string v0, "Flashlight"
    goto :L0
  :L2
  .line 36
    const-string v0, "Sound"
    goto :L0
  :L3
  .line 37
    const-string v0, "Do Not Disturb"
    goto :L0
  :L4
  .line 38
    const-string v0, "Screen timeout"
    goto :L0
  :L5
  .line 39
    const-string v0, "Hotspot"
    goto :L0
  :L6
  .line 40
    const-string v0, "NFC"
    goto :L0
  :L7
  .line 41
    const-string v0, "Mobile data"
    goto :L0
  :L8
  .line 42
    const-string v0, "Screenshot"
    goto :L0
  :L9
  .line 43
    const-string v0, "Lock screen"
    goto :L0
  :L10
  .line 44
    const-string v0, "Power menu"
    goto :L0
  :L11
  .line 45
    const-string v0, "Screen recording"
    goto :L0
  :L12
  .line 46
    const-string v0, "Caffeine"
    goto :L0
  :L13
  .line 47
    const-string v0, "Sync"
    goto :L0
  :L14
  .line 48
    const-string v0, "Color inversion"
    goto :L0
  :L15
  .line 49
    const-string v0, "Camera"
    goto :L0
  .line 34
  :L16
  .packed-switch 11
    :L1
    :L2
    :L3
    :L4
    :L5
    :L6
    :L7
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
    :L14
    :L15
  .end packed-switch
.end method

.method static open(Landroid/content/Context;Landroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 68
    const/high16 v0, 0x10000000
  :L0
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 69
    invoke-virtual { p0, p1 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 72
    return-void
  :L2
  .line 70
    move-exception v0
    goto :L1
.end method

.method public static root(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 55
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$1;-><init>(Ljava/lang/String;)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 63
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
  .line 64
    return-void
.end method

.method static startRecording()V
  .registers 2
  .prologue
  .line 229
    sget-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->recording:Z
    if-eqz v0, :L1
  :L0
  .line 244
    return-void
  :L1
  .line 232
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->recording:Z
  .line 233
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$5;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$5;-><init>()V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 243
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method static timeoutText(I)Ljava/lang/String;
  .registers 4
  .prologue
    const v2, 60000
  .line 247
    if-ge p0, v2, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    div-int/lit16 v1, p0, 1000
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " seconds"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
  :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    div-int v1, p0, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    if-ne p0, v2, :L3
    const-string v0, " minute"
  :L2
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
    const-string v0, " minutes"
    goto :L2
.end method
