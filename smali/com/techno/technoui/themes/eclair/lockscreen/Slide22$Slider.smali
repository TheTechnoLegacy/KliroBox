.class public Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
.super Ljava/lang/Object;
.source "Slide22.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Slider"
.end annotation

.field public final static ALIGN_BOTTOM:I = 3

.field public final static ALIGN_LEFT:I = 0

.field public final static ALIGN_RIGHT:I = 1

.field public final static ALIGN_TOP:I = 2

.field public final static ALIGN_UNKNOWN:I = 4

.field private final static STATE_ACTIVE:I = 2

.field private final static STATE_NORMAL:I = 0

.field private final static STATE_PRESSED:I = 1

.field private alignment:I

.field private alignment_value:I

.field private barRes:I

.field private currentState:I

.field private final tab:Landroid/widget/ImageView;

.field private tabRes:I

.field private final target:Landroid/widget/ImageView;

.field private final text:Landroid/widget/TextView;

.method constructor <init>(Landroid/view/ViewGroup;III)V
  .registers 11
  .prologue
    const/4 v5, 4
    const/4 v4, 0
    const/4 v3, -2
  .line 189
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 177
    iput v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->currentState:I
  .line 178
    iput v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
  .line 191
    new-instance v0, Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 198
    new-instance v0, Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;
    const/4 v2, -1
    invoke-direct { v1, v3, v2 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, p3 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-static { v0, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->app(Landroid/widget/TextView;Z)V
  .line 206
    new-instance v0, Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v0, p4 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 216
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
  .registers 2
  .prologue
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    return-object v0
.end method

.method public getTabHeight()I
  .registers 2
  .prologue
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getMeasuredHeight()I
    move-result v0
    return v0
.end method

.method public getTabWidth()I
  .registers 2
  .prologue
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getMeasuredWidth()I
    move-result v0
    return v0
.end method

.method hide()V
  .registers 7
  .prologue
    const/4 v5, 0
    const/4 v3, 1
    const/4 v0, 0
  .line 237
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-eqz v1, :L0
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-ne v1, v3, :L4
  :L0
    move v2, v3
  :L1
  .line 238
    if-eqz v2, :L6
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-nez v1, :L5
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v4 }, Landroid/widget/ImageView;->getRight()I
    move-result v4
    sub-int/2addr v1, v4
  :L2
  .line 240
    if-eqz v2, :L7
  :L3
  .line 243
    new-instance v2, Landroid/view/animation/TranslateAnimation;
    int-to-float v1, v1
    int-to-float v0, v0
    invoke-direct { v2, v5, v1, v5, v0 }, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V
  .line 244
    const-wide/16 v0, 250
    invoke-virtual { v2, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 245
    invoke-virtual { v2, v3 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 249
    return-void
  :L4
    move v2, v0
  .line 237
    goto :L1
  :L5
  .line 239
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v4 }, Landroid/widget/ImageView;->getLeft()I
    move-result v4
    sub-int/2addr v1, v4
    goto :L2
  :L6
    move v1, v0
    goto :L2
  :L7
  .line 240
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    const/4 v2, 2
    if-ne v0, v2, :L8
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getBottom()I
    move-result v2
    sub-int/2addr v0, v2
    goto :L3
  :L8
  .line 241
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getTop()I
    move-result v2
    sub-int/2addr v0, v2
    goto :L3
.end method

.method public hideTarget()V
  .registers 3
  .prologue
  .line 440
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->clearAnimation()V
  .line 441
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 442
    return-void
.end method

.method layout(IIIII)V
  .registers 18
  .prologue
  .line 343
    move/from16 v0, p5
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
  .line 344
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 345
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
  .line 346
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
  .line 347
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 348
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v4
  .line 349
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v3
  .line 350
    sub-int v5, p3, p1
  .line 351
    sub-int v6, p4, p2
  .line 353
    const v7, 1059760811
    int-to-float v8, v5
    mul-float/2addr v7, v8
    float-to-int v7, v7
    sub-int/2addr v7, v4
    div-int/lit8 v8, v2, 2
    add-int/2addr v7, v8
  .line 354
    const v8, 1051372202
    int-to-float v9, v5
    mul-float/2addr v8, v9
    float-to-int v8, v8
    div-int/lit8 v9, v2, 2
    sub-int/2addr v8, v9
  .line 355
    sub-int v9, v5, v2
    div-int/lit8 v9, v9, 2
  .line 356
    add-int v10, v9, v2
  .line 358
    if-eqz p5, :L0
    const/4 v11, 1
    move/from16 v0, p5
    if-ne v0, v11, :L3
  :L0
  .line 360
    sub-int v9, v6, v3
    div-int/lit8 v9, v9, 2
  .line 361
    add-int/2addr v3, v9
  .line 362
    sub-int v10, v6, v1
    div-int/lit8 v10, v10, 2
  .line 363
    add-int/2addr v1, v6
    div-int/lit8 v1, v1, 2
  .line 364
    if-nez p5, :L2
  .line 365
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    const/4 v8, 0
    invoke-virtual { v6, v8, v10, v2, v1 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 366
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    rsub-int/lit8 v5, v5, 0
    const/4 v6, 0
    invoke-virtual { v2, v5, v10, v6, v1 }, Landroid/widget/TextView;->layout(IIII)V
  .line 367
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    const/4 v2, 5
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 368
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    add-int v2, v7, v4
    invoke-virtual { v1, v7, v9, v2, v3 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 369
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
  :L1
  .line 395
    return-void
  :L2
  .line 371
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    sub-int v2, v5, v2
    invoke-virtual { v6, v2, v10, v5, v1 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 372
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    add-int v6, v5, v5
    invoke-virtual { v2, v5, v10, v6, v1 }, Landroid/widget/TextView;->layout(IIII)V
  .line 373
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    add-int v2, v8, v4
    invoke-virtual { v1, v8, v9, v2, v3 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 374
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    const/16 v2, 48
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 375
    iput p3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    goto :L1
  :L3
  .line 379
    sub-int v2, v5, v4
    div-int/lit8 v2, v2, 2
  .line 380
    add-int/2addr v4, v5
    div-int/lit8 v4, v4, 2
  .line 381
    const v5, 1059760811
    int-to-float v7, v6
    mul-float/2addr v5, v7
    float-to-int v5, v5
    div-int/lit8 v7, v1, 2
    add-int/2addr v5, v7
    sub-int/2addr v5, v3
  .line 382
    const v7, 1051372202
    int-to-float v8, v6
    mul-float/2addr v7, v8
    float-to-int v7, v7
    div-int/lit8 v8, v1, 2
    sub-int/2addr v7, v8
  .line 383
    const/4 v8, 2
    move/from16 v0, p5
    if-ne v0, v8, :L4
  .line 384
    iget-object v7, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    const/4 v8, 0
    invoke-virtual { v7, v9, v8, v10, v1 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 385
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    rsub-int/lit8 v6, v6, 0
    const/4 v7, 0
    invoke-virtual { v1, v9, v6, v10, v7 }, Landroid/widget/TextView;->layout(IIII)V
  .line 386
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    add-int/2addr v3, v5
    invoke-virtual { v1, v2, v5, v4, v3 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 387
    iput p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    goto :L1
  :L4
  .line 389
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    sub-int v1, v6, v1
    invoke-virtual { v5, v9, v1, v10, v6 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 390
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    add-int v5, v6, v6
    invoke-virtual { v1, v9, v6, v10, v5 }, Landroid/widget/TextView;->layout(IIII)V
  .line 391
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    add-int/2addr v3, v7
    invoke-virtual { v1, v2, v7, v4, v3 }, Landroid/widget/ImageView;->layout(IIII)V
  .line 392
    move/from16 v0, p4
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    goto :L1
.end method

.method public measure()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 406
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 405
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ImageView;->measure(II)V
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 408
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 407
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->measure(II)V
  .line 409
    return-void
.end method

.method reset(Z)V
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v5, 0
    const/4 v1, 0
  .line 299
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setState(I)V
  .line 300
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 301
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-static { v2, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->app(Landroid/widget/TextView;Z)V
  .line 302
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v2, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 303
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    const/4 v3, 4
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 304
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-eqz v2, :L0
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-ne v2, v0, :L5
  :L0
    move v3, v0
  :L1
  .line 305
    if-eqz v3, :L7
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-nez v0, :L6
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getLeft()I
    move-result v2
    sub-int/2addr v0, v2
    move v2, v0
  :L2
  .line 307
    if-eqz v3, :L8
    move v0, v1
  :L3
  .line 309
    if-eqz p1, :L10
  .line 310
    new-instance v3, Landroid/view/animation/TranslateAnimation;
    int-to-float v2, v2
    int-to-float v0, v0
    invoke-direct { v3, v5, v2, v5, v0 }, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V
  .line 311
    const-wide/16 v4, 250
    invoke-virtual { v3, v4, v5 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
  .line 312
    invoke-virtual { v3, v1 }, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V
  .line 313
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 314
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L4
  .line 327
    return-void
  :L5
    move v3, v1
  .line 304
    goto :L1
  :L6
  .line 306
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getRight()I
    move-result v2
    sub-int/2addr v0, v2
    move v2, v0
    goto :L2
  :L7
    move v2, v1
    goto :L2
  :L8
  .line 307
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    const/4 v4, 2
    if-ne v0, v4, :L9
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v4 }, Landroid/widget/ImageView;->getTop()I
    move-result v4
    sub-int/2addr v0, v4
    goto :L3
  :L9
  .line 308
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment_value:I
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v4 }, Landroid/widget/ImageView;->getBottom()I
    move-result v4
    sub-int/2addr v0, v4
    goto :L3
  :L10
  .line 316
    if-eqz v3, :L12
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->offsetLeftAndRight(I)V
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->offsetLeftAndRight(I)V
  :L11
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->clearAnimation()V
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->clearAnimation()V
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->clearAnimation()V
    goto :L4
  :L12
  .line 320
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->offsetTopAndBottom(I)V
  .line 321
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->offsetTopAndBottom(I)V
    goto :L11
.end method

.method setBarBackgroundResource(I)V
  .registers 3
  .prologue
  .line 228
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->barRes:I
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 230
    return-void
.end method

.method setHintText(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 234
    return-void
.end method

.method setIcon(I)V
  .registers 3
  .prologue
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 220
    return-void
.end method

.method setState(I)V
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v2, 1
  .line 268
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    if-ne p1, v2, :L5
    move v0, v2
  :L0
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setPressed(Z)V
  .line 269
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    if-ne p1, v2, :L6
    move v0, v2
  :L1
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setPressed(Z)V
  .line 270
    const/4 v0, 2
    if-ne p1, v0, :L7
  .line 271
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tabRes:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    sget-object v1, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->barRes:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 272
    if-eqz v0, :L2
  .line 273
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  :L2
  .line 275
    if-eqz v1, :L3
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  :L3
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->app(Landroid/widget/TextView;Z)V
  :L4
  .line 288
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->currentState:I
  .line 289
    return-void
  :L5
    move v0, v1
  .line 268
    goto :L0
  :L6
    move v0, v1
  .line 269
    goto :L1
  :L7
  .line 280
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tabRes:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tabRes:I
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->barRes:I
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 283
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    if-ne p1, v2, :L11
    move v0, v2
  :L8
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setPressed(Z)V
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    if-ne p1, v2, :L12
  :L9
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setPressed(Z)V
  :L10
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->app(Landroid/widget/TextView;Z)V
    goto :L4
  :L11
    move v0, v1
  .line 283
    goto :L8
  :L12
    move v2, v1
  .line 284
    goto :L9
.end method

.method setTabBackgroundResource(I)V
  .registers 3
  .prologue
  .line 223
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tabRes:I
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 225
    return-void
.end method

.method setTarget(I)V
  .registers 3
  .prologue
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 331
    return-void
.end method

.method show(Z)V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v3, 0
    const/4 v0, 0
  .line 252
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 253
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 255
    if-eqz p1, :L4
  .line 256
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-eqz v2, :L0
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-ne v2, v1, :L5
  :L0
    move v2, v1
  :L1
  .line 257
    if-eqz v2, :L7
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    if-nez v1, :L6
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getWidth()I
    move-result v1
  :L2
  .line 258
    if-eqz v2, :L8
  :L3
  .line 260
    new-instance v2, Landroid/view/animation/TranslateAnimation;
    neg-int v1, v1
    int-to-float v1, v1
    neg-int v0, v0
    int-to-float v0, v0
    invoke-direct { v2, v1, v3, v0, v3 }, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V
  .line 261
    const-wide/16 v0, 250
    invoke-virtual { v2, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V
  :L4
  .line 265
    return-void
  :L5
    move v2, v0
  .line 256
    goto :L1
  :L6
  .line 257
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getWidth()I
    move-result v1
    neg-int v1, v1
    goto :L2
  :L7
    move v1, v0
    goto :L2
  :L8
  .line 258
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->alignment:I
    const/4 v2, 2
    if-ne v0, v2, :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getHeight()I
    move-result v0
    goto :L3
  :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getHeight()I
    move-result v0
    neg-int v0, v0
    goto :L3
.end method

.method showTarget()V
  .registers 5
  .prologue
  .line 292
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 293
    const-wide/16 v2, 500
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/AlphaAnimation;->setDuration(J)V
  .line 294
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->target:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 296
    return-void
.end method

.method public startAnimation(Landroid/view/animation/Animation;Landroid/view/animation/Animation;)V
  .registers 4
  .prologue
  .line 435
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->tab:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->text:Landroid/widget/TextView;
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 437
    return-void
.end method

.method public updateDrawableStates()V
  .registers 2
  .prologue
  .line 398
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->currentState:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setState(I)V
  .line 399
    return-void
.end method
