.class final Lcom/techno/technoui/kg43/LockScreen$Root;
.super Landroid/widget/FrameLayout;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/kg43/LockScreen;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Root"
.end annotation

.field alarm:Landroid/widget/TextView;

.field final c:Landroid/content/Context;

.field carrier:Landroid/widget/TextView;

.field final d:F

.field date:Landroid/widget/TextView;

.field glow:Lcom/techno/technoui/kg43/GlowPadView;

.field final ls:Lcom/techno/technoui/kg43/LockScreen;

.field msg:Landroid/widget/TextView;

.field offY:I

.field final tick:Landroid/content/BroadcastReceiver;

.field time:Landroid/widget/TextView;

.field wall:Landroid/graphics/drawable/Drawable;

.method constructor <init>(Landroid/content/Context;Lcom/techno/technoui/kg43/LockScreen;)V
  .registers 4
  .prologue
  .line 218
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 210
    new-instance v0, Lcom/techno/technoui/kg43/LockScreen$Root$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/kg43/LockScreen$Root$1;-><init>(Lcom/techno/technoui/kg43/LockScreen$Root;)V
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->tick:Landroid/content/BroadcastReceiver;
  .line 219
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
  .line 220
    iput-object p2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
  .line 221
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->d:F
  .line 222
    invoke-virtual { p2 }, Lcom/techno/technoui/kg43/LockScreen;->sbHeight()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->offY:I
  .line 223
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->setWillNotDraw(Z)V
  .line 224
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->loadWallpaper()V
  .line 225
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->build()V
  .line 226
    return-void
.end method

.method build()V
  .registers 10
  .prologue
    const/16 v8, 17
    const/4 v7, 0
    const/4 v3, -1
    const/4 v6, -2
    const/4 v5, 1
  .line 265
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 266
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 267
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 48
    invoke-direct { v1, v3, v6, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 268
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/kg43/LockScreen$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 271
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 272
    new-instance v1, Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
  .line 273
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 274
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    const/high16 v2, 0x42a00000
    invoke-virtual { v1, v5, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 275
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 276
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    invoke-virtual { v1, v7 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 277
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    invoke-virtual { v1, v8 }, Landroid/widget/TextView;->setGravity(I)V
  .line 278
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 279
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 280
    const/high16 v2, 0x41000000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 281
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 283
    new-instance v1, Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
  .line 284
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 285
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    const/high16 v2, 0x41800000
    invoke-virtual { v1, v5, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 286
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 287
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    sget-object v2, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;
    invoke-virtual { v1, v2, v5 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 288
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v8 }, Landroid/widget/TextView;->setGravity(I)V
  .line 289
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 290
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 291
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 293
    new-instance v1, Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
  .line 294
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 295
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    const/high16 v2, 0x41500000
    invoke-virtual { v1, v5, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 296
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 297
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    const/high16 v2, 0x40800000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 298
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "kgv_ic_lock_idle_alarm"
    const-string v3, "drawable"
    iget-object v4, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 299
    if-eqz v1, :L0
  .line 300
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v2, v1, v7, v7, v7 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  :L0
  .line 302
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 303
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 304
    const/high16 v2, 0x40000000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 305
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 308
    new-instance v1, Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
  .line 309
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 310
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    const/high16 v2, 0x41600000
    invoke-virtual { v1, v5, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 311
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    const v2, -4276546
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 312
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    invoke-virtual { v1, v8 }, Landroid/widget/TextView;->setGravity(I)V
  .line 313
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 314
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 315
    const/high16 v2, 0x41200000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 316
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 319
    new-instance v0, Lcom/techno/technoui/kg43/GlowPadView;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/kg43/GlowPadView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_screen_shortcuts"
    invoke-interface { v0, v1, v5 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L1
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    const-string v1, "kgv_targets_unlock_only"
    const-string v2, "array"
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/GlowPadView;->setTargetResources(I)V
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    const-string v1, "kgv_target_descriptions_unlock_only"
    const-string v2, "array"
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/GlowPadView;->setTargetDescriptionsResourceId(I)V
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    const-string v1, "kgv_direction_descriptions_unlock_only"
    const-string v2, "array"
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/kg43/LockScreen$Root;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/GlowPadView;->setDirectionDescriptionsResourceId(I)V
  :L1
  .line 325
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v1, 81
    invoke-direct { v0, v6, v6, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 326
    const/high16 v1, 0x42700000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v1
    neg-int v1, v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 327
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    new-instance v1, Lcom/techno/technoui/kg43/LockScreen$Root$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/kg43/LockScreen$Root$2;-><init>(Lcom/techno/technoui/kg43/LockScreen$Root;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/GlowPadView;->setOnTriggerListener(Lcom/techno/technoui/kg43/GlowPadView$OnTriggerListener;)V
  .line 361
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->buildEca()V
  .line 362
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->refresh()V
  .line 363
    return-void
.end method

.method buildEca()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 9
  .prologue
    const/high16 v7, 0x40800000
    const/high16 v5, 0x41000000
    const/4 v4, 1
    const/4 v1, 0
    const/4 v6, -2
  .line 367
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v2, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 368
    invoke-virtual { v2, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 369
    const/16 v0, 17
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 370
    new-instance v0, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v0, v3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->carrier:Landroid/widget/TextView;
  .line 371
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->carrier:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->carrier:Landroid/widget/TextView;
    const/high16 v3, 0x41500000
    invoke-virtual { v0, v4, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->carrier:Landroid/widget/TextView;
    const v3, -4276546
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->carrier:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    const-string v3, "keyguard"
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
    invoke-virtual { v0 }, Landroid/app/KeyguardManager;->isKeyguardSecure()Z
  :L1
    move-result v0
  :L2
  .line 381
    if-eqz v0, :L3
  .line 382
    new-instance v0, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-direct { v0, v3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 383
    const-string v3, "Emergency call"
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 384
    const/high16 v3, 0x41500000
    invoke-virtual { v0, v4, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 385
    const v3, -4276546
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 386
    const/16 v3, 16
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 387
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 388
    const-string v3, "kgv_lockscreen_emergency_button"
    const-string v4, "drawable"
    invoke-virtual { p0, v3, v4 }, Lcom/techno/technoui/kg43/LockScreen$Root;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 389
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v1
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v3
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v4
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v5
    invoke-virtual { v0, v1, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 390
    new-instance v1, Lcom/techno/technoui/kg43/LockScreen$Root$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/kg43/LockScreen$Root$3;-><init>(Lcom/techno/technoui/kg43/LockScreen$Root;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 397
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 398
    const/high16 v3, 0x41200000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v3
    neg-int v3, v3
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 399
    invoke-virtual { v2, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 401
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -1
    const/high16 v3, 0x42400000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/kg43/LockScreen$Root;->dp(F)I
    move-result v3
    const/16 v4, 81
    invoke-direct { v0, v1, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 402
    return-void
  :L4
  .line 378
    move-exception v0
    move v0, v1
    goto :L2
.end method

.method carrierText()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  :L0
  .prologue
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 475
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v1
    const/4 v2, 1
    if-ne v1, v2, :L2
  .line 476
    const-string v0, "No SIM card."
  :L1
  .line 481
    return-object v0
  :L2
  .line 478
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v0
  .line 479
    if-eqz v0, :L3
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :L1
  :L3
    const-string v0, "Emergency calls only"
  :L4
    goto :L1
  :L5
  .line 480
    move-exception v0
  .line 481
    const-string v0, ""
    goto :L1
.end method

.method chargeText()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L7
  .registers 7
  .prologue
    const/16 v5, 100
  :L0
  .line 450
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    const/4 v1, 0
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 451
    if-nez v0, :L2
  .line 452
    const-string v0, ""
  :L1
  .line 469
    return-object v0
  :L2
  .line 454
    const-string v1, "level"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v1
    mul-int/lit8 v1, v1, 100
    const/4 v2, 1
    const-string v3, "scale"
    const/16 v4, 100
    invoke-virtual { v0, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    div-int/2addr v1, v2
  .line 455
    const-string v2, "plugged"
    const/4 v3, 0
    invoke-virtual { v0, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
  .line 456
    const-string v3, "status"
    const/4 v4, 0
    invoke-virtual { v0, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
  .line 457
    const/4 v3, 5
    if-eq v0, v3, :L3
    if-eqz v2, :L4
    if-lt v1, v5, :L4
  :L3
  .line 458
    const-string v0, "Charged"
    goto :L1
  :L4
  .line 460
    if-eqz v2, :L5
  .line 461
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Charging, "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L5
  .line 463
    const/16 v0, 20
    if-gt v1, v0, :L8
  .line 464
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Battery low, "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
  :L6
    move-result-object v0
    goto :L1
  :L7
  .line 466
    move-exception v0
  :L8
  .line 469
    const-string v0, ""
    goto :L1
.end method

.method clockFont()Landroid/graphics/Typeface;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    const-string v1, "AndroidClock.ttf"
    invoke-static { v0, v1 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
  :L1
    move-result-object v0
  :L2
  .line 415
    return-object v0
  :L3
  .line 414
    move-exception v0
  .line 415
    const-string v0, "sans-serif-thin"
    const/4 v1, 0
    invoke-static { v0, v1 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    goto :L2
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 260
    iget v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method loadWallpaper()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 4
  .prologue
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_screen_wallpaper"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 237
    return-void
  :L1
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
  :L2
    goto :L0
  :L3
  .line 234
    move-exception v0
  .line 235
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
    goto :L0
.end method

.method nextAlarm()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L7
  .registers 5
  .prologue
    const/4 v1, 0
  :L0
  .line 487
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 21
    if-lt v0, v2, :L5
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    const-string v2, "alarm"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 489
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v2
  .line 490
    if-nez v2, :L2
    move-object v0, v1
  :L1
  .line 498
    return-object v0
  :L2
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "E HH:mm"
  :L3
  .line 494
    invoke-virtual { v2 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L4
  .line 493
    const-string v0, "E h:mm aa"
    goto :L3
  :L5
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "next_alarm_formatted"
    invoke-static { v0, v2 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L6
    move-result-object v0
    goto :L1
  :L7
  .line 497
    move-exception v0
    move-object v0, v1
  .line 498
    goto :L1
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 504
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 505
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 506
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 507
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 508
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 509
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 510
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 511
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->refresh()V
  .line 512
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/GlowPadView;->resumeAnimations()V
  .line 513
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/GlowPadView;->ping()V
  .line 514
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 518
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 520
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 524
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/GlowPadView;->suspendAnimations()V
  .line 525
    return-void
  :L2
  .line 521
    move-exception v0
    goto :L1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 9
  .prologue
    const/4 v4, 1
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 243
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->getWidth()I
    move-result v0
  .line 244
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->getHeight()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->offY:I
    add-int/2addr v1, v2
  .line 245
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
    invoke-static { v4, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 246
    iget-object v3, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v3
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 247
    int-to-float v4, v0
    int-to-float v5, v2
    div-float/2addr v4, v5
    int-to-float v5, v1
    int-to-float v6, v3
    div-float/2addr v5, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
  .line 248
    int-to-float v2, v2
    mul-float/2addr v2, v4
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
  .line 249
    int-to-float v3, v3
    mul-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
  .line 250
    sub-int/2addr v0, v2
    div-int/lit8 v0, v0, 2
  .line 251
    sub-int/2addr v1, v3
    div-int/lit8 v1, v1, 2
    iget v4, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->offY:I
    sub-int/2addr v1, v4
  .line 252
    iget-object v4, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
    add-int/2addr v2, v0
    add-int/2addr v3, v1
    invoke-virtual { v4, v0, v1, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->wall:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 257
    return-void
  :L1
  .line 255
    const/high16 v0, 0xff000000
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawColor(I)V
    goto :L0
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L10
  .registers 8
  .prologue
    const/16 v1, 8
    const/16 v6, 33
    const/4 v2, 0
  .line 420
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v3
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
  .line 422
    if-eqz v0, :L7
    const-string v0, "kk"
  :L0
    invoke-static { v0, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
  .line 423
    const-string v4, ":mm"
    invoke-static { v4, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;
    move-result-object v3
    invoke-interface { v3 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v3
  .line 424
    new-instance v4, Landroid/text/SpannableString;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v4, v3 }, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
  .line 425
    new-instance v3, Landroid/text/style/TypefaceSpan;
    const-string v5, "sans-serif"
    invoke-direct { v3, v5 }, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v5
    invoke-virtual { v4, v3, v2, v5, v6 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  .line 426
    new-instance v3, Landroid/text/style/StyleSpan;
    const/4 v5, 1
    invoke-direct { v3, v5 }, Landroid/text/style/StyleSpan;-><init>(I)V
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v5
    invoke-virtual { v4, v3, v2, v5, v6 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  .line 427
    new-instance v3, Landroid/text/style/TypefaceSpan;
    const-string v5, "sans-serif-light"
    invoke-direct { v3, v5 }, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual { v4 }, Landroid/text/SpannableString;->length()I
    move-result v5
    invoke-virtual { v4, v3, v0, v5, v6 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->time:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 429
    const-string v0, "EEE, MMMM d"
  :L1
  .line 431
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    const-string v4, "eeeMMMMd"
    invoke-static { v3, v4 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
  :L2
    move-result-object v0
  :L3
  .line 435
    iget-object v3, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->date:Landroid/widget/TextView;
    new-instance v4, Ljava/text/SimpleDateFormat;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v5
    invoke-direct { v4, v0, v5 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->chargeText()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 437
    iget-object v3, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->msg:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-nez v0, :L8
    move v0, v1
  :L4
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->carrier:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->carrierText()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 439
    invoke-virtual { p0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->nextAlarm()Ljava/lang/String;
    move-result-object v0
  .line 440
    if-eqz v0, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    if-nez v3, :L9
  :L5
  .line 441
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L6
  .line 446
    return-void
  :L7
  .line 422
    const-string v0, "h"
    goto/16 :L0
  :L8
    move v0, v2
  .line 437
    goto :L4
  :L9
  .line 443
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->alarm:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L6
  :L10
  .line 432
    move-exception v3
    goto :L3
.end method

.method rid(Ljava/lang/String;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 408
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p1, p2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method
