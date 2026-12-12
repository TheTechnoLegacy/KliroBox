.class public final Lcom/techno/technoui/qs/QsExtra;
.super Ljava/lang/Object;
.source "QsExtra.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/qs/QsExtra$Ico;,
        Lcom/techno/technoui/qs/QsExtra$Glyph;
    }
.end annotation


# static fields
.field static final GLYPH:[Ljava/lang/String;

.field static final ICO:[Z

.field static final TIMEOUTS:[I

.field static torch:Z

.field static torchId:Ljava/lang/String;

.field static torchInit:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/16 v1, 0xa

    const/4 v3, 0x6

    .line 26
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/techno/technoui/qs/QsExtra;->TIMEOUTS:[I

    .line 28
    new-array v0, v1, [Z

    fill-array-data v0, :array_1

    sput-object v0, Lcom/techno/technoui/qs/QsExtra;->ICO:[Z

    .line 29
    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u2600"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u266a"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u2298"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u25d4"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\u25c9"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "NFC"

    aput-object v2, v0, v1

    const-string v1, "\u21c5"

    aput-object v1, v0, v3

    const/4 v1, 0x7

    const-string v2, "\u25a3"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u25a0"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u2299"

    aput-object v2, v0, v1

    sput-object v0, Lcom/techno/technoui/qs/QsExtra;->GLYPH:[Ljava/lang/String;

    return-void

    nop

    .line 26
    .line 28
    :array_0
    .array-data 4
        0x3a98
        0x7530
        0xea60
        0x1d4c0
        0x493e0
        0x927c0
    .end array-data

    :array_1
    .array-data 1
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;ILandroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 8

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 178
    if-nez p2, :cond_1

    if-nez p3, :cond_1

    .line 254
    :cond_0
    :goto_0
    return-void

    .line 181
    :cond_1
    invoke-static {p1}, Lcom/techno/technoui/qs/QsExtra;->label(I)Ljava/lang/String;

    move-result-object v7

    .line 183
    sget-object v0, Lcom/techno/technoui/qs/QsExtra;->GLYPH:[Ljava/lang/String;

    add-int/lit8 v3, p1, -0xb

    aget-object v6, v0, v3

    .line 187
    packed-switch p1, :pswitch_data_0

    move-object v3, v4

    move-object v5, v4

    const/16 v0, 0x13

    if-ne p1, v0, :cond_2

    const-string v0, "lock_screen_off"

    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 221
    :cond_2
    :goto_1
    if-eqz p3, :cond_3

    .line 222
    invoke-virtual {p3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :cond_3
    if-eqz p2, :cond_0

    .line 226
    if-eqz v3, :cond_16

    .line 228
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v3, v2, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 229
    if-eqz v0, :cond_4

    .line 230
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v4

    :cond_4
    move-object v0, v4

    .line 235
    :goto_2
    if-nez v0, :cond_5

    sget-object v2, Lcom/techno/technoui/qs/QsExtra;->ICO:[Z

    add-int/lit8 v3, p1, -0xb

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_5

    .line 236
    new-instance v0, Lcom/techno/technoui/qs/QsExtra$Ico;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v0, p1, v2}, Lcom/techno/technoui/qs/QsExtra$Ico;-><init>(IF)V

    .line 238
    :cond_5
    if-nez v0, :cond_6

    if-eqz v5, :cond_6

    .line 240
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    .line 241
    const-string v3, "drawable"

    const-string v4, "android"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 242
    if-eqz v3, :cond_6

    .line 243
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v0

    .line 248
    :cond_6
    :goto_3
    if-nez v0, :cond_7

    .line 249
    new-instance v0, Lcom/techno/technoui/qs/QsExtra$Glyph;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v0, v6, v2}, Lcom/techno/technoui/qs/QsExtra$Glyph;-><init>(Ljava/lang/String;F)V

    .line 251
    :cond_7
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 252
    if-eqz v1, :cond_15

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_4
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    goto/16 :goto_0

    .line 189
    :pswitch_0
    :try_start_2
    invoke-static {p0}, Lcom/techno/technoui/qs/QsExtra;->initTorch(Landroid/content/Context;)V

    .line 190
    sget-boolean v1, Lcom/techno/technoui/qs/QsExtra;->torch:Z

    if-eqz v1, :cond_8

    const-string v0, "torch_off"

    goto :goto_5

    :cond_8
    const-string v0, "torch_on"

    :goto_5
    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    .line 191
    goto :goto_1

    .line 193
    :pswitch_1
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    .line 194
    if-ne v0, v5, :cond_9

    const-string v7, "Sound"

    .line 195
    :goto_6
    if-ne v0, v5, :cond_b

    const-string v6, "\u266a"

    .line 196
    :goto_7
    if-nez v0, :cond_d

    const-string v5, "ic_lock_silent_mode"

    .line 197
    :goto_8
    if-eqz v0, :cond_e

    move v0, v1

    :goto_9
    move-object v3, v4

    move v1, v0

    .line 198
    goto/16 :goto_1

    .line 194
    :cond_9
    if-ne v0, v1, :cond_a

    const-string v7, "Vibrate"

    goto :goto_6

    :cond_a
    const-string v7, "Silent"

    goto :goto_6

    .line 195
    :cond_b
    if-ne v0, v1, :cond_c

    const-string v6, "\u224b"

    goto :goto_7

    :cond_c
    const-string v6, "\u2298"

    goto :goto_7

    .line 196
    :cond_d
    const-string v5, "ic_lock_silent_mode_off"

    goto :goto_8

    :cond_e
    move v0, v2

    .line 197
    goto :goto_9

    .line 201
    :pswitch_2
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result v0

    if-le v0, v1, :cond_10

    :goto_a
    if-eqz v1, :cond_f

    const-string v0, "quiet_hours_off"

    goto :goto_b

    :cond_f
    const-string v0, "quiet_hours_on"

    :goto_b
    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    .line 202
    goto/16 :goto_1

    :cond_10
    move v1, v2

    .line 201
    goto :goto_a

    .line 204
    :pswitch_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "screen_off_timeout"

    const v3, 0xea60

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/techno/technoui/qs/QsExtra;->timeoutText(I)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    const-string v0, "screen_timeout_off"

    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    .line 205
    goto/16 :goto_1

    :pswitch_4
    const-string v0, "wifi_ap_off"

    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    move v1, v2

    .line 208
    goto/16 :goto_1

    .line 210
    :pswitch_5
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    .line 211
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    :goto_c
    if-eqz v1, :cond_11

    const-string v0, "nfc_off"

    goto :goto_d

    :cond_11
    const-string v0, "nfc_on"

    :goto_d
    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    .line 212
    goto/16 :goto_1

    :cond_12
    move v1, v2

    .line 211
    goto :goto_c

    .line 215
    :pswitch_6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "mobile_data"

    const/4 v5, 0x1

    invoke-static {v0, v3, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_14

    .line 216
    :goto_e
    if-eqz v1, :cond_13

    const-string v0, "signal_full_4"

    goto :goto_f

    :cond_13
    const-string v0, "signal_data_off"

    :goto_f
    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v4
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_1

    :cond_14
    move v1, v2

    .line 215
    goto :goto_e

    .line 219
    :catch_0
    move-exception v0

    move-object v3, v4

    move-object v5, v4

    goto/16 :goto_1

    .line 232
    :catch_1
    move-exception v0

    move-object v0, v4

    goto/16 :goto_2

    .line 252
    :cond_15
    const v0, 0x3ee66666    # 0.45f

    goto/16 :goto_4

    .line 245
    :catch_2
    move-exception v2

    goto/16 :goto_3

    :cond_16
    move-object v0, v4

    goto/16 :goto_2

    .line 187
    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method public static click(Landroid/accessibilityservice/AccessibilityService;ILjava/lang/Runnable;)V
    .locals 6

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 95
    packed-switch p1, :pswitch_data_0

    .line 170
    :cond_0
    :goto_0
    return-void

    .line 97
    :pswitch_0
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/qs/QsExtra;->initTorch(Landroid/content/Context;)V

    .line 98
    sget-object v0, Lcom/techno/technoui/qs/QsExtra;->torchId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 99
    const-string v0, "camera"

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    sget-object v3, Lcom/techno/technoui/qs/QsExtra;->torchId:Ljava/lang/String;

    sget-boolean v4, Lcom/techno/technoui/qs/QsExtra;->torch:Z

    if-nez v4, :cond_1

    :goto_1
    invoke-virtual {v0, v3, v1}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    goto :goto_0

    .line 168
    :catch_0
    move-exception v0

    goto :goto_0

    :cond_1
    move v1, v2

    .line 99
    goto :goto_1

    .line 103
    :pswitch_1
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 104
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    .line 105
    if-ne v4, v3, :cond_2

    .line 108
    :goto_2
    :try_start_1
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setRingerMode(I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 109
    :catch_1
    move-exception v1

    .line 110
    const/4 v1, 0x2

    :try_start_2
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setRingerMode(I)V

    goto :goto_0

    .line 106
    :cond_2
    if-ne v4, v1, :cond_3

    move v1, v2

    goto :goto_2

    :cond_3
    move v1, v3

    goto :goto_2

    .line 115
    :pswitch_2
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 116
    invoke-virtual {v0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result v0

    if-le v0, v1, :cond_4

    .line 117
    :goto_3
    if-eqz v1, :cond_5

    const-string v0, "cmd notification set_dnd off"

    :goto_4
    invoke-static {v0}, Lcom/techno/technoui/qs/QsExtra;->root(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move v1, v2

    .line 116
    goto :goto_3

    .line 117
    :cond_5
    const-string v0, "cmd notification set_dnd priority"

    goto :goto_4

    .line 121
    :pswitch_3
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_off_timeout"

    const v3, 0xea60

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 122
    sget-object v0, Lcom/techno/technoui/qs/QsExtra;->TIMEOUTS:[I

    const/4 v3, 0x0

    aget v0, v0, v3

    .line 123
    :goto_5
    sget-object v3, Lcom/techno/technoui/qs/QsExtra;->TIMEOUTS:[I

    array-length v3, v3

    if-ge v2, v3, :cond_6

    .line 124
    sget-object v3, Lcom/techno/technoui/qs/QsExtra;->TIMEOUTS:[I

    aget v3, v3, v2

    if-le v3, v1, :cond_7

    .line 125
    sget-object v0, Lcom/techno/technoui/qs/QsExtra;->TIMEOUTS:[I

    aget v0, v0, v2
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 130
    :cond_6
    :try_start_3
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 131
    new-instance v1, Ljava/lang/SecurityException;

    invoke-direct {v1}, Ljava/lang/SecurityException;-><init>()V

    throw v1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    .line 134
    :catch_2
    move-exception v1

    .line 135
    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "settings put system screen_off_timeout "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/qs/QsExtra;->root(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_0

    .line 123
    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 133
    :cond_8
    :try_start_5
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "screen_off_timeout"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2

    goto/16 :goto_0

    .line 140
    :pswitch_4
    :try_start_6
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 141
    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.TetherSettings"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 142
    invoke-static {p0, v0}, Lcom/techno/technoui/qs/QsExtra;->open(Landroid/content/Context;Landroid/content/Intent;)V

    .line 143
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_0

    .line 147
    :pswitch_5
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v3

    :cond_9
    if-eqz v3, :cond_a

    const-string v1, "svc nfc enable"

    goto :goto_6

    :cond_a
    const-string v1, "svc nfc disable"

    :goto_6
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.settings.NFC_SETTINGS"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v1, v0, p2}, Lcom/techno/technoui/qs/QsRoot;->act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 151
    :pswitch_6
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "mobile_data"

    const/4 v4, 0x1

    invoke-static {v0, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_b

    .line 152
    :goto_7
    if-eqz v1, :cond_c

    const-string v0, "svc data disable"

    :goto_8
    invoke-static {v0}, Lcom/techno/technoui/qs/QsExtra;->root(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_b
    move v1, v2

    .line 151
    goto :goto_7

    .line 152
    :cond_c
    const-string v0, "svc data enable"

    goto :goto_8

    .line 158
    :pswitch_7
    const/16 v0, 0x12

    if-ne p1, v0, :cond_d

    const/16 v0, 0x9

    .line 159
    :goto_9
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 160
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/techno/technoui/qs/QsExtra$3;

    invoke-direct {v2, p0, v0}, Lcom/techno/technoui/qs/QsExtra$3;-><init>(Landroid/accessibilityservice/AccessibilityService;I)V

    const-wide/16 v4, 0x1c2

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    goto/16 :goto_0

    .line 158
    :cond_d
    const/16 v0, 0x13

    if-ne p1, v0, :cond_e

    const/16 v0, 0x8

    goto :goto_9

    :cond_e
    const/4 v0, 0x6

    goto :goto_9

    nop

    .line 95
    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method static initTorch(Landroid/content/Context;)V
    .locals 7

    .prologue
    .line 68
    sget-boolean v0, Lcom/techno/technoui/qs/QsExtra;->torchInit:Z

    if-eqz v0, :cond_0

    .line 91
    :goto_0
    return-void

    .line 71
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/techno/technoui/qs/QsExtra;->torchInit:Z

    .line 73
    :try_start_0
    const-string v0, "camera"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 74
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    if-ge v2, v4, :cond_1

    aget-object v5, v3, v2

    .line 75
    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v1

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 76
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 77
    sput-object v5, Lcom/techno/technoui/qs/QsExtra;->torchId:Ljava/lang/String;

    .line 81
    :cond_1
    new-instance v1, Lcom/techno/technoui/qs/QsExtra$2;

    invoke-direct {v1}, Lcom/techno/technoui/qs/QsExtra$2;-><init>()V

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraManager;->registerTorchCallback(Landroid/hardware/camera2/CameraManager$TorchCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 89
    :catch_0
    move-exception v0

    goto :goto_0

    .line 74
    :cond_2
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1
.end method

.method public static label(I)Ljava/lang/String;
    .locals 1

    .prologue
    .line 32
    packed-switch p0, :pswitch_data_0

    .line 44
    const-string v0, ""

    :goto_0
    return-object v0

    .line 33
    :pswitch_0
    const-string v0, "Flashlight"

    goto :goto_0

    .line 34
    :pswitch_1
    const-string v0, "Sound"

    goto :goto_0

    .line 35
    :pswitch_2
    const-string v0, "Do Not Disturb"

    goto :goto_0

    .line 36
    :pswitch_3
    const-string v0, "Screen timeout"

    goto :goto_0

    .line 37
    :pswitch_4
    const-string v0, "Hotspot"

    goto :goto_0

    .line 38
    :pswitch_5
    const-string v0, "NFC"

    goto :goto_0

    .line 39
    :pswitch_6
    const-string v0, "Mobile data"

    goto :goto_0

    .line 40
    :pswitch_7
    const-string v0, "Screenshot"

    goto :goto_0

    .line 41
    :pswitch_8
    const-string v0, "Lock screen"

    goto :goto_0

    .line 42
    :pswitch_9
    const-string v0, "Power menu"

    goto :goto_0

    .line 32
    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method

.method static n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_0

    const-string v0, "kk_qs_"

    goto :goto_0

    :cond_0
    const-string v0, "jb_qs_"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static open(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 61
    const/high16 v0, 0x10000000

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 62
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :goto_0
    return-void

    .line 63
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static root(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 48
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/techno/technoui/qs/QsExtra$1;

    invoke-direct {v1, p0}, Lcom/techno/technoui/qs/QsExtra$1;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 56
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 57
    return-void
.end method

.method static timeoutText(I)Ljava/lang/String;
    .locals 3

    .prologue
    const v2, 0xea60

    .line 173
    if-ge p0, v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v1, p0, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " seconds"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int v1, p0, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne p0, v2, :cond_1

    const-string v0, " minute"

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, " minutes"

    goto :goto_1
.end method
