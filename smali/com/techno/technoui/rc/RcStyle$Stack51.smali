.class final Lcom/techno/technoui/rc/RcStyle$Stack51;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/rc/RcStyle$Panel;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/rc/RcStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Stack51"
.end annotation

.field final H:I

.field final W:I

.field final barH:I

.field betweenOff:F

.field final cards:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/rc/RcStyle$Card;",
      ">;"
    }
  .end annotation
.end field

.field downCard:Lcom/techno/technoui/rc/RcStyle$Card;

.field downX:F

.field downY:F

.field dragging:Z

.field final empty:Landroid/widget/TextView;

.field flingAnim:Landroid/animation/ValueAnimator;

.field frontP:F

.field lastY:F

.field maxP:F

.field minP:F

.field scroll:F

.field final stackRect:Landroid/graphics/Rect;

.field swipeCard:Z

.field swipeStartTx:F

.field final taskRect:Landroid/graphics/Rect;

.field final visible:Landroid/graphics/Rect;

.field vt:Landroid/view/VelocityTracker;

.method constructor <init>(Landroid/content/Context;IILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "II",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/rc/RcItem;",
      ">;)V"
    }
  .end annotation
  .registers 13
  .prologue
    const/high16 v3, 0x41800000
    const/4 v7, -1
    const/4 v6, 0
  .line 860
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 845
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
  .line 846
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
  .line 847
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
  .line 848
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
  .line 861
    iput p2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->W:I
  .line 862
    iput p3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->H:I
  .line 863
    invoke-static { }, Lcom/techno/technoui/rc/RcStyle;->initCurve()V
  .line 864
    const/high16 v0, 0x42600000
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->barH:I
  .line 865
    const/high16 v0, 0x99000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->setBackgroundColor(I)V
  .line 866
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->setClipChildren(Z)V
  .line 867
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->setClipToPadding(Z)V
  .line 868
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
  .line 869
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    const-string v1, "Your recent screens appear here"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 870
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    const/4 v1, 2
    invoke-virtual { v0, v1, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 871
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 872
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 873
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    const-string v1, "sans-serif"
    invoke-static { v1, v6 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 874
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    const/high16 v1, 0x80000000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 875
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 876
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->W:I
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->H:I
    invoke-virtual { v0, v6, v6, v1, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 877
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
  .line 878
    const v0, 1023968522
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    invoke-virtual { v1 }, Landroid/graphics/Rect;->width()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
  .line 879
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    invoke-static { v3 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v2
    invoke-virtual { v1, v0, v2 }, Landroid/graphics/Rect;->inset(II)V
  .line 880
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
  .line 881
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    iget-object v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->left:I
    add-int/2addr v4, v0
    iget-object v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->top:I
    add-int/2addr v0, v5
    invoke-virtual { v1, v2, v3, v4, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 882
    const/high16 v0, 0x3f000000
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    invoke-virtual { v1 }, Landroid/graphics/Rect;->height()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->betweenOff:F
  .line 884
    invoke-interface { p4 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L1
  .line 885
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-interface { p4, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcItem;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->makeCard(Landroid/content/Context;Lcom/techno/technoui/rc/RcItem;)Lcom/techno/technoui/rc/RcStyle$Card;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 884
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L1
  .line 887
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcStyle$Card;
  .line 888
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->width()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    invoke-virtual { v4 }, Landroid/graphics/Rect;->height()I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 889
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->left:I
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 890
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 891
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L2
  :L3
  .line 893
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 894
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->computeRange()V
  .line 895
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->initialScroll()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 896
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->update(Z)V
  .line 897
    return-void
.end method

.method animateScroll(F)V
  .registers 6
  .prologue
  .line 1271
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 1273
    sub-float v1, p1, v0
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    const v2, 973279855
    cmpg-float v1, v1, v2
    if-gez v1, :L1
  .line 1274
    iput p1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 1275
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->update(Z)V
  :L0
  .line 1289
    return-void
  :L1
  .line 1278
    const/4 v1, 2
    new-array v1, v1, [F
    fill-array-data v1, :L2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
  .line 1279
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 225
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1280
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v3, 0x3fc00000
    invoke-direct { v2, v3 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1281
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
    new-instance v2, Lcom/techno/technoui/rc/RcStyle$Stack51$5;
    invoke-direct { v2, p0, v0, p1 }, Lcom/techno/technoui/rc/RcStyle$Stack51$5;-><init>(Lcom/techno/technoui/rc/RcStyle$Stack51;FF)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 1288
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
  .line 1278
  :L2
  .array-data 4
    0x0
    0x3f800000
  .end array-data
.end method

.method cardAt(FF)Lcom/techno/technoui/rc/RcStyle$Card;
  .registers 11
  .prologue
    const/high16 v7, 0x40000000
  .line 1139
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L4
  .line 1140
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcStyle$Card;
  .line 1141
    iget-boolean v2, v0, Lcom/techno/technoui/rc/RcStyle$Card;->vis:Z
    if-eqz v2, :L1
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getAlpha()F
    move-result v2
    const/high16 v3, 0x3f000000
    cmpg-float v2, v2, v3
    if-gez v2, :L2
  :L1
  .line 1139
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 1144
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getLeft()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v3, v7
    add-float/2addr v2, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getTranslationX()F
    move-result v3
    add-float/2addr v2, v3
  .line 1145
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getTop()I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getHeight()I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v4, v7
    add-float/2addr v3, v4
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getTranslationY()F
    move-result v4
    add-float/2addr v3, v4
  .line 1146
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getWidth()I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getScaleX()F
    move-result v5
    mul-float/2addr v4, v5
    div-float/2addr v4, v7
  .line 1147
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getHeight()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->getScaleY()F
    move-result v6
    mul-float/2addr v5, v6
    div-float/2addr v5, v7
  .line 1148
    sub-float v6, v2, v4
    cmpl-float v6, p1, v6
    if-ltz v6, :L1
    add-float/2addr v2, v4
    cmpg-float v2, p1, v2
    if-gtz v2, :L1
    sub-float v2, v3, v5
    cmpl-float v2, p2, v2
    if-ltz v2, :L1
    add-float v2, v3, v5
    cmpg-float v2, p2, v2
    if-gtz v2, :L1
  :L3
  .line 1152
    return-object v0
  :L4
    const/4 v0, 0
    goto :L3
.end method

.method computeRange()V
  .registers 9
  .prologue
    const/4 v2, 0
  .line 941
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 942
    if-nez v4, :L1
  .line 943
    iput v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    iput v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->minP:F
  :L0
  .line 961
    return-void
  :L1
  .line 946
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
  .line 947
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v1
  .line 948
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    iget v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->betweenOff:F
    float-to-int v5, v5
    sub-int/2addr v3, v5
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v3
    sub-float v5, v1, v3
  .line 949
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    sub-int v0, v3, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v0
    sub-float v6, v1, v0
  .line 950
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    iget-object v7, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->stackRect:Landroid/graphics/Rect;
    iget v7, v7, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v3, v7
    sub-int/2addr v0, v3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v0
    sub-float v7, v1, v0
  .line 951
    const/high16 v1, 0x3f000000
  .line 952
    const/4 v0, 0
    move v3, v0
  :L2
    if-ge v3, v4, :L4
  .line 953
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcStyle$Card;
    iput v1, v0, Lcom/techno/technoui/rc/RcStyle$Card;->p:F
  .line 954
    add-int/lit8 v0, v4, -1
    if-ge v3, v0, :L7
  .line 955
    add-float v0, v1, v5
  :L3
  .line 952
    add-int/lit8 v3, v3, 1
    move v1, v0
    goto :L2
  :L4
  .line 958
    const/high16 v0, 0x3f800000
    sub-float/2addr v0, v6
    sub-float/2addr v0, v7
    sub-float v0, v1, v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
  .line 959
    const/4 v0, 1
    if-ne v4, v0, :L6
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  :L5
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->minP:F
  .line 960
    iput v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->frontP:F
    goto :L0
  :L6
    move v0, v2
  .line 959
    goto :L5
  :L7
    move v0, v1
    goto :L3
.end method

.method curveY(F)I
  .registers 8
  .prologue
    const/4 v0, 0
  .line 901
    cmpg-float v1, p1, v0
    if-ltz v1, :L0
    const/high16 v1, 0x3f800000
    cmpl-float v1, p1, v1
    if-lez v1, :L2
  :L0
  .line 902
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    invoke-virtual { v1 }, Landroid/graphics/Rect;->height()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, p1
    float-to-int v1, v1
    add-int/2addr v0, v1
  :L1
  .line 912
    return v0
  :L2
  .line 904
    const/high16 v1, 0x437a0000
    mul-float/2addr v1, p1
  .line 905
    float-to-double v2, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-int v2, v2
  .line 906
    float-to-double v4, v1
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v3, v4
  .line 908
    const/16 v4, 250
    if-ge v2, v4, :L3
    if-eq v3, v2, :L3
  .line 909
    int-to-float v0, v2
    sub-float v0, v1, v0
    sub-int v1, v3, v2
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 910
    sget-object v1, Lcom/techno/technoui/rc/RcStyle;->xp:[F
    aget v1, v1, v3
    sget-object v3, Lcom/techno/technoui/rc/RcStyle;->xp:[F
    aget v3, v3, v2
    sub-float/2addr v1, v3
    mul-float/2addr v0, v1
  :L3
  .line 912
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    sget-object v3, Lcom/techno/technoui/rc/RcStyle;->xp:[F
    aget v2, v3, v2
    add-float/2addr v0, v2
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v0, v2
    float-to-int v0, v0
    add-int/2addr v0, v1
    goto :L1
.end method

.method public enter()V
  .registers 11
  .prologue
    const-wide/16 v8, 225
    const/high16 v7, 0x3f800000
    const/4 v6, 0
  .line 1101
    const/4 v1, 0
  .line 1102
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v2, v0
  :L0
    if-ltz v2, :L3
  .line 1103
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcStyle$Card;
  .line 1104
    iget-boolean v3, v0, Lcom/techno/technoui/rc/RcStyle$Card;->vis:Z
    if-nez v3, :L2
    move v0, v1
  :L1
  .line 1102
    add-int/lit8 v2, v2, -1
    move v1, v0
    goto :L0
  :L2
  .line 1107
    iget v3, v0, Lcom/techno/technoui/rc/RcStyle$Card;->tY:F
  .line 1108
    const/high16 v4, 0x42c00000
    invoke-static { v4 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v4
    int-to-float v4, v4
    add-float/2addr v4, v3
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/rc/RcStyle$Card;->setTranslationY(F)V
  .line 1109
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/rc/RcStyle$Card;->setAlpha(F)V
  .line 1110
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    mul-int/lit8 v3, v1, 12
    int-to-long v4, v3
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v4, 0x3fc00000
    invoke-direct { v3, v4 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 1111
    invoke-virtual { v0, v3 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 1112
    add-int/lit8 v0, v1, 1
    goto :L1
  :L3
  .line 1114
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 1115
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 1116
    return-void
.end method

.method initialScroll()F
  .registers 4
  .prologue
  .line 966
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->frontP:F
    const v1, 1062417203
    sub-float/2addr v0, v1
  .line 967
    iget v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    const/4 v2, 0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
.end method

.method makeCard(Landroid/content/Context;Lcom/techno/technoui/rc/RcItem;)Lcom/techno/technoui/rc/RcStyle$Card;
  .registers 13
  .prologue
  .line 1012
    new-instance v1, Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-direct { v1, p1 }, Lcom/techno/technoui/rc/RcStyle$Card;-><init>(Landroid/content/Context;)V
  .line 1013
    iput-object p2, v1, Lcom/techno/technoui/rc/RcStyle$Card;->item:Lcom/techno/technoui/rc/RcItem;
  .line 1014
    const/4 v0, -1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->setBackgroundColor(I)V
  .line 1015
    const/4 v0, 1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->setClipChildren(Z)V
  .line 1016
    const/high16 v0, 0x40000000
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v0
  .line 1017
    new-instance v2, Lcom/techno/technoui/rc/RcStyle$Stack51$1;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51$1;-><init>(Lcom/techno/technoui/rc/RcStyle$Stack51;I)V
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/rc/RcStyle$Card;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 1023
    const/4 v0, 1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->setClipToOutline(Z)V
  .line 1024
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 1025
    sget-object v2, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 1026
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -1
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/rc/RcStyle$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1027
    iput-object v0, v1, Lcom/techno/technoui/rc/RcStyle$Card;->thumb:Landroid/widget/ImageView;
  .line 1028
    iget-object v0, p2, Lcom/techno/technoui/rc/RcItem;->pkg:Ljava/lang/String;
    invoke-static { p1, v0 }, Lcom/techno/technoui/rc/RcStyle;->primaryColor(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
  .line 1029
    invoke-static { v2 }, Lcom/techno/technoui/rc/RcStyle;->lightText(I)Z
    move-result v3
  .line 1030
    if-eqz v3, :L3
    const v0, -1118482
  :L0
  .line 1031
    new-instance v4, Landroid/widget/FrameLayout;
    invoke-direct { v4, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 1032
    invoke-virtual { v4, v2 }, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
  .line 1033
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct { v2, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 1034
    iget-object v5, p2, Lcom/techno/technoui/rc/RcItem;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2, v5 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 1035
    const/high16 v5, 0x41000000
    invoke-static { v5 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v5
    const/high16 v6, 0x41000000
    invoke-static { v6 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v6
    const/high16 v7, 0x41000000
    invoke-static { v7 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v7
    const/high16 v8, 0x41000000
    invoke-static { v8 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v8
    invoke-virtual { v2, v5, v6, v7, v8 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 1036
    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v2, v5 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 1037
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v6, 0x42400000
    invoke-static { v6 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v6
    const/high16 v7, 0x42400000
    invoke-static { v7 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v7
    invoke-direct { v5, v6, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 1038
    const/16 v6, 19
    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 1039
    const/high16 v6, 0x41000000
    invoke-static { v6 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v6
    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 1040
    invoke-virtual { v4, v2, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1041
    new-instance v5, Landroid/widget/TextView;
    invoke-direct { v5, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 1042
    iget-object v6, p2, Lcom/techno/technoui/rc/RcItem;->label:Ljava/lang/CharSequence;
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 1043
    const/4 v6, 2
    const/high16 v7, 0x41800000
    invoke-virtual { v5, v6, v7 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 1044
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 1045
    const-string v0, "sans-serif-medium"
    const/4 v6, 0
    invoke-static { v0, v6 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 1046
    const/4 v0, 1
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 1047
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 1048
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v6, -1
    const/4 v7, -2
    invoke-direct { v0, v6, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 1049
    const/16 v6, 19
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 1050
    const/high16 v6, 0x42800000
    invoke-static { v6 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v6
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 1051
    const/high16 v6, 0x42800000
    invoke-static { v6 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v6
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 1052
    invoke-virtual { v4, v5, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1053
    new-instance v6, Landroid/widget/ImageView;
    invoke-direct { v6, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 1054
    const/high16 v0, 0x41400000
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v0
    const/high16 v7, 0x41400000
    invoke-static { v7 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v7
    const/high16 v8, 0x41400000
    invoke-static { v8 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v8
    const/high16 v9, 0x41400000
    invoke-static { v9 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v9
    invoke-virtual { v6, v0, v7, v8, v9 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 1055
    new-instance v7, Lcom/techno/technoui/rc/RcStyle$XDraw;
    if-eqz v3, :L4
    const v0, -1118482
  :L1
    invoke-direct { v7, v0 }, Lcom/techno/technoui/rc/RcStyle$XDraw;-><init>(I)V
    invoke-virtual { v6, v7 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 1056
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v3, 0x42400000
    invoke-static { v3 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v3
    const/high16 v7, 0x42400000
    invoke-static { v7 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v7
    invoke-direct { v0, v3, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 1057
    const/16 v3, 21
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 1058
    const/high16 v3, 0x40800000
    invoke-static { v3 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v3
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 1059
    invoke-virtual { v4, v6, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1060
    new-instance v0, Lcom/techno/technoui/rc/RcStyle$Stack51$2;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/rc/RcStyle$Stack51$2;-><init>(Lcom/techno/technoui/rc/RcStyle$Stack51;Lcom/techno/technoui/rc/RcStyle$Card;)V
    invoke-virtual { v6, v0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 1066
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -1
    iget v7, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->barH:I
    invoke-direct { v0, v3, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 1067
    const/16 v3, 48
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 1068
    invoke-virtual { v1, v4, v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1069
    iput-object v4, v1, Lcom/techno/technoui/rc/RcStyle$Card;->header:Landroid/view/View;
  .line 1070
    iput-object v5, v1, Lcom/techno/technoui/rc/RcStyle$Card;->title:Landroid/widget/TextView;
  .line 1071
    iput-object v2, v1, Lcom/techno/technoui/rc/RcStyle$Card;->iconV:Landroid/widget/ImageView;
  .line 1072
    iput-object v6, v1, Lcom/techno/technoui/rc/RcStyle$Card;->dismissV:Landroid/widget/ImageView;
  .line 1073
    sget-object v0, Lcom/techno/technoui/rc/RcStore;->thumbs:Ljava/util/HashMap;
    iget-object v2, p2, Lcom/techno/technoui/rc/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Bitmap;
  .line 1074
    if-eqz v0, :L2
    invoke-static { p1 }, Lcom/techno/technoui/rc/Rc;->root(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L2
  .line 1075
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->setThumb(Lcom/techno/technoui/rc/RcStyle$Card;Landroid/graphics/Bitmap;)V
  :L2
  .line 1077
    return-object v1
  :L3
  .line 1030
    const/high16 v0, 0xcc000000
    goto/16 :L0
  :L4
  .line 1055
    const/high16 v0, 0x99000000
    goto :L1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 1160
    const/4 v0, 0
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 13
  .prologue
    const/4 v10, 0
    const/high16 v9, 0x3f800000
    const/4 v8, 0
    const/4 v2, 0
    const/4 v1, 1
  .line 1165
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    int-to-float v0, v0
  .line 1166
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
    if-nez v3, :L0
  .line 1167
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
  :L0
  .line 1169
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v3, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 1170
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    packed-switch v3, :L24
  :L1
  .line 1248
    return v1
  :L2
  .line 1172
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L3
  .line 1173
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->flingAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
  .line 1175
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downX:F
  .line 1176
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downY:F
  .line 1177
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downY:F
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->lastY:F
  .line 1178
    iput-boolean v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->dragging:Z
  .line 1179
    iput-boolean v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->swipeCard:Z
  .line 1180
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downX:F
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downY:F
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->cardAt(FF)Lcom/techno/technoui/rc/RcStyle$Card;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
  .line 1181
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downY:F
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v2 }, Lcom/techno/technoui/rc/RcStyle$Card;->getTop()I
    move-result v2
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    iget v3, v3, Lcom/techno/technoui/rc/RcStyle$Card;->tY:F
    add-float/2addr v2, v3
    sub-float/2addr v0, v2
    cmpg-float v0, v0, v8
    if-gez v0, :L1
    goto :L1
  :L4
  .line 1186
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downX:F
    sub-float/2addr v3, v4
  .line 1187
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    iget v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downY:F
    sub-float/2addr v4, v5
  .line 1188
    iget-boolean v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->dragging:Z
    if-nez v5, :L5
    iget-boolean v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->swipeCard:Z
    if-nez v5, :L5
  .line 1189
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v5, v5, v0
    if-lez v5, :L6
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    cmpl-float v5, v5, v6
    if-lez v5, :L6
    iget-object v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    if-eqz v5, :L6
  .line 1190
    iput-boolean v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->swipeCard:Z
  :L5
  .line 1196
    iget-boolean v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->swipeCard:Z
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    if-eqz v0, :L7
  .line 1197
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/rc/RcStyle$Card;->setTranslationX(F)V
  .line 1198
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const v3, 1060320051
    iget-object v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v4 }, Lcom/techno/technoui/rc/RcStyle$Card;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v3, v4
    div-float/2addr v2, v3
    sub-float v2, v9, v2
    invoke-static { v8, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/rc/RcStyle$Card;->setAlpha(F)V
    goto/16 :L1
  :L6
  .line 1191
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpl-float v0, v4, v0
    if-lez v0, :L5
  .line 1192
    iput-boolean v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->dragging:Z
  .line 1193
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->lastY:F
    goto :L5
  :L7
  .line 1199
    iget-boolean v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->dragging:Z
    if-eqz v0, :L1
  .line 1200
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->lastY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    float-to-int v3, v3
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v3
    sub-float v3, v0, v3
  .line 1201
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->lastY:F
  .line 1202
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
    add-float/2addr v0, v3
  .line 1203
    iget v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->minP:F
    cmpg-float v4, v0, v4
    if-ltz v4, :L8
    iget v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    cmpl-float v4, v0, v4
    if-lez v4, :L9
  :L8
  .line 1204
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
    const/high16 v4, 0x40400000
    div-float/2addr v3, v4
    add-float/2addr v0, v3
  :L9
  .line 1206
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 1207
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->update(Z)V
    goto/16 :L1
  :L10
  .line 1213
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
    const/16 v3, 1000
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-static { v4 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { v0, v3, v4 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 1214
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v3
  .line 1215
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v4
  .line 1216
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 1217
    iput-object v10, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->vt:Landroid/view/VelocityTracker;
  .line 1218
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-ne v0, v1, :L16
    move v0, v1
  :L11
  .line 1219
    iget-boolean v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->swipeCard:Z
    if-eqz v5, :L19
    iget-object v5, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    if-eqz v5, :L19
  .line 1220
    iget-object v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v3 }, Lcom/techno/technoui/rc/RcStyle$Card;->getTranslationX()F
    move-result v3
  .line 1221
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    const/high16 v6, 0x3f000000
    iget-object v7, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v7 }, Lcom/techno/technoui/rc/RcStyle$Card;->getWidth()I
    move-result v7
    int-to-float v7, v7
    mul-float/2addr v6, v7
    cmpl-float v5, v5, v6
    if-gtz v5, :L12
  .line 1222
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-static { v6 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v6
    mul-int/lit8 v6, v6, 4
    int-to-float v6, v6
    cmpl-float v5, v5, v6
    if-lez v5, :L13
  .line 1223
    invoke-static { v4 }, Ljava/lang/Math;->signum(F)F
    move-result v4
    invoke-static { v3 }, Ljava/lang/Math;->signum(F)F
    move-result v5
    cmpl-float v4, v4, v5
    if-nez v4, :L13
  :L12
    move v2, v1
  :L13
  .line 1224
    if-eqz v0, :L18
    if-eqz v2, :L18
  .line 1225
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    cmpl-float v0, v3, v8
    if-lez v0, :L17
    move v0, v1
  :L14
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->removeCardSwiped(Lcom/techno/technoui/rc/RcStyle$Card;I)V
  :L15
  .line 1244
    iput-object v10, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    goto/16 :L1
  :L16
    move v0, v2
  .line 1218
    goto :L11
  :L17
  .line 1225
    const/4 v0, -1
    goto :L14
  :L18
  .line 1227
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v9 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto :L15
  :L19
  .line 1229
    iget-boolean v4, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->dragging:Z
    if-eqz v4, :L21
  .line 1230
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 1231
    if-eqz v0, :L23
  .line 1232
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->H:I
    div-int/lit8 v0, v0, 2
  .line 1233
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v4
    const/high16 v5, 0x3e800000
    mul-float/2addr v3, v5
    float-to-int v3, v3
    add-int/2addr v0, v3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->yToP(I)F
    move-result v0
    sub-float v0, v4, v0
    add-float/2addr v0, v2
  :L20
  .line 1235
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->minP:F
    iget v3, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 1236
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->animateScroll(F)V
    goto :L15
  :L21
  .line 1237
    if-eqz v0, :L15
  .line 1238
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    if-eqz v0, :L22
  .line 1239
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->downCard:Lcom/techno/technoui/rc/RcStyle$Card;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$Card;->item:Lcom/techno/technoui/rc/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->launch(Lcom/techno/technoui/rc/RcItem;)V
    goto :L15
  :L22
  .line 1241
    invoke-static { v2 }, Lcom/techno/technoui/rc/RcStyle;->hide(Z)V
    goto :L15
  :L23
    move v0, v2
    goto :L20
  .line 1170
  :L24
  .packed-switch 0
    :L2
    :L10
    :L4
    :L10
  .end packed-switch
.end method

.method removeCard(Lcom/techno/technoui/rc/RcStyle$Card;I)V
  .registers 7
  .prologue
  .line 1119
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1136
    return-void
  :L1
  .line 1122
    iget-object v0, p1, Lcom/techno/technoui/rc/RcStyle$Card;->item:Lcom/techno/technoui/rc/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->remove(Lcom/techno/technoui/rc/RcItem;)V
  .line 1123
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I
  .line 1124
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 1125
    invoke-virtual { p1 }, Lcom/techno/technoui/rc/RcStyle$Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x42c80000
    invoke-static { v1 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v1
    mul-int/2addr v1, p2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
  .line 1126
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/rc/RcStyle$Stack51$3;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/rc/RcStyle$Stack51$3;-><init>(Lcom/techno/technoui/rc/RcStyle$Stack51;Lcom/techno/technoui/rc/RcStyle$Card;)V
  .line 1127
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 1133
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->computeRange()V
  .line 1134
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->minP:F
    iget v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 1135
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->update(Z)V
    goto :L0
.end method

.method removeCardSwiped(Lcom/techno/technoui/rc/RcStyle$Card;I)V
  .registers 7
  .prologue
  .line 1253
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1268
    return-void
  :L1
  .line 1256
    iget-object v0, p1, Lcom/techno/technoui/rc/RcStyle$Card;->item:Lcom/techno/technoui/rc/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStyle;->remove(Lcom/techno/technoui/rc/RcItem;)V
  .line 1257
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 1258
    invoke-virtual { p1 }, Lcom/techno/technoui/rc/RcStyle$Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/techno/technoui/rc/RcStyle$Card;->getWidth()I
    move-result v1
    mul-int/2addr v1, p2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/rc/RcStyle$Stack51$4;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/rc/RcStyle$Stack51$4;-><init>(Lcom/techno/technoui/rc/RcStyle$Stack51;Lcom/techno/technoui/rc/RcStyle$Card;)V
  .line 1259
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 1265
    invoke-virtual { p0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->computeRange()V
  .line 1266
    iget v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->minP:F
    iget v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
    iget v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->maxP:F
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
  .line 1267
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->update(Z)V
    goto :L0
.end method

.method scaleAt(F)F
  .registers 5
  .prologue
    const/high16 v1, 0x3f800000
    const v0, 1061997773
  .line 931
    const/4 v2, 0
    cmpg-float v2, p1, v2
    if-gez v2, :L1
  :L0
  .line 937
    return v0
  :L1
  .line 934
    cmpl-float v2, p1, v1
    if-lez v2, :L2
    move v0, v1
  .line 935
    goto :L0
  :L2
  .line 937
    const v1, 1045220556
    mul-float/2addr v1, p1
    add-float/2addr v0, v1
    goto :L0
.end method

.method setThumb(Lcom/techno/technoui/rc/RcStyle$Card;Landroid/graphics/Bitmap;)V
  .registers 5
  .prologue
  .line 1081
    iget-object v0, p1, Lcom/techno/technoui/rc/RcStyle$Card;->thumb:Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 1082
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
  .line 1083
    int-to-float v0, v0
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 1084
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
  .line 1085
    invoke-virtual { v1, v0, v0 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 1086
    iget-object v0, p1, Lcom/techno/technoui/rc/RcStyle$Card;->thumb:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
  .line 1087
    return-void
.end method

.method public thumb(Lcom/techno/technoui/rc/RcItem;Landroid/graphics/Bitmap;)V
  .registers 6
  .prologue
  .line 1091
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcStyle$Card;
  .line 1092
    iget-object v2, v0, Lcom/techno/technoui/rc/RcStyle$Card;->item:Lcom/techno/technoui/rc/RcItem;
    if-ne v2, p1, :L0
  .line 1093
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->setThumb(Lcom/techno/technoui/rc/RcStyle$Card;Landroid/graphics/Bitmap;)V
    goto :L0
  :L1
  .line 1096
    return-void
.end method

.method update(Z)V
  .registers 15
  .prologue
  .line 971
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 972
    const/4 v0, 1
    new-array v5, v0, [F
    const/4 v0, 0
    const/high16 v1, 0x7fc00000
    aput v1, v5, v0
  .line 973
    const/4 v1, 0
  .line 974
    add-int/lit8 v0, v4, -1
    move v2, v0
    move v3, v1
  :L0
    if-ltz v2, :L7
  .line 975
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->cards:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcStyle$Card;
  .line 976
    iget v1, v0, Lcom/techno/technoui/rc/RcStyle$Card;->p:F
    iget v6, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->scroll:F
    sub-float v6, v1, v6
  .line 977
    const/4 v1, 0
    const/high16 v7, 0x3f800000
    invoke-static { v6, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v7
    invoke-static { v1, v7 }, Ljava/lang/Math;->max(FF)F
    move-result v7
  .line 978
    const/4 v1, 1
  .line 979
    const/high16 v8, 0x3f800000
    cmpl-float v8, v6, v8
    if-lez v8, :L3
  .line 980
    const/4 v1, 0
  :L1
  .line 984
    const/4 v3, 0
    aput v6, v5, v3
  .line 985
    const/4 v3, 1
  .line 986
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->scaleAt(F)F
    move-result v6
  .line 987
    const/high16 v8, 0x3f800000
    sub-float/2addr v8, v6
    iget-object v9, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->taskRect:Landroid/graphics/Rect;
    invoke-virtual { v9 }, Landroid/graphics/Rect;->height()I
    move-result v9
    int-to-float v9, v9
    mul-float/2addr v8, v9
    const/high16 v9, 0x40000000
    div-float/2addr v8, v9
    float-to-int v8, v8
  .line 988
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->curveY(F)I
    move-result v9
    iget-object v10, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v10, v10, Landroid/graphics/Rect;->top:I
    sub-int/2addr v9, v10
    sub-int v8, v9, v8
    int-to-float v8, v8
  .line 989
    const/high16 v9, 0x41a00000
    invoke-static { v9 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v9
    int-to-float v9, v9
    const/high16 v10, 0x41a00000
    invoke-static { v10 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v10
    int-to-float v10, v10
    const/high16 v11, 0x42a00000
    invoke-static { v11 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v11
    const/high16 v12, 0x41a00000
    invoke-static { v12 }, Lcom/techno/technoui/rc/RcStyle;->dp(F)I
    move-result v12
    sub-int/2addr v11, v12
    int-to-float v11, v11
    mul-float/2addr v7, v11
    add-float/2addr v7, v10
    invoke-static { v9, v7 }, Ljava/lang/Math;->max(FF)F
    move-result v7
  .line 990
    iput v6, v0, Lcom/techno/technoui/rc/RcStyle$Card;->tScale:F
  .line 991
    iput v8, v0, Lcom/techno/technoui/rc/RcStyle$Card;->tY:F
  .line 992
    iput-boolean v1, v0, Lcom/techno/technoui/rc/RcStyle$Card;->vis:Z
  .line 993
    if-nez v1, :L4
  .line 994
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/rc/RcStyle$Card;->setVisibility(I)V
  :L2
  .line 974
    add-int/lit8 v0, v2, -1
    move v2, v0
    goto :L0
  :L3
  .line 981
    const/4 v8, 0
    cmpg-float v8, v6, v8
    if-gez v8, :L1
    if-eqz v3, :L1
    const/4 v3, 0
    aget v3, v5, v3
    const/4 v8, 0
    cmpg-float v3, v3, v8
    if-gtz v3, :L1
  .line 982
    const/4 v1, 0
    goto :L1
  :L4
  .line 997
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/rc/RcStyle$Card;->setVisibility(I)V
  .line 998
    if-eqz p1, :L6
  .line 999
    invoke-virtual { v0 }, Lcom/techno/technoui/rc/RcStyle$Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v8 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v6 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v6 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const-wide/16 v8, 250
    invoke-virtual { v1, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    new-instance v6, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v8, 0x3fc00000
    invoke-direct { v6, v8 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 1000
    invoke-virtual { v1, v6 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  :L5
  .line 1006
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/rc/RcStyle$Card;->setTranslationZ(F)V
    goto :L2
  :L6
  .line 1002
    invoke-virtual { v0, v8 }, Lcom/techno/technoui/rc/RcStyle$Card;->setTranslationY(F)V
  .line 1003
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/rc/RcStyle$Card;->setScaleX(F)V
  .line 1004
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/rc/RcStyle$Card;->setScaleY(F)V
    goto :L5
  :L7
  .line 1008
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->empty:Landroid/widget/TextView;
    if-nez v4, :L9
    const/4 v0, 0
  :L8
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 1009
    return-void
  :L9
  .line 1008
    const/16 v0, 8
    goto :L8
.end method

.method yToP(I)F
  .registers 8
  .prologue
    const/4 v0, 0
  .line 916
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    sub-int v1, p1, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51;->visible:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
  .line 917
    cmpg-float v2, v1, v0
    if-ltz v2, :L0
    const/high16 v2, 0x3f800000
    cmpl-float v2, v1, v2
    if-lez v2, :L2
  :L0
    move v0, v1
  :L1
  .line 927
    return v0
  :L2
  .line 920
    const/high16 v2, 0x437a0000
    mul-float/2addr v1, v2
  .line 921
    float-to-double v2, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-int v2, v2
  .line 922
    float-to-double v4, v1
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v3, v4
  .line 924
    const/16 v4, 250
    if-ge v2, v4, :L3
    if-eq v3, v2, :L3
  .line 925
    sget-object v0, Lcom/techno/technoui/rc/RcStyle;->px:[F
    aget v0, v0, v3
    sget-object v4, Lcom/techno/technoui/rc/RcStyle;->px:[F
    aget v4, v4, v2
    sub-float/2addr v0, v4
    int-to-float v4, v2
    sub-float/2addr v1, v4
    sub-int/2addr v3, v2
    int-to-float v3, v3
    div-float/2addr v1, v3
    mul-float/2addr v0, v1
  :L3
  .line 927
    sget-object v1, Lcom/techno/technoui/rc/RcStyle;->px:[F
    aget v1, v1, v2
    add-float/2addr v0, v1
    goto :L1
.end method
