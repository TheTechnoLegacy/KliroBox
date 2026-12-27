.class public final Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
.source "SignalTileView.java"

.field private final static DEFAULT_DURATION:J

.field private final static SHORT_DURATION:J

.field private mIconFrame:Landroid/widget/FrameLayout;

.field private mIn:Landroid/widget/ImageView;

.field private mOut:Landroid/widget/ImageView;

.field private mOverlay:Landroid/widget/ImageView;

.field private mSignal:Landroid/widget/ImageView;

.field private mWideOverlayIconStartPadding:I

.method static constructor <clinit>()V
  .registers 4
  .prologue
  .line 31
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getDuration()J
    move-result-wide v0
    sput-wide v0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->DEFAULT_DURATION:J
  .line 32
    sget-wide v0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->DEFAULT_DURATION:J
    const-wide/16 v2, 3
    div-long/2addr v0, v2
    sput-wide v0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->SHORT_DURATION:J
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 43
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;-><init>(Landroid/content/Context;)V
  .line 45
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_signal_in:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->addTrafficView(I)Landroid/widget/ImageView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIn:Landroid/widget/ImageView;
  .line 46
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->ic_qs_signal_out:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->addTrafficView(I)Landroid/widget/ImageView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOut:Landroid/widget/ImageView;
  .line 48
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->wide_type_icon_start_padding_qs:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mWideOverlayIconStartPadding:I
  .line 50
    return-void
.end method

.method private addTrafficView(I)Landroid/widget/ImageView;
  .registers 4
  .prologue
  .line 53
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 54
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 55
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 56
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->addView(Landroid/view/View;)V
  .line 57
    return-object v0
.end method

.method private layoutIndicator(Landroid/view/View;)V
  .registers 6
  .prologue
    const/4 v0, 1
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->getLayoutDirection()I
    move-result v1
    if-ne v1, v0, :L2
  :L0
  .line 89
    if-eqz v0, :L3
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getLeft()I
    move-result v0
  .line 91
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    sub-int v1, v0, v1
  :L1
  .line 96
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
  .line 98
    invoke-virtual { v2 }, Landroid/widget/FrameLayout;->getBottom()I
    move-result v2
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    sub-int/2addr v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
  .line 100
    invoke-virtual { v3 }, Landroid/widget/FrameLayout;->getBottom()I
    move-result v3
  .line 96
    invoke-virtual { p1, v1, v2, v0, v3 }, Landroid/view/View;->layout(IIII)V
  .line 101
    return-void
  :L2
  .line 87
    const/4 v0, 0
    goto :L0
  :L3
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getRight()I
    move-result v1
  .line 94
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    add-int/2addr v0, v1
    goto :L1
.end method

.method private setVisibility(Landroid/view/View;ZZ)V
  .registers 8
  .prologue
  .line 129
    if-eqz p2, :L2
    if-eqz p3, :L2
    const/high16 v0, 0x3f800000
  :L0
  .line 130
    invoke-virtual { p1 }, Landroid/view/View;->getAlpha()F
    move-result v1
    cmpl-float v1, v1, v0
    if-nez v1, :L3
  :L1
  .line 139
    return-void
  :L2
  .line 129
    const/4 v0, 0
    goto :L0
  :L3
  .line 131
    if-eqz p2, :L6
  .line 132
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 133
    if-eqz p3, :L5
    sget-wide v2, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->SHORT_DURATION:J
  :L4
    invoke-virtual { v1, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 134
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 135
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L1
  :L5
  .line 133
    sget-wide v2, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->DEFAULT_DURATION:J
    goto :L4
  :L6
  .line 137
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
    goto :L1
.end method

.method protected createIcon()Landroid/view/View;
  .registers 4
  .prologue
    const/4 v2, -2
  .line 62
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
  .line 63
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mSignal:Landroid/widget/ImageView;
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mSignal:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 65
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOverlay:Landroid/widget/ImageView;
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOverlay:Landroid/widget/ImageView;
    invoke-virtual { v0, v1, v2, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    return-object v0
.end method

.method protected handleStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 105
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->handleStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
    move-object v0, p1
  .line 106
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;
  .line 107
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mSignal:Landroid/widget/ImageView;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->setIcon(Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .line 108
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    if-lez v1, :L3
  .line 109
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOverlay:Landroid/widget/ImageView;
    invoke-virtual { v1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 110
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOverlay:Landroid/widget/ImageView;
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L0
  .line 114
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->overlayIconId:I
    if-lez v1, :L4
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->isOverlayIconWide:Z
    if-eqz v1, :L4
  .line 115
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mSignal:Landroid/widget/ImageView;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mWideOverlayIconStartPadding:I
    invoke-virtual { v1, v2, v3, v3, v3 }, Landroid/widget/ImageView;->setPaddingRelative(IIII)V
  :L1
  .line 119
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mSignal:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 120
    iget-boolean v2, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
    if-eqz v2, :L2
    if-eqz v1, :L2
  .line 121
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Drawable;->setAutoMirrored(Z)V
  :L2
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->isShown()Z
    move-result v1
  .line 124
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIn:Landroid/widget/ImageView;
    iget-boolean v3, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityIn:Z
    invoke-direct { p0, v2, v1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->setVisibility(Landroid/view/View;ZZ)V
  .line 125
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOut:Landroid/widget/ImageView;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$SignalState;->activityOut:Z
    invoke-direct { p0, v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->setVisibility(Landroid/view/View;ZZ)V
  .line 126
    return-void
  :L3
  .line 112
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOverlay:Landroid/widget/ImageView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L0
  :L4
  .line 117
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mSignal:Landroid/widget/ImageView;
    invoke-virtual { v1, v3, v3, v3, v3 }, Landroid/widget/ImageView;->setPaddingRelative(IIII)V
    goto :L1
.end method

.method protected onLayout(ZIIII)V
  .registers 7
  .prologue
  .line 81
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->onLayout(ZIIII)V
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIn:Landroid/widget/ImageView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->layoutIndicator(Landroid/view/View;)V
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOut:Landroid/widget/ImageView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->layoutIndicator(Landroid/view/View;)V
  .line 84
    return-void
.end method

.method protected onMeasure(II)V
  .registers 6
  .prologue
  .line 72
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->onMeasure(II)V
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getMeasuredHeight()I
    move-result v0
    const/high16 v1, 0x40000000
    invoke-static { v0, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 74
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIconFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v1 }, Landroid/widget/FrameLayout;->getMeasuredHeight()I
    move-result v1
    const/high16 v2, 0x80000000
    invoke-static { v1, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 75
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mIn:Landroid/widget/ImageView;
    invoke-virtual { v2, v1, v0 }, Landroid/widget/ImageView;->measure(II)V
  .line 76
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/SignalTileView;->mOut:Landroid/widget/ImageView;
    invoke-virtual { v2, v1, v0 }, Landroid/widget/ImageView;->measure(II)V
  .line 77
    return-void
.end method
