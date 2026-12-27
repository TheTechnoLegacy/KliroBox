.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
.super Landroid/widget/FrameLayout;
.source "NotificationContentView.java"

.field private final static ANIMATION_DURATION_LENGTH:J = 170L

.field private mActualHeight:I

.field private mAnimate:Z

.field private final mClipBounds:Landroid/graphics/Rect;

.field private mClipTopAmount:I

.field private mContractedChild:Landroid/view/View;

.field private mContractedVisible:Z

.field private mContractedWrapper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;

.field private mDark:Z

.field private mEnableAnimationPredrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private mExpandedChild:Landroid/view/View;

.field private final mFadePaint:Landroid/graphics/Paint;

.field private final mLinearInterpolator:Landroid/view/animation/Interpolator;

.field private mSmallHeight:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 7
  .prologue
    const/4 v3, 1
  .line 75
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 46
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mClipBounds:Landroid/graphics/Rect;
  .line 57
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mLinearInterpolator:Landroid/view/animation/Interpolator;
  .line 59
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedVisible:Z
  .line 62
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mFadePaint:Landroid/graphics/Paint;
  .line 64
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mEnableAnimationPredrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mFadePaint:Landroid/graphics/Paint;
    new-instance v1, Landroid/graphics/PorterDuffXfermode;
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v1, v2 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
  .line 77
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->reset(Z)V
  .line 78
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;Z)Z
  .registers 2
  .prologue
  .line 42
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mAnimate:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)Landroid/view/View;
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)Landroid/view/View;
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    return-object v0
.end method

.method private runSwitchAnimation(Z)V
  .registers 10
  .prologue
    const-wide/16 v6, 170
    const/4 v3, 0
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    const/4 v4, 2
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mFadePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v4, v3 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mFadePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v4, v3 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 217
    const/4 v0, 0
    invoke-virtual { p0, v4, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setLayerType(ILandroid/graphics/Paint;)V
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
  .line 219
    if-eqz p1, :L2
    move v0, v1
  :L0
    invoke-virtual { v3, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 220
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mLinearInterpolator:Landroid/view/animation/Interpolator;
  .line 221
    invoke-virtual { v0, v3 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 223
    if-eqz p1, :L3
  :L1
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 224
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mLinearInterpolator:Landroid/view/animation/Interpolator;
  .line 225
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;Z)V
  .line 226
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 240
    return-void
  :L2
    move v0, v2
  .line 219
    goto :L0
  :L3
    move v2, v1
  .line 223
    goto :L1
.end method

.method private sanitizeContractedLayoutParams(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 189
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 190
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mSmallHeight:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I
  .line 191
    invoke-virtual { p1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 192
    return-void
.end method

.method private selectLayout(ZZ)V
  .registers 10
  .prologue
    const/4 v2, 4
    const/4 v1, 0
    const/high16 v3, 0x3f800000
    const/4 v4, 0
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-nez v0, :L1
  :L0
  .line 210
    return-void
  :L1
  .line 198
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->showContractedChild()Z
    move-result v5
  .line 199
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedVisible:Z
    if-ne v5, v0, :L2
    if-eqz p2, :L3
  :L2
  .line 200
    if-eqz p1, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v0, :L4
  .line 201
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->runSwitchAnimation(Z)V
  :L3
  .line 209
    iput-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedVisible:Z
    goto :L0
  :L4
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v0, :L3
  .line 203
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-eqz v5, :L9
    move v0, v1
  :L5
    invoke-virtual { v6, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 204
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-eqz v5, :L10
    move v0, v3
  :L6
    invoke-virtual { v6, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v5, :L11
  :L7
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v5, :L12
  :L8
    invoke-virtual { v0, v4 }, Landroid/view/View;->setAlpha(F)V
    goto :L3
  :L9
    move v0, v2
  .line 203
    goto :L5
  :L10
    move v0, v4
  .line 204
    goto :L6
  :L11
    move v2, v1
  .line 205
    goto :L7
  :L12
    move v4, v3
  .line 206
    goto :L8
.end method

.method private setVisible(Z)V
  .registers 4
  .prologue
  .line 151
    if-eqz p1, :L1
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mEnableAnimationPredrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  :L0
  .line 160
    return-void
  :L1
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mEnableAnimationPredrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 158
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mAnimate:Z
    goto :L0
.end method

.method private showContractedChild()Z
  .registers 3
  .prologue
  .line 243
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mActualHeight:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mSmallHeight:I
    if-le v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-nez v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private updateClipping()V
  .registers 6
  .prologue
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mClipBounds:Landroid/graphics/Rect;
    const/4 v1, 0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mClipTopAmount:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getWidth()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mActualHeight:I
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mClipBounds:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setClipBounds(Landroid/graphics/Rect;)V
  .line 186
    return-void
.end method

.method private updateVisibility()V
  .registers 2
  .prologue
  .line 147
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->isShown()Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setVisible(Z)V
  .line 148
    return-void
.end method

.method public getContractedChild()Landroid/view/View;
  .registers 2
  .prologue
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    return-object v0
.end method

.method public getExpandedChild()Landroid/view/View;
  .registers 2
  .prologue
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    return-object v0
.end method

.method public getMaxHeight()I
  .registers 2
  .prologue
  .line 171
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getHeight()I
    move-result v0
    return v0
.end method

.method public getMinHeight()I
  .registers 2
  .prologue
  .line 175
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mSmallHeight:I
    return v0
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 269
    const/4 v0, 0
    return v0
.end method

.method public isContentExpandable()Z
  .registers 2
  .prologue
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public notifyContentUpdated()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 247
    const/4 v0, 1
    invoke-direct { p0, v4, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->selectLayout(ZZ)V
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-eqz v0, :L0
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedWrapper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;->notifyContentUpdated()V
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedWrapper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mDark:Z
    const-wide/16 v2, 0
    invoke-virtual { v0, v1, v4, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;->setDark(ZZJ)V
  :L0
  .line 252
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 1
  .prologue
  .line 88
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 89
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->updateVisibility()V
  .line 90
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .prologue
  .line 82
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 83
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->updateClipping()V
  .line 84
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 142
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V
  .line 143
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->updateVisibility()V
  .line 144
    return-void
.end method

.method public reset(Z)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-eqz v0, :L0
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  :L0
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v0, :L1
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  :L1
  .line 99
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->removeAllViews()V
  .line 100
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
  .line 101
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
  .line 102
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_min_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mSmallHeight:I
  .line 103
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedVisible:Z
  .line 104
    if-eqz p1, :L2
  .line 105
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mSmallHeight:I
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mActualHeight:I
  :L2
  .line 107
    return-void
.end method

.method public setActualHeight(I)V
  .registers 4
  .prologue
  .line 163
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mActualHeight:I
  .line 164
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mAnimate:Z
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->selectLayout(ZZ)V
  .line 165
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->updateClipping()V
  .line 166
    return-void
.end method

.method public setClipTopAmount(I)V
  .registers 2
  .prologue
  .line 179
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mClipTopAmount:I
  .line 180
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->updateClipping()V
  .line 181
    return-void
.end method

.method public setContractedChild(Landroid/view/View;)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-eqz v0, :L0
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->removeView(Landroid/view/View;)V
  :L0
  .line 122
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->sanitizeContractedLayoutParams(Landroid/view/View;)V
  .line 123
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->addView(Landroid/view/View;)V
  .line 124
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
  .line 125
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;->wrap(Landroid/content/Context;Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedWrapper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
  .line 126
    const/4 v0, 1
    invoke-direct { p0, v4, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->selectLayout(ZZ)V
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedWrapper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mDark:Z
    const-wide/16 v2, 0
    invoke-virtual { v0, v1, v4, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;->setDark(ZZJ)V
  .line 128
    return-void
.end method

.method public setDark(ZZJ)V
  .registers 6
  .prologue
  .line 259
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mDark:Z
    if-eq v0, p1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedChild:Landroid/view/View;
    if-nez v0, :L1
  :L0
  .line 262
    return-void
  :L1
  .line 260
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mDark:Z
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mContractedWrapper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;->setDark(ZZJ)V
    goto :L0
.end method

.method public setExpandedChild(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    if-eqz v0, :L0
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->removeView(Landroid/view/View;)V
  :L0
  .line 135
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->addView(Landroid/view/View;)V
  .line 136
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->mExpandedChild:Landroid/view/View;
  .line 137
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->selectLayout(ZZ)V
  .line 138
    return-void
.end method
