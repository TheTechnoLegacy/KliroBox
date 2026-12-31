.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
.super Landroid/widget/FrameLayout;
.source "KeyguardWidgetFrame44.java"

.field final static ENABLE_HOVER_OVER_DELETE_DROP_TARGET_OVERLAY:Z = true

.field final static HOVER_OVER_DELETE_DROP_TARGET_OVERLAY_COLOR:I = -1711341568

.field final static OUTLINE_ALPHA_MULTIPLIER:F = 0.6F

.field private final static sAddBlendMode:Landroid/graphics/PorterDuffXfermode;

.field private mBackgroundAlpha:F

.field private mBackgroundAlphaMultiplier:F

.field private mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private mBackgroundRect:Landroid/graphics/Rect;

.field private mBgAlphaController:Ljava/lang/Object;

.field private mContentAlpha:F

.field private mForegroundAlpha:I

.field private mForegroundGradient:Landroid/graphics/LinearGradient;

.field private final mForegroundRect:Landroid/graphics/Rect;

.field private mFrameFade:Landroid/animation/Animator;

.field private mFrameHeight:I

.field private mFrameStrokeAdjustment:I

.field private mGradientColor:I

.field private mGradientPaint:Landroid/graphics/Paint;

.field private mIsHoveringOverDeleteDropTarget:Z

.field private mIsSmall:Z

.field mLeftToRight:Z

.field private mLeftToRightGradient:Landroid/graphics/LinearGradient;

.field private mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;

.field private mMaxChallengeTop:I

.field private mOverScrollAmount:F

.field private mPerformAppWidgetSizeUpdateOnBootComplete:Z

.field private mRightToLeftGradient:Landroid/graphics/LinearGradient;

.field private mSmallFrameHeight:I

.field private mSmallWidgetHeight:I

.field private mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mWidgetLockedSmall:Z

.field private mWorkerHandler:Landroid/os/Handler;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 42
    new-instance v0, Landroid/graphics/PorterDuffXfermode;
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v0, v1 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->sAddBlendMode:Landroid/graphics/PorterDuffXfermode;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 92
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 93
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 96
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 97
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 100
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 55
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientPaint:Landroid/graphics/Paint;
  .line 56
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLeftToRight:Z
  .line 58
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mOverScrollAmount:F
  .line 59
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundRect:Landroid/graphics/Rect;
  .line 60
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundAlpha:I
  .line 63
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsSmall:Z
  .line 68
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlphaMultiplier:F
  .line 70
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundRect:Landroid/graphics/Rect;
  .line 76
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mWidgetLockedSmall:Z
  .line 77
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mMaxChallengeTop:I
  .line 136
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 102
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
  .line 104
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 107
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
  .line 108
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x41000000
    mul-float/2addr v2, v3
    float-to-int v2, v2
  .line 109
    invoke-virtual { p0, v2, v2, v2, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setPadding(IIII)V
  .line 111
    const/high16 v2, 0x40000000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    add-int/lit8 v1, v1, 2
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
  .line 115
    const-string v1, "kg_small_widget_height"
  .line 116
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallWidgetHeight:I
  .line 117
    const-string v1, "kg_widget_bg_padded"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;
  .line 118
    const-string v1, "kg_widget_pager_gradient"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->color(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientColor:I
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientPaint:Landroid/graphics/Paint;
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->sAddBlendMode:Landroid/graphics/PorterDuffXfermode;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
  .line 120
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;)Z
  .registers 2
  .prologue
  .line 41
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mPerformAppWidgetSizeUpdateOnBootComplete:Z
    return v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;Z)Z
  .registers 2
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mPerformAppWidgetSizeUpdateOnBootComplete:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->performAppWidgetSizeCallbacksIfNecessary()V
    return-void
.end method

.method private drawGradientOverlay(Landroid/graphics/Canvas;)V
  .registers 4
  .prologue
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundGradient:Landroid/graphics/LinearGradient;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundAlpha:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  .line 215
    return-void
.end method

.method private drawHoveringOverDeleteOverlay(Landroid/graphics/Canvas;)V
  .registers 3
  .prologue
  .line 218
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsHoveringOverDeleteDropTarget:Z
    if-eqz v0, :L0
  .line 219
    const/high16 v0, 0x99ff0000
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawColor(I)V
  :L0
  .line 221
    return-void
.end method

.method private performAppWidgetSizeCallbacksIfNecessary()V
  .registers 7
  .prologue
  .line 473
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v1
  .line 474
    instance-of v0, v1, Landroid/appwidget/AppWidgetHostView;
    if-nez v0, :L1
  :L0
  .line 490
    return-void
  :L1
  .line 476
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->hasBootCompleted()Z
    move-result v0
    if-nez v0, :L2
  .line 477
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mPerformAppWidgetSizeUpdateOnBootComplete:Z
    goto :L0
  :L2
    move-object v0, v1
  .line 484
    check-cast v0, Landroid/appwidget/AppWidgetHostView;
  .line 485
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v3, v2, Landroid/util/DisplayMetrics;->density:F
  .line 487
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v2, v3
    float-to-int v2, v2
  .line 488
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v3
    float-to-int v3, v1
  .line 489
    const/4 v1, 0
    move v4, v2
    move v5, v3
    invoke-virtual/range { v0 .. v5 }, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V
    goto :L0
.end method

.method private setWidgetHeight(I)V
  .registers 5
  .prologue
  .line 334
    const/4 v1, 0
  .line 335
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v0
  .line 336
    if-eqz v0, :L0
  .line 337
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 338
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I
    if-eq v2, p1, :L0
  .line 339
    const/4 v1, 1
  .line 340
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I
  :L0
    move v0, v1
  .line 343
    if-eqz v0, :L1
  .line 344
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->requestLayout()V
  :L1
  .line 346
    return-void
.end method

.method private updateGradient()V
  .registers 16
  .prologue
    const/4 v6, 0
    const/4 v2, 0
  .line 441
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLeftToRight:Z
    if-eqz v0, :L2
    move v1, v2
  :L0
  .line 442
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLeftToRight:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    int-to-float v3, v0
  :L1
  .line 443
    new-instance v0, Landroid/graphics/LinearGradient;
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientColor:I
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move v4, v2
    invoke-direct/range { v0 .. v7 }, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLeftToRightGradient:Landroid/graphics/LinearGradient;
  .line 445
    new-instance v7, Landroid/graphics/LinearGradient;
    iget v12, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mGradientColor:I
    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move v8, v3
    move v9, v2
    move v10, v1
    move v11, v2
    move v13, v6
    invoke-direct/range { v7 .. v14 }, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V
    iput-object v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mRightToLeftGradient:Landroid/graphics/LinearGradient;
  .line 447
    return-void
  :L2
  .line 441
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    int-to-float v1, v0
    goto :L0
  :L3
    move v3, v2
  .line 442
    goto :L1
.end method

.method public adjustFrame(I)V
  .registers 3
  .prologue
  .line 366
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getPaddingBottom()I
    move-result v0
    add-int/2addr v0, p1
  .line 367
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setFrameHeight(I)V
  .line 368
    return-void
.end method

.method public cancelLongPress()V
  .registers 2
  .prologue
  .line 206
    invoke-super { p0 }, Landroid/widget/FrameLayout;->cancelLongPress()V
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->cancelLongPress()V
  .line 208
    return-void
.end method

.method public disableHardwareLayers()V
  .registers 3
  .prologue
  .line 276
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setLayerType(ILandroid/graphics/Paint;)V
  .line 277
    return-void
.end method

.method public disableHardwareLayersForContent()V
  .registers 4
  .prologue
  .line 265
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v0
  .line 266
    if-eqz v0, :L0
  .line 267
    const/4 v1, 0
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
  .line 269
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 2
  .prologue
  .line 236
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 238
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->drawBg(Landroid/graphics/Canvas;)V
  .line 239
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 240
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->drawGradientOverlay(Landroid/graphics/Canvas;)V
  .line 242
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->drawHoveringOverDeleteOverlay(Landroid/graphics/Canvas;)V
  .line 243
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 245
    return-void
.end method

.method protected drawBg(Landroid/graphics/Canvas;)V
  .registers 5
  .prologue
  .line 224
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlpha:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;
  .line 227
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlpha:F
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlphaMultiplier:F
    mul-float/2addr v1, v2
    const/high16 v2, 0x437f0000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 228
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 229
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 231
    return-void
.end method

.method public enableHardwareLayers()V
  .registers 3
  .prologue
  .line 272
    const/4 v0, 2
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setLayerType(ILandroid/graphics/Paint;)V
  .line 273
    return-void
.end method

.method public enableHardwareLayersForContent()V
  .registers 4
  .prologue
  .line 253
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v0
  .line 254
    if-eqz v0, :L0
  .line 255
    const/4 v1, 2
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
  .line 257
    return-void
.end method

.method public fadeFrame(Ljava/lang/Object;ZFI)V
  .registers 9
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 422
    if-eqz p2, :L0
  .line 423
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBgAlphaController:Ljava/lang/Object;
  :L0
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBgAlphaController:Ljava/lang/Object;
    if-eq v0, p1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBgAlphaController:Ljava/lang/Object;
    if-eqz v0, :L2
  :L1
  .line 438
    return-void
  :L2
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameFade:Landroid/animation/Animator;
    if-eqz v0, :L3
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameFade:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
  .line 432
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameFade:Landroid/animation/Animator;
  :L3
  .line 434
    const-string v0, "backgroundAlpha"
    new-array v1, v3, [F
    aput p3, v1, v2
    invoke-static { v0, v1 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v0
  .line 435
    new-array v1, v3, [Landroid/animation/PropertyValuesHolder;
    aput-object v0, v1, v2
    invoke-static { p0, v1 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameFade:Landroid/animation/Animator;
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameFade:Landroid/animation/Animator;
    int-to-long v2, p4
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameFade:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
    goto :L1
.end method

.method public getBackgroundAlpha()F
  .registers 2
  .prologue
  .line 295
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlpha:F
    return v0
.end method

.method public getBackgroundAlphaMultiplier()F
  .registers 2
  .prologue
  .line 306
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlphaMultiplier:F
    return v0
.end method

.method public getContent()Landroid/view/View;
  .registers 2
  .prologue
  .line 280
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getContentAlpha()F
  .registers 2
  .prologue
  .line 317
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mContentAlpha:F
    return v0
.end method

.method public getContentAppWidgetId()I
  .registers 3
  .prologue
  .line 284
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v0
  .line 285
    instance-of v1, v0, Landroid/appwidget/AppWidgetHostView;
    if-eqz v1, :L1
  .line 286
    check-cast v0, Landroid/appwidget/AppWidgetHostView;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I
    move-result v0
  :L0
  .line 290
    return v0
  :L1
  .line 287
    instance-of v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    if-eqz v1, :L2
  .line 288
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->getAppWidgetId()I
    move-result v0
    goto :L0
  :L2
  .line 290
    const/4 v0, 0
    goto :L0
.end method

.method public getSmallFrameHeight()I
  .registers 2
  .prologue
  .line 380
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallFrameHeight:I
    return v0
.end method

.method public getWorkerHandler()Landroid/os/Handler;
  .registers 2
  .prologue
  .line 525
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mWorkerHandler:Landroid/os/Handler;
    return-object v0
.end method

.method public hideFrame(Ljava/lang/Object;)V
  .registers 5
  .prologue
  .line 413
    const/4 v0, 0
    const/4 v1, 0
    const/16 v2, 375
    invoke-virtual { p0, p1, v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->fadeFrame(Ljava/lang/Object;ZFI)V
  .line 414
    return-void
.end method

.method public isSmall()Z
  .registers 2
  .prologue
  .line 362
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsSmall:Z
    return v0
.end method

.method public onActive(Z)V
  .registers 2
  .prologue
  .line 509
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 132
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 133
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 134
    return-void
.end method

.method public onBouncerShowing(Z)V
  .registers 2
  .prologue
  .line 518
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 124
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 125
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->cancelLongPress()V
  .line 126
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 128
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 160
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L4
  :L0
  .line 175
    const/4 v0, 0
    return v0
  :L1
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->postCheckForLongPress(Landroid/view/MotionEvent;)V
    goto :L0
  :L2
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->onMove(Landroid/view/MotionEvent;)V
    goto :L0
  :L3
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->cancelLongPress()V
    goto :L0
  .line 160
  :L4
  .packed-switch 0
    :L1
    :L3
    :L2
    :L3
    :L0
    :L3
  .end packed-switch
.end method

.method protected onMeasure(II)V
  .registers 3
  .prologue
  .line 468
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 469
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->performAppWidgetSizeCallbacksIfNecessary()V
  .line 470
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 12
  .prologue
    const/4 v6, 0
  .line 451
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 453
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsSmall:Z
    if-nez v0, :L0
  .line 454
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameHeight:I
  :L0
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundRect:Landroid/graphics/Rect;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    sub-int v3, p1, v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameHeight:I
  .line 460
    invoke-static { p2, v4 }, Ljava/lang/Math;->min(II)I
    move-result v4
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    sub-int/2addr v4, v5
  .line 459
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredWidth()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameHeight:I
    invoke-static { p2, v2 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-virtual { v0, v6, v6, v1, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 463
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->updateGradient()V
  .line 464
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->invalidate()V
  .line 465
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 182
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L3
  :L0
  .line 195
    const/4 v0, 1
    return v0
  :L1
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->onMove(Landroid/view/MotionEvent;)V
    goto :L0
  :L2
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLongPressHelper:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->cancelLongPress()V
    goto :L0
  .line 182
  :L3
  .packed-switch 1
    :L2
    :L1
    :L2
    :L0
    :L2
  .end packed-switch
.end method

.method public onUserInteraction(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 513
    const/4 v0, 0
    return v0
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 2
  .prologue
  .line 200
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V
  .line 201
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->cancelLongPress()V
  .line 202
    return-void
.end method

.method public resetSize()V
  .registers 2
  .prologue
  .line 395
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsSmall:Z
  .line 396
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mWidgetLockedSmall:Z
    if-nez v0, :L0
  .line 397
    const/4 v0, -1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetHeight(I)V
  :L0
  .line 399
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredHeight()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setFrameHeight(I)V
  .line 400
    return-void
.end method

.method public setBackgroundAlpha(F)V
  .registers 3
  .prologue
  .line 310
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlpha:F
    invoke-static { v0, p1 }, Ljava/lang/Float;->compare(FF)I
    move-result v0
    if-eqz v0, :L0
  .line 311
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlpha:F
  .line 312
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->invalidate()V
  :L0
  .line 314
    return-void
.end method

.method public setBackgroundAlphaMultiplier(F)V
  .registers 3
  .prologue
  .line 299
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlphaMultiplier:F
    invoke-static { v0, p1 }, Ljava/lang/Float;->compare(FF)I
    move-result v0
    if-eqz v0, :L0
  .line 300
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundAlphaMultiplier:F
  .line 301
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->invalidate()V
  :L0
  .line 303
    return-void
.end method

.method public setContentAlpha(F)V
  .registers 3
  .prologue
  .line 321
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mContentAlpha:F
  .line 322
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v0
  .line 323
    if-eqz v0, :L0
  .line 324
    invoke-virtual { v0, p1 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 326
    return-void
.end method

.method public setFrameHeight(I)V
  .registers 8
  .prologue
    const/4 v4, 0
  .line 403
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameHeight:I
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mBackgroundRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredWidth()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameHeight:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredHeight()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-virtual { v0, v4, v4, v1, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundRect:Landroid/graphics/Rect;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredWidth()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    sub-int/2addr v3, v4
  .line 406
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredHeight()I
    move-result v4
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameHeight:I
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v4
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mFrameStrokeAdjustment:I
    sub-int/2addr v4, v5
  .line 405
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 408
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->updateGradient()V
  .line 409
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->invalidate()V
  .line 410
    return-void
.end method

.method setIsHoveringOverDeleteDropTarget(Z)V
  .registers 3
  .prologue
  .line 149
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsHoveringOverDeleteDropTarget:Z
    if-eq v0, p1, :L0
  .line 150
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsHoveringOverDeleteDropTarget:Z
  .line 151
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->invalidate()V
  :L0
  .line 154
    return-void
.end method

.method public setMaxChallengeTop(I)V
  .registers 4
  .prologue
  .line 349
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mMaxChallengeTop:I
    if-eq v0, p1, :L2
    const/4 v0, 1
  :L0
  .line 350
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mMaxChallengeTop:I
  .line 351
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getPaddingTop()I
    move-result v1
    sub-int v1, p1, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallWidgetHeight:I
  .line 352
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getPaddingBottom()I
    move-result v1
    add-int/2addr v1, p1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallFrameHeight:I
  .line 353
    if-eqz v0, :L3
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsSmall:Z
    if-eqz v1, :L3
  .line 354
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallWidgetHeight:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetHeight(I)V
  .line 355
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallFrameHeight:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setFrameHeight(I)V
  :L1
  .line 359
    return-void
  :L2
  .line 349
    const/4 v0, 0
    goto :L0
  :L3
  .line 356
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mWidgetLockedSmall:Z
    if-eqz v0, :L1
  .line 357
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallWidgetHeight:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetHeight(I)V
    goto :L1
.end method

.method setOverScrollAmount(FZ)V
  .registers 5
  .prologue
  .line 493
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mOverScrollAmount:F
    invoke-static { v0, p1 }, Ljava/lang/Float;->compare(FF)I
    move-result v0
    if-eqz v0, :L1
  .line 494
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mOverScrollAmount:F
  .line 495
    if-eqz p2, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mLeftToRightGradient:Landroid/graphics/LinearGradient;
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundGradient:Landroid/graphics/LinearGradient;
  .line 496
    const/high16 v0, 0x3f000000
    mul-float/2addr v0, p1
    const/high16 v1, 0x437f0000
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mForegroundAlpha:I
  .line 500
    const v0, 1058642330
    const v1, 1053609164
    mul-float/2addr v1, p1
    add-float/2addr v0, v1
    const/high16 v1, 0x3f800000
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 502
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setBackgroundAlpha(F)V
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->invalidate()V
  :L1
  .line 505
    return-void
  :L2
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mRightToLeftGradient:Landroid/graphics/LinearGradient;
    goto :L0
.end method

.method public setWidgetLockedSmall(Z)V
  .registers 3
  .prologue
  .line 388
    if-eqz p1, :L0
  .line 389
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallWidgetHeight:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetHeight(I)V
  :L0
  .line 391
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mWidgetLockedSmall:Z
  .line 392
    return-void
.end method

.method public setWorkerHandler(Landroid/os/Handler;)V
  .registers 2
  .prologue
  .line 521
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mWorkerHandler:Landroid/os/Handler;
  .line 522
    return-void
.end method

.method public showFrame(Ljava/lang/Object;)V
  .registers 5
  .prologue
  .line 417
    const/4 v0, 1
    const v1, 1058642330
    const/16 v2, 100
    invoke-virtual { p0, p1, v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->fadeFrame(Ljava/lang/Object;ZFI)V
  .line 419
    return-void
.end method

.method public shrinkWidget()V
  .registers 2
  .prologue
  .line 384
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->shrinkWidget(Z)V
  .line 385
    return-void
.end method

.method public shrinkWidget(Z)V
  .registers 3
  .prologue
  .line 371
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mIsSmall:Z
  .line 372
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallWidgetHeight:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetHeight(I)V
  .line 374
    if-eqz p1, :L0
  .line 375
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->mSmallFrameHeight:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setFrameHeight(I)V
  :L0
  .line 377
    return-void
.end method
