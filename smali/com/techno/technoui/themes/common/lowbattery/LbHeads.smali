.class public final Lcom/techno/technoui/themes/common/lowbattery/LbHeads;
.super Ljava/lang/Object;
.source "LbHeads.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;
  }
.end annotation

.field final static ACCENT:I = -765666

.field static dlg:Landroid/app/AlertDialog;

.field static dummy:Z

.method constructor <init>()V
  .registers 1
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static autoSound(Landroid/content/SharedPreferences;)Ljava/lang/String;
  .registers 3
  .prologue
  .line 47
    const-string v0, "theme"
    const-string v1, "android_40"
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 48
    const-string v1, "android_32"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 49
    const-string v0, "a32"
  :L0
  .line 60
    return-object v0
  :L1
  .line 51
    const-string v1, "android_44"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 52
    const-string v0, "a44"
    goto :L0
  :L2
  .line 54
    const-string v1, "android_51"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 55
    const-string v0, "a51"
    goto :L0
  :L3
  .line 57
    const-string v1, "android_10_22"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    const-string v1, "android_23"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  :L4
  .line 58
    const-string v0, "a22"
    goto :L0
  :L5
  .line 60
    const-string v0, "a40"
    goto :L0
.end method

.method static build(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 15
  .prologue
    const/4 v13, 1
    const/4 v12, -2
    const/4 v9, 0
    const/4 v11, -1
    const/high16 v10, 0x41000000
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 233
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
  .line 235
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 236
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;
    const/4 v5, 2
    new-array v5, v5, [I
    fill-array-data v5, :L6
    invoke-direct { v3, v4, v5 }, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
  .line 237
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 238
    new-instance v3, Landroid/widget/FrameLayout;
    invoke-direct { v3, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 239
    mul-float v4, v10, v1
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
  .line 240
    invoke-virtual { v3, v4, v9, v4, v9 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 242
    mul-float v4, v10, v1
  :L0
    invoke-virtual { v3, v4 }, Landroid/widget/FrameLayout;->setElevation(F)V
  :L1
  .line 246
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 249
    new-instance v4, Landroid/widget/FrameLayout;
    invoke-direct { v4, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 250
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v5 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 251
    const v6, -328966
    invoke-virtual { v5, v6 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 252
    const/high16 v6, 0x40000000
    mul-float/2addr v6, v1
    invoke-virtual { v5, v6 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 253
    invoke-virtual { v4, v5 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 254
    const/high16 v5, 0x42820000
    mul-float/2addr v5, v1
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/widget/FrameLayout;->setMinimumHeight(I)V
  .line 255
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v5, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v4, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 258
    new-instance v3, Landroid/view/View;
    invoke-direct { v3, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 259
    new-instance v5, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;
    const v6, -765666
    invoke-direct { v5, v6 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;-><init>(I)V
    invoke-virtual { v3, v5 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 260
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v6, 0x42200000
    mul-float/2addr v6, v1
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    const/high16 v7, 0x42200000
    mul-float/2addr v7, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    invoke-direct { v5, v6, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 261
    const/high16 v6, 0x41400000
    mul-float/2addr v6, v1
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    const/high16 v7, 0x41400000
    mul-float/2addr v7, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    invoke-virtual { v5, v6, v7, v9, v9 }, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
  .line 262
    invoke-virtual { v4, v3, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 263
    mul-float v5, v10, v1
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    mul-float v6, v10, v1
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    mul-float v7, v10, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    mul-float v8, v10, v1
    invoke-static { v8 }, Ljava/lang/Math;->round(F)I
    move-result v8
    invoke-virtual { v3, v5, v6, v7, v8 }, Landroid/view/View;->setPadding(IIII)V
  .line 265
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct { v3, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 266
    invoke-virtual { v3, v13 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 267
    const/high16 v5, 0x42800000
    mul-float/2addr v5, v1
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    invoke-virtual { v3, v5 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
  .line 268
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v5, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 269
    const/high16 v6, 0x42800000
    mul-float/2addr v6, v1
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 270
    invoke-virtual { v4, v3, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 272
    new-instance v5, Landroid/widget/TextView;
    invoke-direct { v5, v0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 273
    invoke-virtual { v5, v13 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 274
    const-string v6, "Battery is low"
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 275
    const/4 v6, 2
    const/high16 v7, 0x41800000
    invoke-virtual { v5, v6, v7 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 276
    const/high16 v6, 0xde000000
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 277
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v6, v11, v12 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 278
    const/high16 v7, 0x41400000
    mul-float/2addr v7, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 279
    mul-float v7, v10, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 280
    invoke-virtual { v3, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 282
    new-instance v5, Landroid/widget/TextView;
    invoke-direct { v5, v0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 283
    invoke-virtual { v5, v13 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 284
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->levelText()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 285
    const/4 v6, 2
    const/high16 v7, 0x41600000
    invoke-virtual { v5, v6, v7 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 286
    const/high16 v6, 0x8a000000
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 287
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v6, v11, v12 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 288
    mul-float v7, v10, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 289
    invoke-virtual { v3, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 290
    iput-object v5, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;
  .line 293
    new-instance v5, Landroid/view/View;
    invoke-direct { v5, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 294
    const/high16 v6, 0x1f000000
    invoke-virtual { v5, v6 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 295
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v7
    invoke-static { v13, v7 }, Ljava/lang/Math;->max(II)I
    move-result v7
    invoke-direct { v6, v11, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 296
    const/high16 v7, 0x41200000
    mul-float/2addr v7, v1
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 297
    invoke-virtual { v3, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 300
    new-instance v5, Landroid/widget/TextView;
    invoke-direct { v5, v0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 301
    const-string v0, "Turn on battery saver"
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 302
    invoke-virtual { v5, v13 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 303
    const/4 v0, 2
    const/high16 v6, 0x41500000
    invoke-virtual { v5, v0, v6 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 304
    const-string v0, "sans-serif-medium"
    invoke-static { v0, v9 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 305
    const/high16 v0, 0x8a000000
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 306
    const v0, 8388627
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 307
    mul-float v0, v10, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-virtual { v5, v0, v9, v9, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  :L2
  .line 309
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;
    const/high16 v6, 0x1f000000
    invoke-static { v6 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v6
    const/4 v7, 0
    new-instance v8, Landroid/graphics/drawable/ColorDrawable;
    const/4 v9, -1
    invoke-direct { v8, v9 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-direct { v0, v6, v7, v8 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 313
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v6, 0x42400000
    mul-float/2addr v6, v1
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    invoke-direct { v0, v11, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 314
    mul-float v6, v10, v1
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    neg-int v6, v6
    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 315
    mul-float/2addr v1, v10
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 316
    invoke-virtual { v3, v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 318
    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$3;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 331
    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$4;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
  .line 337
    invoke-virtual { v4, v0 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 339
    new-instance v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$5;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;Landroid/widget/FrameLayout;)V
    const-wide/16 v4, 6000
    invoke-virtual { v2, v0, v4, v5 }, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 347
    iput-object v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;
  .line 348
    return-void
  :L4
  .line 243
    move-exception v4
    goto/16 :L1
  :L5
  .line 310
    move-exception v0
    goto :L3
  .line 236
  :L6
  .array-data 4
    0x55000000
    0x0
  .end array-data
.end method

.method static closeDialog()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  .prologue
  .line 89
    sget-object v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dlg:Landroid/app/AlertDialog;
  .line 90
    const/4 v1, 0
    sput-object v1, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dlg:Landroid/app/AlertDialog;
  .line 91
    const/4 v1, 0
    sput-boolean v1, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dummy:Z
  .line 92
    if-eqz v0, :L1
  :L0
  .line 94
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  :L1
  .line 99
    return-void
  :L2
  .line 95
    move-exception v0
    goto :L1
.end method

.method static custom(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)Z
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v0, 0
  .line 103
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->style(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v1
  .line 104
    const-string v2, "android_51"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 105
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->build(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
  .line 106
    const/4 v0, 1
  :L0
  .line 117
    return v0
  :L1
  .line 108
    const-string v2, "android_3x"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    const-string v2, "android_4x"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  :L2
  .line 110
    const-string v2, "android_3x"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-static { p0, v1 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->holo(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;Z)Z
  :L3
    move-result v0
    goto :L0
  :L4
  .line 111
    move-exception v1
  .line 112
    sput-boolean v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dummy:Z
  .line 113
    const/4 v1, 0
    sput-object v1, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dlg:Landroid/app/AlertDialog;
    goto :L0
.end method

.method static fix(Landroid/view/WindowManager$LayoutParams;Landroid/content/Context;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 69
    sget-boolean v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dummy:Z
    if-eqz v0, :L1
  .line 70
    iput v1, p0, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 71
    iput v1, p0, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 72
    const/16 v0, 51
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 73
    const/16 v0, 56
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I
  .line 74
    const/4 v0, 0
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
  :L0
  .line 85
    return-void
  :L1
  .line 77
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->is51(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 80
    const/4 v0, -1
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 81
    const/4 v0, -2
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 82
    const/16 v0, 48
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 83
    const v0, 16777512
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I
  .line 84
    const v0, 16973828
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
    goto :L0
.end method

.method static holo(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;Z)Z
  .catch Ljava/lang/Throwable; { :L6 .. :L7 } :L11
  .registers 13
  .prologue
    const/high16 v10, 0x41900000
    const/4 v9, -1
    const/4 v8, -2
    const/4 v7, 1
    const/4 v1, 0
  .line 122
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 123
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v3, v0, Landroid/util/DisplayMetrics;->density:F
  .line 124
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v4, "lb_battery_low_battery"
    const-string v5, "drawable"
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0, v4, v5, v6 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
  .line 125
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct { v5, v2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 126
    invoke-virtual { v5, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 127
    const/16 v0, 17
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 128
    if-eqz p1, :L8
    move v0, v1
  :L0
  .line 129
    invoke-virtual { v5, v0, v0, v0, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 130
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 131
    const/4 v6, 2
    invoke-virtual { v0, v6, v10 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 132
    if-eqz p1, :L1
  .line 133
    invoke-virtual { v0, v7, v10 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 134
    const/high16 v6, 0x41980000
    mul-float/2addr v6, v3
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    invoke-virtual { v0, v6, v1, v1, v1 }, Landroid/widget/TextView;->setPadding(IIII)V
  :L1
  .line 136
    invoke-virtual { v0, v9 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 137
    const/4 v6, 3
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setGravity(I)V
  .line 138
    const-string v6, "The battery is getting low."
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 139
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v6, v9, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v0, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 140
    new-instance v6, Landroid/widget/TextView;
    invoke-direct { v6, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 141
    const/4 v0, 2
    invoke-virtual { v6, v0, v10 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 142
    if-eqz p1, :L9
  .line 143
    invoke-virtual { v6, v7, v10 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 144
    const/high16 v0, 0x41980000
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    const/16 v3, 10
    invoke-virtual { v6, v0, v1, v1, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  :L2
  .line 148
    invoke-virtual { v6, v9 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 149
    const/4 v0, 3
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 150
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->levelText()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 151
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v9, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 152
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, v2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 153
    if-eqz v4, :L3
  .line 154
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L3
  .line 156
    if-eqz p1, :L4
  .line 157
    const/16 v3, 10
    const/16 v4, 15
    invoke-virtual { v0, v1, v3, v1, v4 }, Landroid/widget/ImageView;->setPadding(IIII)V
  :L4
  .line 159
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 161
    new-instance v1, Landroid/app/AlertDialog$Builder;
    const/4 v0, 2
    invoke-direct { v1, v2, v0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V
  .line 162
    invoke-virtual { v1, v7 }, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;
  .line 163
    if-eqz p1, :L10
    const-string v0, "Please connect charger"
  :L5
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
  .line 164
    invoke-virtual { v1, v5 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
  .line 165
    const v0, 16843605
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;
  .line 166
    const v0, 17039370
    const/4 v3, 0
    invoke-virtual { v1, v0, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 167
    const-string v0, "Battery use"
    new-instance v3, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$1;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$1;-><init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
    invoke-virtual { v1, v0, v3 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 173
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
  .line 174
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    const/16 v3, 2032
    invoke-virtual { v1, v3 }, Landroid/view/Window;->setType(I)V
  .line 175
    sput-boolean v7, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dummy:Z
  .line 176
    iput-object v6, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->lvl:Landroid/widget/TextView;
  .line 177
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, v2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->root:Landroid/widget/FrameLayout;
  .line 178
    new-instance v1, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;
    invoke-direct { v1, v0, p0 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$2;-><init>(Landroid/app/AlertDialog;Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
  .line 187
    sput-object v0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->dlg:Landroid/app/AlertDialog;
  .line 188
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 189
    if-eqz p1, :L7
  .line 191
    const/4 v1, -1
  :L6
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v1
  .line 192
    const/4 v2, -2
    invoke-virtual { v0, v2 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v2
  .line 193
    invoke-virtual { v1 }, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 194
    invoke-virtual { v2 }, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;
    move-result-object v3
    if-ne v0, v3, :L7
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v3
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v4
    if-le v3, v4, :L7
  .line 195
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v2
  .line 196
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 197
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
  :L7
  .line 203
    return v7
  :L8
  .line 128
    const/high16 v0, 0x41800000
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    goto/16 :L0
  :L9
  .line 146
    const/high16 v0, 0x41800000
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-virtual { v6, v1, v1, v1, v0 }, Landroid/widget/TextView;->setPadding(IIII)V
    goto/16 :L2
  :L10
  .line 163
    const-string v0, "Connect charger"
    goto/16 :L5
  :L11
  .line 199
    move-exception v0
    goto :L7
.end method

.method static is51(Landroid/content/Context;)Z
  .registers 3
  .prologue
  .line 64
    const-string v0, "android_51"
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->style(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method static style(Landroid/content/SharedPreferences;)Ljava/lang/String;
  .registers 3
  .prologue
  .line 36
    const-string v0, "theme"
    const-string v1, "android_40"
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 37
    const-string v1, "android_10_22"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android_23"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android_51"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 43
    return-object v0
  :L1
  .line 40
    const-string v1, "android_32"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 41
    const-string v0, "android_3x"
    goto :L0
  :L2
  .line 43
    const-string v0, "android_4x"
    goto :L0
.end method
