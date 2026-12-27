.class public final Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;
.super Ljava/lang/Object;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;,
    Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;
  }
.end annotation

.field final static CLICK:Landroid/view/View$OnClickListener;

.field final static H:Landroid/os/Handler;

.field final static NUM_BUTTONS:I = 8

.field final static closeRcv:Landroid/content/BroadcastReceiver;

.field static dialog:Landroid/app/Dialog;

.field final static icons:[Landroid/widget/TextView;

.field static limit:I

.field static noApps:Landroid/widget/TextView;

.field static old:Z

.field static rcvOn:Z

.field static root:Landroid/view/View;

.field static svc:Landroid/accessibilityservice/AccessibilityService;

.field static token:I

.method static constructor <clinit>()V
  .registers 2
  .prologue
    const/16 v1, 8
  .line 46
    sput v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->limit:I
  .line 50
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->H:Landroid/os/Handler;
  .line 55
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->closeRcv:Landroid/content/BroadcastReceiver;
  .line 332
    new-array v0, v1, [Landroid/widget/TextView;
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->icons:[Landroid/widget/TextView;
  .line 384
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$5;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$5;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->CLICK:Landroid/view/View$OnClickListener;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static build(Landroid/content/Context;Landroid/widget/LinearLayout;)V
  .registers 13
  .prologue
    const/high16 v10, 0x40400000
    const/4 v9, -2
    const/4 v8, 2
    const/4 v7, 1
    const/4 v1, 0
  .line 336
    invoke-virtual { p1, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 337
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 338
    const/16 v2, 17
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 339
    const/high16 v2, 0x41600000
    invoke-virtual { v0, v8, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 340
    const v2, -2130706433
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 341
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    invoke-virtual { v0, v2, v7 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 342
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 343
    const-string v2, "Recent"
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 344
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x42200000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-direct { v2, v9, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 346
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
  .line 347
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/16 v2, 17
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 348
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/high16 v2, 0x41600000
    invoke-virtual { v0, v8, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 349
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const v2, -4276546
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 350
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const-string v2, "No recent applications."
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 351
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x43a00000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 0x42a00000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move v2, v1
  :L0
  .line 353
    if-ge v2, v8, :L3
  .line 354
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct { v3, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 355
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 356
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x43a00000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v0, v4, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move v0, v1
  :L1
  .line 357
    const/4 v4, 4
    if-ge v0, v4, :L2
  .line 358
    new-instance v4, Landroid/widget/TextView;
    invoke-direct { v4, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 359
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 360
    invoke-virtual { v4, v7 }, Landroid/widget/TextView;->setFocusable(Z)V
  .line 361
    invoke-virtual { v4, v7 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 362
    const/4 v5, -1
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 363
    const/high16 v5, 0x41500000
    invoke-virtual { v4, v7, v5 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 364
    invoke-virtual { v4, v8 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 365
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 366
    invoke-virtual { v4, v7 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 367
    const/16 v5, 49
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 368
    const/high16 v5, 0x40a00000
    invoke-static { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 0x40000000
    invoke-static { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v4, v1, v5, v1, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 369
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 370
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v6, 0x42a00000
    invoke-static { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-direct { v5, v6, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 371
    invoke-static { p0, v10 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 372
    invoke-static { p0, v10 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 373
    invoke-virtual { v3, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 374
    const/16 v5, 8
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 375
    sget-object v5, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->CLICK:Landroid/view/View$OnClickListener;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 376
    sget-object v5, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->icons:[Landroid/widget/TextView;
    mul-int/lit8 v6, v2, 4
    add-int/2addr v6, v0
    aput-object v4, v5, v6
  .line 357
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 353
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto/16 :L0
  :L3
  .line 379
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 380
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    const/high16 v3, 0x42200000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 381
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 382
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
  .registers 3
  .prologue
  .line 109
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method static e20(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 7
  :L0
  .prologue
  .line 192
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "e20_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 194
    return-object v0
  :L3
  .line 193
    move-exception v0
  .line 194
    const/4 v0, 0
    goto :L2
.end method

.method static enabled(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 85
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "recents_use"
    const/4 v3, 0
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
  :L1
    move-result v0
  :L2
  .line 87
    return v0
  :L3
  .line 86
    move-exception v1
    goto :L2
.end method

.method static fill(Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List",
      "<[",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 15
  .prologue
    const/16 v6, 8
    const/4 v12, 1
    const/high16 v11, 0x42400000
    const/4 v3, 0
    const/4 v4, 0
  .line 456
    sget-boolean v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->old:Z
    if-eqz v0, :L3
    move-object v2, v3
  :L0
  .line 458
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v7
    move v1, v4
  :L1
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/Object;
  .line 459
    sget-object v8, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->icons:[Landroid/widget/TextView;
    add-int/lit8 v5, v1, 1
    aget-object v8, v8, v1
  .line 460
    aget-object v1, v0, v4
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v8, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 462
    sget-boolean v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->old:Z
    if-eqz v1, :L4
  .line 463
    aget-object v1, v0, v12
    check-cast v1, Landroid/graphics/drawable/Drawable;
  .line 464
    invoke-static { p0, v11 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-static { p0, v11 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v10
    invoke-virtual { v1, v4, v4, v9, v10 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L2
  .line 468
    invoke-virtual { v8, v3, v1, v3, v3 }, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 469
    const/4 v1, 2
    aget-object v0, v0, v1
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
  .line 470
    invoke-virtual { v8, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 471
    invoke-virtual { v8, v4 }, Landroid/widget/TextView;->setPressed(Z)V
  .line 472
    invoke-virtual { v8 }, Landroid/widget/TextView;->clearFocus()V
    move v1, v5
  .line 473
    goto :L1
  :L3
  .line 456
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;-><init>(Landroid/content/Context;)V
    move-object v2, v0
    goto :L0
  :L4
  .line 466
    aget-object v1, v0, v12
    check-cast v1, Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->createIconDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    goto :L2
  :L5
  .line 474
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    if-nez v1, :L8
  :L6
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  :L7
  .line 475
    sget v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->limit:I
    if-ge v1, v0, :L9
  .line 476
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->icons:[Landroid/widget/TextView;
    aget-object v0, v0, v1
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 475
    add-int/lit8 v1, v1, 1
    goto :L7
  :L8
    move v4, v6
  .line 474
    goto :L6
  :L9
  .line 478
    return-void
.end method

.method public static hide()V
  .registers 1
  .prologue
  .line 283
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide(Z)V
  .line 284
    return-void
.end method

.method public static hide(Z)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v4, 0
  .line 288
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
  .line 289
    if-nez v0, :L1
  :L0
  .line 329
    return-void
  :L1
  .line 292
    sput-object v3, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
  .line 293
    sget v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->token:I
    add-int/lit8 v1, v1, 1
    sput v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->token:I
  .line 294
    sget-boolean v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->rcvOn:Z
    if-eqz v1, :L3
  .line 295
    sput-boolean v4, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->rcvOn:Z
  :L2
  .line 297
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    sget-object v2, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->closeRcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L3
  .line 302
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dialog:Landroid/app/Dialog;
  .line 303
    sput-object v3, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dialog:Landroid/app/Dialog;
  .line 304
    new-instance v2, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$4;
    invoke-direct { v2, v1 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$4;-><init>(Landroid/app/Dialog;)V
  .line 315
    if-eqz p0, :L4
  .line 316
    invoke-interface { v2 }, Ljava/lang/Runnable;->run()V
    goto :L0
  :L4
  .line 319
    sget-boolean v3, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->old:Z
    if-eqz v3, :L5
    if-eqz v1, :L5
  .line 320
    invoke-virtual { v1 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->popAnim(Landroid/view/View;Z)V
  .line 321
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->H:Landroid/os/Handler;
    const-wide/16 v4, 220
    invoke-virtual { v0, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L5
  .line 324
    new-instance v1, Landroid/view/animation/AlphaAnimation;
    const/high16 v3, 0x3f800000
    const/4 v4, 0
    invoke-direct { v1, v3, v4 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 325
    new-instance v3, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v3 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { v1, v3 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 326
    const-wide/16 v4, 400
    invoke-virtual { v1, v4, v5 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 327
    invoke-virtual { v0, v1 }, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
  .line 328
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->H:Landroid/os/Handler;
    const-wide/16 v4, 420
    invoke-virtual { v0, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L6
  .line 298
    move-exception v1
    goto :L3
.end method

.method public static isShowing()Z
  .registers 1
  .prologue
  .line 66
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static loadAsync(Landroid/accessibilityservice/AccessibilityService;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 401
    sget v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->token:I
    add-int/lit8 v0, v0, 1
    sput v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->token:I
  .line 402
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;-><init>(Landroid/accessibilityservice/AccessibilityService;I)V
    invoke-direct { v1, v2 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 452
    invoke-virtual { v1 }, Ljava/lang/Thread;->start()V
  .line 453
    return-void
.end method

.method static oldStyle(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  .prologue
    const/4 v0, 0
  :L0
  .line 117
    const-string v1, "android_10_22"
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "theme"
    const-string v4, ""
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    const-string v1, "21"
  .line 118
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "recents_style"
    const-string v4, "22"
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
  :L1
    move-result v1
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
  .line 120
    return v0
  :L3
  .line 119
    move-exception v1
    goto :L2
.end method

.method public static perform(Landroid/accessibilityservice/AccessibilityService;I)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 6
  .prologue
    const/4 v3, 3
    const/4 v0, 0
    const/4 v1, 1
  :L0
  .line 94
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->isShowing()Z
    move-result v2
    if-eqz v2, :L3
  .line 95
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide()V
  .line 96
    if-eq p1, v3, :L1
    if-ne p1, v1, :L2
  :L1
    move v0, v1
  :L2
  .line 105
    return v0
  :L3
  .line 98
    if-ne p1, v3, :L2
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->enabled(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L2
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->themeIs23(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L2
  .line 99
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->show(Landroid/accessibilityservice/AccessibilityService;)V
  :L4
    move v0, v1
  .line 100
    goto :L2
  :L5
  .line 102
    move-exception v1
  .line 103
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide()V
    goto :L2
.end method

.method static popAnim(Landroid/view/View;Z)V
  .registers 12
  .prologue
  .line 273
    new-instance v9, Landroid/view/animation/AnimationSet;
    const/4 v0, 1
    invoke-direct { v9, v0 }, Landroid/view/animation/AnimationSet;-><init>(Z)V
  .line 274
    if-eqz p1, :L3
    new-instance v0, Landroid/view/animation/ScaleAnimation;
    const v1, 1063675494
    const/high16 v2, 0x3f800000
    const v3, 1063675494
    const/high16 v4, 0x3f800000
    const/4 v5, 1
    const/high16 v6, 0x3f000000
    const/4 v7, 1
    const/high16 v8, 0x3f000000
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V
  :L0
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 276
    if-eqz p1, :L4
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  :L1
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 277
    if-eqz p1, :L5
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  :L2
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 278
    const-wide/16 v0, 200
    invoke-virtual { v9, v0, v1 }, Landroid/view/animation/AnimationSet;->setDuration(J)V
  .line 279
    invoke-virtual { p0, v9 }, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
  .line 280
    return-void
  :L3
  .line 275
    new-instance v0, Landroid/view/animation/ScaleAnimation;
    const/high16 v1, 0x3f800000
    const v2, 1063675494
    const/high16 v3, 0x3f800000
    const v4, 1063675494
    const/4 v5, 1
    const/high16 v6, 0x3f000000
    const/4 v7, 1
    const/high16 v8, 0x3f000000
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V
    goto :L0
  :L4
  .line 276
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
    goto :L1
  :L5
  .line 277
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    goto :L2
.end method

.method public static show(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L11
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L12
  .registers 12
  .prologue
    const/high16 v7, 0x20000
    const/16 v10, 768
    const/4 v9, 2
    const/4 v1, 1
    const/4 v2, 0
  .line 125
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
    if-eqz v0, :L1
  :L0
  .line 188
    return-void
  :L1
  .line 128
    sput-object p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 129
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->oldStyle(Landroid/content/Context;)Z
    move-result v0
    sput-boolean v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->old:Z
  .line 130
    sget-boolean v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->old:Z
    if-eqz v0, :L3
    const/4 v0, 6
  :L2
    sput v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->limit:I
  .line 131
    sget-boolean v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->old:Z
    if-eqz v0, :L4
  .line 132
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->showOld(Landroid/accessibilityservice/AccessibilityService;)V
    goto :L0
  :L3
  .line 130
    const/16 v0, 8
    goto :L2
  :L4
  .line 135
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
  .line 137
    new-instance v3, Landroid/view/ContextThemeWrapper;
    const v4, 16973835
    invoke-direct { v3, p0, v4 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 138
    new-instance v4, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;
    invoke-direct { v4, p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;-><init>(Landroid/content/Context;)V
  .line 139
    sput-object v4, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
  .line 140
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->build(Landroid/content/Context;Landroid/widget/LinearLayout;)V
  .line 141
    new-instance v5, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$2;
    invoke-direct { v5, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$2;-><init>(Landroid/content/Context;)V
  .line 147
    sput-object v5, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dialog:Landroid/app/Dialog;
  .line 148
    invoke-virtual { v5 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v3
  .line 149
    invoke-virtual { v3, v1 }, Landroid/view/Window;->requestFeature(I)Z
  .line 150
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v6, v2 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v3, v6 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 151
    const/16 v6, 2032
    invoke-virtual { v3, v6 }, Landroid/view/Window;->setType(I)V
  .line 152
    invoke-virtual { v3, v7, v7 }, Landroid/view/Window;->setFlags(II)V
  .line 153
    const-string v6, "Recents"
    invoke-virtual { v3, v6 }, Landroid/view/Window;->setTitle(Ljava/lang/CharSequence;)V
  .line 154
    invoke-virtual { v5, v4 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
  .line 155
    new-instance v6, Landroid/util/DisplayMetrics;
    invoke-direct { v6 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 156
    invoke-interface { v0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 157
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->heightPx(Landroid/content/Context;)I
    move-result v7
  .line 158
    invoke-virtual { p0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    if-eq v0, v9, :L10
    move v0, v1
  :L5
  .line 161
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :L13
    if-eqz v0, :L13
  .line 162
    const/4 v0, 1
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
  :L6
    move-result v0
  :L7
  .line 167
    invoke-virtual { v3 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
  .line 168
    iget v8, v6, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v8, v1, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 169
    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I
    sub-int/2addr v6, v7
    sub-int v0, v6, v0
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 170
    const/16 v0, 51
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 171
    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 172
    invoke-virtual { v3, v1 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
  .line 173
    invoke-virtual { v3, v2, v9 }, Landroid/view/Window;->setFlags(II)V
  .line 174
    invoke-virtual { v3, v10, v10 }, Landroid/view/Window;->setFlags(II)V
  .line 175
    invoke-virtual { v3, v2 }, Landroid/view/Window;->setWindowAnimations(I)V
  .line 176
    invoke-virtual { v5 }, Landroid/app/Dialog;->show()V
  .line 177
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v3, 0x3f800000
    invoke-direct { v0, v1, v3 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 178
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 179
    const-wide/16 v6, 500
    invoke-virtual { v0, v6, v7 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 180
    invoke-virtual { v4, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->startAnimation(Landroid/view/animation/Animation;)V
  :L8
  .line 182
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->closeRcv:Landroid/content/BroadcastReceiver;
    new-instance v1, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"
    invoke-direct { v1, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 183
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->rcvOn:Z
  :L9
  .line 187
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->loadAsync(Landroid/accessibilityservice/AccessibilityService;Landroid/view/View;)V
    goto/16 :L0
  :L10
    move v0, v2
  .line 158
    goto :L5
  :L11
  .line 164
    move-exception v0
    move v0, v2
    goto :L7
  :L12
  .line 184
    move-exception v0
  .line 185
    sput-boolean v2, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->rcvOn:Z
    goto :L9
  :L13
    move v0, v2
    goto :L7
.end method

.method static showOld(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L6 .. :L7 } :L8
  .registers 16
  .prologue
    const/4 v1, -2
    const/4 v14, 2
    const/high16 v13, 0x40400000
    const/4 v12, 1
    const/4 v2, 0
  .line 200
    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct { v4, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 201
    sput-object v4, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->root:Landroid/view/View;
  .line 202
    invoke-virtual { v4, v12 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 203
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v4, v0, v3, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 204
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
  .line 205
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/16 v3, 17
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 206
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/high16 v3, 0x41900000
    invoke-virtual { v0, v14, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 207
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/4 v3, -1
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 208
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const-string v3, "No recent applications."
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 209
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const v3, 1133412352
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-direct { v0, v3, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 210
    const/high16 v3, 0x41700000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 211
    const/high16 v3, 0x41700000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 212
    sget-object v3, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    invoke-virtual { v4, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move v3, v2
  :L0
  .line 213
    if-ge v3, v14, :L5
  .line 214
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct { v5, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 215
    invoke-virtual { v5, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 216
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    if-nez v3, :L3
    const v0, 1133412352
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v0
  :L1
    invoke-direct { v6, v0, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move v0, v2
  :L2
  .line 217
    const/4 v6, 3
    if-ge v0, v6, :L4
  .line 218
    new-instance v6, Landroid/widget/TextView;
    invoke-direct { v6, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 219
    const-string v7, "btn_application_selector"
    invoke-static { p0, v7 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->e20(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v7
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 220
    invoke-virtual { v6, v12 }, Landroid/widget/TextView;->setFocusable(Z)V
  .line 221
    invoke-virtual { v6, v12 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 222
    new-instance v7, Landroid/content/res/ColorStateList;
    const/4 v8, 3
    new-array v8, v8, [[I
    new-array v9, v12, [I
    const v10, 16842908
    aput v10, v9, v2
    aput-object v9, v8, v2
    new-array v9, v12, [I
    const v10, 16842919
    aput v10, v9, v2
    aput-object v9, v8, v12
    new-array v9, v2, [I
    aput-object v9, v8, v14
    const/4 v9, 3
    new-array v9, v9, [I
    fill-array-data v9, :L9
    invoke-direct { v7, v8, v9 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  .line 225
    const/high16 v7, 0x41500000
    invoke-virtual { v6, v12, v7 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 226
    invoke-virtual { v6, v14 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 227
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 228
    invoke-virtual { v6, v12 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 229
    const/16 v7, 49
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setGravity(I)V
  .line 230
    const/high16 v7, 0x40a00000
    invoke-static { p0, v7 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 0x40000000
    invoke-static { p0, v8 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual { v6, v2, v7, v2, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 231
    invoke-virtual { v6, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 232
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v8, 0x42ae0000
    invoke-static { p0, v8 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v8
    const/high16 v9, 0x42b00000
    invoke-static { p0, v9 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-direct { v7, v8, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 233
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v10
    invoke-static { p0, v13 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dp(Landroid/content/Context;F)I
    move-result v11
    invoke-virtual { v7, v8, v9, v10, v11 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 234
    invoke-virtual { v5, v6, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 235
    const/16 v7, 8
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 236
    sget-object v7, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->CLICK:Landroid/view/View$OnClickListener;
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 237
    sget-object v7, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->icons:[Landroid/widget/TextView;
    mul-int/lit8 v8, v3, 3
    add-int/2addr v8, v0
    aput-object v6, v7, v8
  .line 217
    add-int/lit8 v0, v0, 1
    goto/16 :L2
  :L3
    move v0, v1
  .line 216
    goto/16 :L1
  :L4
  .line 213
    add-int/lit8 v0, v3, 1
    move v3, v0
    goto/16 :L0
  :L5
  .line 240
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->noApps:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 241
    new-instance v0, Landroid/view/ContextThemeWrapper;
    const v1, 16973835
    invoke-direct { v0, p0, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 242
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$3;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$3;-><init>(Landroid/content/Context;)V
  .line 248
    sput-object v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->dialog:Landroid/app/Dialog;
  .line 249
    invoke-virtual { v1 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
  .line 250
    invoke-virtual { v0, v12 }, Landroid/view/Window;->requestFeature(I)Z
  .line 251
    const-string v3, "panel_background"
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->e20(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 252
    const/16 v3, 2032
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setType(I)V
  .line 253
    const v3, 131074
    const v5, 131074
    invoke-virtual { v0, v3, v5 }, Landroid/view/Window;->setFlags(II)V
  .line 254
    invoke-virtual { v0 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v3
  .line 255
    const/high16 v5, 0x3f000000
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->dimAmount:F
  .line 256
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
  .line 257
    const-string v3, "Recents"
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setTitle(Ljava/lang/CharSequence;)V
  .line 258
    invoke-virtual { v0, v2 }, Landroid/view/Window;->setWindowAnimations(I)V
  .line 259
    invoke-virtual { v1, v4 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
  .line 260
    invoke-virtual { v1 }, Landroid/app/Dialog;->show()V
  .line 261
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static { v0, v12 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->popAnim(Landroid/view/View;Z)V
  :L6
  .line 263
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->closeRcv:Landroid/content/BroadcastReceiver;
    new-instance v1, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"
    invoke-direct { v1, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 264
    const/4 v0, 1
    sput-boolean v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->rcvOn:Z
  :L7
  .line 268
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->loadAsync(Landroid/accessibilityservice/AccessibilityService;Landroid/view/View;)V
  .line 269
    return-void
  :L8
  .line 265
    move-exception v0
  .line 266
    sput-boolean v2, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->rcvOn:Z
    goto :L7
  .line 222
  :L9
  .array-data 4
    0xff000000
    0xff000000
    0xffffffff
  .end array-data
.end method

.method public static showRecents(Ljava/lang/String;Z)Z
  .registers 3
  .prologue
  .line 71
    if-nez p1, :L0
    const-string v0, "android_23"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_10_22"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const-string v0, "android_40"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_44"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_51"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    goto :L1
.end method

.method static themeIs23(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 76
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "theme"
    const-string v3, ""
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 77
    const-string v2, "android_23"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    const-string v2, "android_10_22"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
  :L1
    move-result v1
    if-eqz v1, :L3
  :L2
    const/4 v0, 1
  :L3
  .line 79
    return v0
  :L4
  .line 78
    move-exception v1
    goto :L3
.end method
