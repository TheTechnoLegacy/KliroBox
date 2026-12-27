.class public final Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "ListPanel"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
  }
.end annotation

.field firstParts:[Landroid/view/View;

.field final items:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;"
    }
  .end annotation
.end field

.field final list:Landroid/widget/LinearLayout;

.field final none:Landroid/widget/TextView;

.field final pre:Ljava/lang/String;

.field final scroller:Landroid/widget/ScrollView;

.field final thumbs:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Landroid/widget/ImageView;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;)V"
    }
  .end annotation
  .registers 11
  .prologue
    const/16 v7, 44
    const/4 v6, 2
    const/4 v5, -1
    const/4 v4, 1
    const/4 v3, 0
  .line 405
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 399
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->thumbs:Ljava/util/HashMap;
  .line 400
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->items:Ljava/util/ArrayList;
  .line 406
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    if-ne v0, v7, :L3
    const-string v0, "kk_"
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->pre:Ljava/lang/String;
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 409
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;
  .line 410
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    if-ne v0, v7, :L4
    new-array v0, v6, [I
    fill-array-data v0, :L6
  :L1
    invoke-direct { v1, v2, v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
  .line 411
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 412
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v4 }, Landroid/widget/ScrollView;->setFillViewport(Z)V
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v3 }, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v4 }, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V
  .line 416
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    if-ne v0, v7, :L5
    const/high16 v0, 0x41200000
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v0
  :L2
    invoke-virtual { v1, v0 }, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v6 }, Landroid/widget/ScrollView;->setOverScrollMode(I)V
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v3 }, Landroid/widget/ScrollView;->setClipChildren(Z)V
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v3 }, Landroid/widget/ScrollView;->setClipToPadding(Z)V
  .line 420
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 422
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    const/16 v1, 80
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setClipChildren(Z)V
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v2, v5, v5 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 427
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    const-string v1, "No recent apps"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    const/high16 v1, 0x41a00000
    invoke-virtual { v0, v4, v1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    const v1, -13388315
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setGravity(I)V
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 433
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 434
    const/16 v1, 17
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 435
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 436
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->build()V
  .line 437
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$1;-><init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 443
    return-void
  :L3
  .line 406
    const-string v0, "ics_"
    goto/16 :L0
  :L4
  .line 410
    new-array v0, v6, [I
    fill-array-data v0, :L7
    goto/16 :L1
  :L5
  .line 416
    const/high16 v0, 0x41c00000
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v0
    goto/16 :L2
  .line 410
  :L6
  .array-data 4
    0xe0000000
    0x99000000
  .end array-data
  :L7
  .array-data 4
    0xe6000000
    0xc0000000
  .end array-data
.end method

.method build()V
  .registers 7
  .prologue
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->thumbs:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  .line 449
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->items:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L1
  .line 450
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->item(Lcom/techno/technoui/themes/common/recents/RcItem;)Landroid/view/View;
    move-result-object v0
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, -2
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 449
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L1
  .line 452
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->items:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L4
    const/4 v0, 0
  :L2
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 453
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-lez v0, :L3
  .line 454
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 455
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/view/View;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->firstParts:[Landroid/view/View;
  :L3
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->scroller:Landroid/widget/ScrollView;
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$2;-><init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z
  .line 463
    return-void
  :L4
  .line 452
    const/16 v0, 8
    goto :L2
.end method

.method public enter()V
  .registers 11
  .prologue
    const-wide/16 v2, 250
    const/high16 v9, 0x3f800000
    const/4 v8, 0
  .line 467
    new-instance v4, Landroid/view/animation/AlphaAnimation;
    invoke-direct { v4, v8, v9 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 468
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { v4, v0 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 469
    sget v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->style:I
    const/16 v1, 44
    if-ne v0, v1, :L3
    move-wide v0, v2
  :L0
    invoke-virtual { v4, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 470
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->startAnimation(Landroid/view/animation/Animation;)V
  .line 472
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->firstParts:[Landroid/view/View;
    if-eqz v0, :L4
  .line 473
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->firstParts:[Landroid/view/View;
    array-length v4, v1
    const/4 v0, 0
  :L1
    if-ge v0, v4, :L4
    aget-object v5, v1, v0
  .line 474
    if-eqz v5, :L2
  .line 475
    invoke-virtual { v5, v8 }, Landroid/view/View;->setAlpha(F)V
  .line 476
    const/high16 v6, 0x420c0000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v6
    neg-int v6, v6
    int-to-float v6, v6
    invoke-virtual { v5, v6 }, Landroid/view/View;->setTranslationX(F)V
  .line 477
    invoke-virtual { v5 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    invoke-virtual { v5, v9 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    invoke-virtual { v5, v8 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    invoke-virtual { v5, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    new-instance v6, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v6 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  .line 478
    invoke-virtual { v5, v6 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    const-wide/16 v6, 100
    invoke-virtual { v5, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
  :L2
  .line 473
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
  .line 469
    const-wide/16 v0, 200
    goto :L0
  :L4
  .line 482
    return-void
.end method

.method item(Lcom/techno/technoui/themes/common/recents/RcItem;)Landroid/view/View;
  .registers 15
  .prologue
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 504
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 505
    const/4 v0, 0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  .line 506
    const/4 v0, 0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setClipToPadding(Z)V
  .line 507
    new-instance v3, Landroid/widget/RelativeLayout;
    invoke-direct { v3, v1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 508
    const/4 v0, 0
    invoke-virtual { v3, v0 }, Landroid/widget/RelativeLayout;->setClipChildren(Z)V
  .line 509
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -2
    const/4 v5, -2
    invoke-direct { v0, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 510
    const/4 v4, 1
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 511
    invoke-virtual { v2, v3, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 512
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v4
  .line 513
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v5
  .line 514
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v6
  .line 515
    invoke-static { }, Landroid/view/View;->generateViewId()I
    move-result v7
  .line 517
    new-instance v8, Landroid/widget/TextView;
    invoke-direct { v8, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 518
    invoke-virtual { v8, v4 }, Landroid/widget/TextView;->setId(I)V
  .line 519
    iget-object v0, p1, Lcom/techno/technoui/themes/common/recents/RcItem;->label:Ljava/lang/CharSequence;
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 520
    const/4 v0, 1
    const/high16 v9, 0x41600000
    invoke-virtual { v8, v0, v9 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 521
    const/4 v0, -1
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 522
    const/4 v0, 1
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 523
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v8, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 524
    const/4 v0, 0
    const/high16 v9, 0x40000000
    invoke-static { v9 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v9
    const/4 v10, 0
    const/4 v11, 0
    invoke-virtual { v8, v0, v9, v10, v11 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 525
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v9, 0x42b00000
    invoke-static { v9 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v9
    const/4 v10, -2
    invoke-direct { v0, v9, v10 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 526
    const/16 v9, 9
    invoke-virtual { v0, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 527
    const/4 v9, 6
    invoke-virtual { v0, v9, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 528
    invoke-virtual { v3, v8, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 530
    new-instance v9, Landroid/widget/FrameLayout;
    invoke-direct { v9, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 531
    invoke-virtual { v9, v5 }, Landroid/widget/FrameLayout;->setId(I)V
  .line 532
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v10, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->pre:Ljava/lang/String;
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v10, "recents_thumbnail_bg"
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 533
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 534
    const/4 v10, 1
    new-array v10, v10, [I
    const/4 v11, 0
    const v12, 16842913
    aput v12, v10, v11
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v12, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->pre:Ljava/lang/String;
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    const-string v12, "recents_thumbnail_bg_press"
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v11
    invoke-virtual { v0, v10, v11 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 535
    const/4 v10, 1
    new-array v10, v10, [I
    const/4 v11, 0
    const v12, 16842919
    aput v12, v10, v11
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v12, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->pre:Ljava/lang/String;
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    const-string v12, "recents_thumbnail_bg_press"
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v11
    invoke-virtual { v0, v10, v11 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 536
    const/4 v10, 0
    new-array v10, v10, [I
    new-instance v11, Landroid/graphics/drawable/ColorDrawable;
    const/4 v12, 0
    invoke-direct { v11, v12 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v0, v10, v11 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 537
    invoke-virtual { v9, v0 }, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V
  .line 538
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 539
    const/high16 v10, 0x88000000
    invoke-virtual { v0, v10 }, Landroid/widget/ImageView;->setBackgroundColor(I)V
  .line 540
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v11, 0x43240000
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v11
    const/high16 v12, 0x43110000
    invoke-static { v12 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v12
    invoke-direct { v10, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v9, v0, v10 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 541
    new-instance v10, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v11, -2
    const/4 v12, -2
    invoke-direct { v10, v11, v12 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 542
    const/16 v11, 10
    invoke-virtual { v10, v11 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 543
    const/4 v11, 1
    invoke-virtual { v10, v11, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 544
    const/high16 v11, 0x41a00000
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v11
    iput v11, v10, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 545
    invoke-virtual { v3, v9, v10 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 546
    iget-object v10, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->thumbs:Ljava/util/HashMap;
    iget-object v11, p1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v10, v11, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 547
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStore;->thumbs:Ljava/util/HashMap;
    iget-object v10, p1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v10 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Bitmap;
  .line 548
    if-eqz v0, :L0
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v10
    if-eqz v10, :L0
  .line 549
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->thumb(Lcom/techno/technoui/themes/common/recents/RcItem;Landroid/graphics/Bitmap;)V
  :L0
  .line 552
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 553
    invoke-virtual { v0, v7 }, Landroid/view/View;->setId(I)V
  .line 554
    const v10, -1711276033
    invoke-virtual { v0, v10 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 555
    new-instance v10, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v11, 0x42b00000
    invoke-static { v11 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v11
    const/high16 v12, 0x3f800000
    invoke-static { v12 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v12
    invoke-direct { v10, v11, v12 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 556
    const/16 v11, 9
    invoke-virtual { v10, v11 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 557
    const/4 v11, 0
    invoke-virtual { v10, v11, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 558
    const/4 v5, 3
    invoke-virtual { v10, v5, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 559
    const/high16 v5, 0x40400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v5
    iput v5, v10, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 560
    const/high16 v5, 0x40400000
    invoke-static { v5 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v5
    iput v5, v10, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 561
    invoke-virtual { v3, v0, v10 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 563
    new-instance v5, Landroid/widget/ImageView;
    invoke-direct { v5, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 564
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setId(I)V
  .line 565
    iget-object v6, p1, Lcom/techno/technoui/themes/common/recents/RcItem;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 566
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 567
    const/4 v6, 1
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V
  .line 568
    const/high16 v6, 0x42400000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v6
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setMaxWidth(I)V
  .line 569
    const/high16 v6, 0x42400000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v6
    invoke-virtual { v5, v6 }, Landroid/widget/ImageView;->setMaxHeight(I)V
  .line 570
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v10, -2
    const/4 v11, -2
    invoke-direct { v6, v10, v11 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 571
    const/4 v10, 1
    invoke-virtual { v6, v10, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 572
    const/high16 v4, 0x41000000
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v4
    iput v4, v6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 573
    invoke-virtual { v3, v5, v6 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 575
    new-instance v4, Landroid/widget/TextView;
    invoke-direct { v4, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 576
    const/4 v1, 1
    const/high16 v6, 0x41600000
    invoke-virtual { v4, v1, v6 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 577
    const/4 v1, -1
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 578
    const/4 v1, 1
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 579
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v6, 0x42b00000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v6
    const/4 v10, -2
    invoke-direct { v1, v6, v10 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 580
    const/16 v6, 9
    invoke-virtual { v1, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 581
    const/4 v6, 3
    invoke-virtual { v1, v6, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 582
    const/high16 v6, 0x40400000
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v6
    iput v6, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 583
    invoke-virtual { v3, v4, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 585
    const/4 v1, 3
    new-array v1, v1, [Landroid/view/View;
    const/4 v3, 0
    aput-object v5, v1, v3
    const/4 v3, 1
    aput-object v8, v1, v3
    const/4 v3, 2
    aput-object v0, v1, v3
    invoke-virtual { v2, v1 }, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V
  .line 586
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    invoke-direct { v0, p0, v2, v9, p1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;-><init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;Landroid/view/View;Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;)V
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 587
    return-object v2
.end method

.method public thumb(Lcom/techno/technoui/themes/common/recents/RcItem;Landroid/graphics/Bitmap;)V
  .registers 8
  .prologue
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->thumbs:Ljava/util/HashMap;
    iget-object v1, p1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 487
    if-nez v0, :L1
  :L0
  .line 500
    return-void
  :L1
  .line 490
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 491
    sget-object v1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 492
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 493
    const/high16 v1, 0x43240000
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v1
  .line 494
    const/high16 v2, 0x43110000
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->dp(F)I
    move-result v2
  .line 495
    int-to-float v3, v1
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v3, v4
    int-to-float v2, v2
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v2, v4
    invoke-static { v3, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 496
    new-instance v3, Landroid/graphics/Matrix;
    invoke-direct { v3 }, Landroid/graphics/Matrix;-><init>()V
  .line 497
    invoke-virtual { v3, v2, v2 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 498
    int-to-float v1, v1
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v2, v4
    sub-float/2addr v1, v2
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { v3, v1, v2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 499
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
    goto :L0
.end method
