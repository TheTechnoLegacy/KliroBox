.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
.source "KeyguardWidgetPager44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
  }
.end annotation

.field final static ADD_WIDGET_ID:I = 1279983617

.field private static CAMERA_DISTANCE:F = 0.0F

.field public final static CHILDREN_OUTLINE_FADE_IN_DURATION:I = 100

.field public final static CHILDREN_OUTLINE_FADE_OUT_DURATION:I = 375

.field private final static CUSTOM_WIDGET_USER_ACTIVITY_TIMEOUT:J = 30000L

.field protected static OVERSCROLL_MAX_ROTATION:F = 0.0F

.field private final static PERFORM_OVERSCROLL_ROTATION:Z = true

.field private final static TAG:Ljava/lang/String; = "KeyguardWidgetPager44"

.field private BOUNCER_SCALE_FACTOR:F

.field private mAddWidgetView:Landroid/view/View;

.field private final mBackgroundWorkerHandler:Landroid/os/Handler;

.field private final mBackgroundWorkerThread:Landroid/os/HandlerThread;

.field private mBouncerZoomInOutDuration:I

.field private mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;

.field private mCenterSmallWidgetsVertically:Z

.field protected mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;

.field private mHasMeasure:Z

.field private mLastHeightMeasureSpec:I

.field private mLastWidthMeasureSpec:I

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field private mPage:I

.field protected mScreenCenter:I

.field protected mShowingInitialHints:Z

.field protected mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;

.field private mWidgetToResetAfterFadeOut:I

.field mZInterpolator:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;

.field showHintsAfterLayout:Z

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 49
    const v0, 1176256512
    sput v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->CAMERA_DISTANCE:F
  .line 50
    const/high16 v0, 0x41f00000
    sput v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->OVERSCROLL_MAX_ROTATION:F
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 93
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 94
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 89
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 90
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 97
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 48
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;
    const/high16 v1, 0x3f000000
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;-><init>(F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZInterpolator:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;
  .line 62
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mHasMeasure:Z
  .line 63
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->showHintsAfterLayout:Z
  .line 69
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mPage:I
  .line 73
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mShowingInitialHints:Z
  .line 81
    const/16 v0, 250
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBouncerZoomInOutDuration:I
  .line 82
    const v0, 1059816735
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->BOUNCER_SCALE_FACTOR:F
  .line 98
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getImportantForAccessibility()I
    move-result v0
    if-nez v0, :L0
  .line 99
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setImportantForAccessibility(I)V
  :L0
  .line 102
    invoke-virtual { p0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setPageSwitchListener(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;)V
  .line 104
    new-instance v0, Landroid/os/HandlerThread;
    const-string v1, "KeyguardWidgetPager44 Worker"
    invoke-direct { v0, v1 }, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerThread:Landroid/os/HandlerThread;
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerThread:Landroid/os/HandlerThread;
    invoke-virtual { v0 }, Landroid/os/HandlerThread;->start()V
  .line 106
    new-instance v0, Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerThread:Landroid/os/HandlerThread;
    invoke-virtual { v1 }, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerHandler:Landroid/os/Handler;
  .line 107
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)I
  .registers 2
  .prologue
  .line 45
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mWidgetToResetAfterFadeOut:I
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;I)I
  .registers 2
  .prologue
  .line 45
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mWidgetToResetAfterFadeOut:I
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)V
  .registers 1
  .prologue
  .line 45
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->updateWidgetFramesImportantForAccessibility()V
    return-void
.end method

.method private captureUserInteraction(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 216
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getCurrentPage()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 217
    if-eqz v0, :L1
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onUserInteraction(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private enforceKeyguardWidgetFrame(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 386
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-nez v0, :L0
  .line 387
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "KeyguardWidgetPager44 children must be KeyguardWidgetFrames"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 390
    return-void
.end method

.method private updatePageAlphaValues(I)V
  .registers 2
  .prologue
  .line 468
    return-void
.end method

.method private updateWidgetFrameImportantForAccessibility(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;)V
  .registers 4
  .prologue
  .line 191
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContentAlpha()F
    move-result v0
    const/4 v1, 0
    cmpg-float v0, v0, v1
    if-gtz v0, :L1
  .line 192
    const/4 v0, 2
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setImportantForAccessibility(I)V
  :L0
  .line 196
    return-void
  :L1
  .line 194
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setImportantForAccessibility(I)V
    goto :L0
.end method

.method private updateWidgetFramesImportantForAccessibility()V
  .registers 4
  .prologue
  .line 183
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getPageCount()I
    move-result v1
  .line 184
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 185
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v2
  .line 186
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->updateWidgetFrameImportantForAccessibility(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;)V
  .line 184
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 188
    return-void
.end method

.method private userActivity()V
  .registers 2
  .prologue
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    if-eqz v0, :L0
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;->onUserActivityTimeoutChanged()V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;->userActivity()V
  :L0
  .line 203
    return-void
.end method

.method public addView(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 351
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->enforceKeyguardWidgetFrame(Landroid/view/View;)V
  .line 352
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->addView(Landroid/view/View;I)V
  .line 353
    return-void
.end method

.method public addView(Landroid/view/View;II)V
  .registers 4
  .prologue
  .line 361
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->enforceKeyguardWidgetFrame(Landroid/view/View;)V
  .line 362
    invoke-super { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->addView(Landroid/view/View;II)V
  .line 363
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 4
  .prologue
  .line 381
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->enforceKeyguardWidgetFrame(Landroid/view/View;)V
  .line 382
    invoke-super { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 383
    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 3
  .prologue
  .line 371
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->enforceKeyguardWidgetFrame(Landroid/view/View;)V
  .line 372
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 373
    return-void
.end method

.method public addWidget(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 249
    const/4 v0, -1
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addWidget(Landroid/view/View;I)V
  .line 250
    return-void
.end method

.method public addWidget(Landroid/view/View;I)V
  .registers 8
  .prologue
    const/4 v4, 0
    const/4 v3, -1
  .line 296
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-nez v0, :L6
  .line 297
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;-><init>(Landroid/content/Context;)V
  .line 298
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 300
    const/16 v0, 48
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 304
    invoke-virtual { p1, v4, v4, v4, v4 }, Landroid/view/View;->setPadding(IIII)V
  .line 305
    invoke-virtual { v1, p1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 308
    instance-of v0, p1, Landroid/appwidget/AppWidgetHostView;
    if-eqz v0, :L0
    move-object v0, p1
  .line 309
    check-cast v0, Landroid/appwidget/AppWidgetHostView;
  .line 310
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;
    move-result-object v0
  .line 311
    iget v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L5
  .line 312
    invoke-virtual { v1, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetLockedSmall(Z)V
  :L0
    move-object v0, v1
  :L1
  .line 325
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v1, v3, v3 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
  .line 327
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 328
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerHandler:Landroid/os/Handler;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWorkerHandler(Landroid/os/Handler;)V
  .line 330
    if-ne p2, v3, :L7
  .line 331
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 337
    if-ne p1, v0, :L3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object p1
  :L3
  .line 338
    if-eqz p1, :L4
  .line 339
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Widget "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 340
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setContentDescription(Ljava/lang/CharSequence;)V
  :L4
  .line 342
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->updateWidgetFrameImportantForAccessibility(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;)V
  .line 343
    return-void
  :L5
  .line 315
    const/4 v0, 1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setWidgetLockedSmall(Z)V
  .line 316
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCenterSmallWidgetsVertically:Z
    if-eqz v0, :L0
  .line 317
    const/16 v0, 17
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
    goto :L0
  :L6
    move-object v0, p1
  .line 322
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    goto :L1
  :L7
  .line 333
    invoke-virtual { p0, v0, p2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    goto :L2
.end method

.method animateOutlinesAndSidePages(Z)V
  .registers 3
  .prologue
  .line 618
    const/4 v0, -1
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->animateOutlinesAndSidePages(ZI)V
  .line 619
    return-void
.end method

.method animateOutlinesAndSidePages(ZI)V
  .registers 15
  .prologue
    const/4 v2, 0
    const/4 v4, 0
    const/4 v11, 1
  .line 630
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
    if-eqz v0, :L0
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  .line 632
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
  :L0
  .line 634
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v5
  .line 636
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 638
    const/4 v0, -1
    if-ne p2, v0, :L10
  .line 639
    if-eqz p1, :L5
    const/16 v0, 100
  :L1
  .line 643
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getNextPage()I
    move-result v7
    move v3, v4
  :L2
  .line 644
    if-ge v3, v5, :L9
  .line 646
    if-eqz p1, :L6
  .line 647
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mScreenCenter:I
    invoke-virtual { p0, v1, v3, v11 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getAlphaForPage(IIZ)F
    move-result v1
  :L3
  .line 653
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v8
  .line 655
    const-string v9, "contentAlpha"
    new-array v10, v11, [F
    aput v1, v10, v4
    invoke-static { v9, v10 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v1
  .line 656
    new-array v9, v11, [Landroid/animation/PropertyValuesHolder;
    aput-object v1, v9, v4
    invoke-static { v8, v9 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object v1
  .line 657
    invoke-virtual { v6, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 659
    if-eqz p1, :L8
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mScreenCenter:I
    invoke-virtual { p0, v1, v3, v11 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getOutlineAlphaForPage(IIZ)F
    move-result v1
  :L4
  .line 660
    invoke-virtual { v8, p0, p1, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->fadeFrame(Ljava/lang/Object;ZFI)V
  .line 644
    add-int/lit8 v1, v3, 1
    move v3, v1
    goto :L2
  :L5
  .line 640
    const/16 v0, 375
    goto :L1
  :L6
  .line 648
    if-nez p1, :L7
    if-ne v3, v7, :L7
  .line 649
    const/high16 v1, 0x3f800000
    goto :L3
  :L7
    move v1, v2
  .line 651
    goto :L3
  :L8
    move v1, v2
  .line 659
    goto :L4
  :L9
  .line 663
    new-instance v1, Landroid/animation/AnimatorSet;
    invoke-direct { v1 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
  .line 664
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
    invoke-virtual { v1, v6 }, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V
  .line 666
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
    int-to-long v2, v0
    invoke-virtual { v1, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 667
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;Z)V
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 690
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mChildrenOutlineFadeAnimation:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
  .line 691
    return-void
  :L10
    move v0, p2
    goto :L1
.end method

.method backgroundAlphaInterpolator(F)F
  .registers 3
  .prologue
  .line 464
    const/high16 v0, 0x3f800000
    invoke-static { v0, p1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
.end method

.method boundByReorderablePages(Z[I)V
  .registers 7
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 546
    if-eqz p1, :L2
  :L0
  .line 548
    aget v0, p2, v3
    aget v1, p2, v2
    if-lt v0, v1, :L1
    aget v0, p2, v3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isWidgetPage(I)Z
    move-result v0
    if-nez v0, :L1
  .line 549
    aget v0, p2, v3
    add-int/lit8 v0, v0, -1
    aput v0, p2, v3
    goto :L0
  :L1
  .line 551
    aget v0, p2, v2
    aget v1, p2, v3
    if-gt v0, v1, :L2
    aget v0, p2, v2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isWidgetPage(I)Z
    move-result v0
    if-nez v0, :L2
  .line 552
    aget v0, p2, v2
    add-int/lit8 v0, v0, 1
    aput v0, p2, v2
    goto :L1
  :L2
  .line 555
    return-void
.end method

.method protected disablePageContentLayers()V
  .registers 4
  .prologue
  .line 433
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v1
  .line 434
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 435
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->disableHardwareLayersForContent()V
  .line 434
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 437
    return-void
.end method

.method protected enablePageContentLayers()V
  .registers 4
  .prologue
  .line 426
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v1
  .line 427
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 428
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->enableHardwareLayersForContent()V
  .line 427
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 430
    return-void
.end method

.method public getAlphaForPage(IIZ)F
  .registers 6
  .prologue
    const/high16 v0, 0x3f800000
  .line 471
    if-eqz p3, :L1
  :L0
  .line 474
    return v0
  :L1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCurrentPage:I
    if-eq p2, v1, :L0
    const/4 v0, 0
    goto :L0
.end method

.method public getOutlineAlphaForPage(IIZ)F
  .registers 6
  .prologue
  .line 479
    if-eqz p3, :L1
  .line 480
    invoke-virtual { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getAlphaForPage(IIZ)F
    move-result v0
    const v1, 1058642330
    mul-float/2addr v0, v1
  :L0
  .line 483
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public getUserActivityTimeout()J
  .registers 3
  .prologue
  .line 225
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mPage:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
  .line 226
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :L1
  .line 227
    check-cast v0, Landroid/view/ViewGroup;
  .line 228
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 229
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    if-nez v0, :L1
  .line 230
    const-wide/16 v0, 30000
  :L0
  .line 233
    return-wide v0
  :L1
    const-wide/16 v0, -1
    goto :L0
.end method

.method public getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
  .registers 3
  .prologue
  .line 394
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    return-object v0
.end method

.method public getWidgetPageIndex(Landroid/view/View;)I
  .registers 3
  .prologue
  .line 722
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-eqz v0, :L1
  .line 723
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->indexOfChild(Landroid/view/View;)I
    move-result v0
  :L0
  .line 726
    return v0
  :L1
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->indexOfChild(Landroid/view/View;)I
    move-result v0
    goto :L0
.end method

.method public getWidgetToResetOnPageFadeOut()I
  .registers 2
  .prologue
  .line 626
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mWidgetToResetAfterFadeOut:I
    return v0
.end method

.method hideOutlinesAndSidePages()V
  .registers 2
  .prologue
  .line 579
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->animateOutlinesAndSidePages(Z)V
  .line 580
    return-void
.end method

.method isAddPage(I)Z
  .registers 4
  .prologue
  .line 817
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 818
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/view/View;->getId()I
    move-result v0
    const v1, 1279983617
    if-ne v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method isCameraPage(I)Z
  .registers 3
  .prologue
  .line 822
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 823
    if-eqz v0, :L1
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected isOverScrollChild(IF)Z
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v1, 0
    const/4 v4, 0
  .line 488
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mOverScrollX:I
    if-ltz v2, :L0
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mOverScrollX:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mMaxScrollX:I
    if-le v2, v3, :L4
  :L0
    move v2, v0
  :L1
  .line 489
    if-eqz v2, :L5
    if-nez p1, :L2
    cmpg-float v2, p2, v4
    if-ltz v2, :L3
  :L2
  .line 490
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ne p1, v2, :L5
    cmpl-float v2, p2, v4
    if-lez v2, :L5
  :L3
  .line 489
    return v0
  :L4
    move v2, v1
  .line 488
    goto :L1
  :L5
    move v0, v1
  .line 490
    goto :L3
.end method

.method public isWidgetPage(I)Z
  .registers 5
  .prologue
    const/4 v1, 0
  .line 530
    if-ltz p1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v0
    if-lt p1, v0, :L1
  :L0
  .line 538
    return v1
  :L1
  .line 533
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 534
    if-eqz v0, :L0
    instance-of v2, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-eqz v2, :L0
  .line 535
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
  .line 536
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContentAppWidgetId()I
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 1
  :L2
    move v1, v0
    goto :L0
  :L3
    move v0, v1
    goto :L2
.end method

.method public onAddView(Landroid/view/View;I)V
  .registers 7
  .prologue
  .line 273
    move-object v0, p1
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContentAppWidgetId()I
    move-result v0
  .line 274
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mTempVisiblePagesRange:[I
    array-length v1, v1
    new-array v1, v1, [I
  .line 275
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getVisiblePages([I)V
  .line 276
    const/4 v2, 1
    invoke-virtual { p0, v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->boundByReorderablePages(Z[I)V
  .line 277
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    if-eqz v2, :L0
  .line 278
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    invoke-interface { v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;->onAddView(Landroid/view/View;)V
  :L0
  .line 282
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerHandler:Landroid/os/Handler;
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;
    invoke-direct { v3, p0, v0, p2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;II[I)V
    invoke-virtual { v2, v3 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 288
    return-void
.end method

.method public onAttachedToWindow()V
  .registers 2
  .prologue
  .line 605
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onAttachedToWindow()V
  .line 606
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mHasMeasure:Z
  .line 607
    return-void
.end method

.method public onBouncerStateChanged(Z)V
  .registers 2
  .prologue
  .line 739
    if-eqz p1, :L1
  .line 740
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->zoomOutToBouncer()V
  :L0
  .line 744
    return-void
  :L1
  .line 742
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->zoomInFromBouncer()V
    goto :L0
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 111
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onDetachedFromWindow()V
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerThread:Landroid/os/HandlerThread;
    invoke-virtual { v0 }, Landroid/os/HandlerThread;->quit()Z
  .line 115
    return-void
.end method

.method protected onEndReordering()V
  .registers 1
  .prologue
  .line 570
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onEndReordering()V
  .line 571
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->hideOutlinesAndSidePages()V
  .line 572
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 212
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->captureUserInteraction(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L0
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 696
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->isChallengeShowing()Z
    move-result v2
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
  .line 697
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->isChallengeOverlapping()Z
    move-result v2
    if-eqz v2, :L2
    move v2, v0
  :L0
  .line 698
    if-nez v2, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->startReordering()Z
    move-result v2
    if-eqz v2, :L3
  :L1
  .line 701
    return v0
  :L2
    move v2, v1
  .line 697
    goto :L0
  :L3
    move v0, v1
  .line 701
    goto :L1
.end method

.method protected onMeasure(II)V
  .registers 4
  .prologue
  .line 610
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mLastWidthMeasureSpec:I
  .line 611
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mLastHeightMeasureSpec:I
  .line 613
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onMeasure(II)V
  .line 614
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mHasMeasure:Z
  .line 615
    return-void
.end method

.method protected onPageBeginMoving()V
  .registers 2
  .prologue
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    if-eqz v0, :L0
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->onPageBeginMoving()V
  :L0
  .line 406
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isReordering(Z)Z
    move-result v0
    if-nez v0, :L1
  .line 407
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->showOutlinesAndSidePages()V
  :L1
  .line 409
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->userActivity()V
  .line 410
    return-void
.end method

.method protected onPageEndMoving()V
  .registers 2
  .prologue
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    if-eqz v0, :L0
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->onPageEndMoving()V
  :L0
  .line 420
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isReordering(Z)Z
    move-result v0
    if-nez v0, :L1
  .line 421
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->hideOutlinesAndSidePages()V
  :L1
  .line 423
    return-void
.end method

.method public onPageSwitched(Landroid/view/View;I)V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 134
  .line 135
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :L6
    move-object v0, p1
  .line 136
    check-cast v0, Landroid/view/ViewGroup;
  .line 137
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    if-eqz v0, :L6
    move v0, v1
  :L0
  .line 143
    if-eqz v0, :L1
  :L1
  .line 150
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mPage:I
    if-eq v0, p2, :L4
  .line 151
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mPage:I
  .line 152
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mPage:I
  .line 153
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->userActivity()V
  .line 154
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 155
    if-eqz v0, :L2
  .line 156
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onActive(Z)V
  :L2
  .line 158
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 159
    if-eqz v0, :L3
  .line 160
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onActive(Z)V
  :L3
  .line 162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L4
  .line 163
    const/16 v0, 4096
    invoke-static { v0 }, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;
    move-result-object v0
  .line 165
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 166
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 167
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    invoke-interface { v1, p0, v0 }, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
  :L4
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    if-eqz v0, :L5
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->onPageSwitched(Landroid/view/View;I)V
  :L5
  .line 173
    return-void
  :L6
    move v0, v2
    goto :L0
.end method

.method public onPageSwitching(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    if-eqz v0, :L0
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->onPageSwitching(Landroid/view/View;I)V
  :L0
  .line 130
    return-void
.end method

.method public onRemoveView(Landroid/view/View;Z)V
  .registers 6
  .prologue
  .line 253
    move-object v0, p1
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContentAppWidgetId()I
    move-result v0
  .line 254
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    if-eqz v1, :L0
  .line 255
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    invoke-interface { v1, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;->onRemoveView(Landroid/view/View;Z)V
  :L0
  .line 257
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBackgroundWorkerHandler:Landroid/os/Handler;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;I)V
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 263
    return-void
.end method

.method public onRemoveViewAnimationCompleted()V
  .registers 2
  .prologue
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    if-eqz v0, :L0
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;->onRemoveViewAnimationCompleted()V
  :L0
  .line 270
    return-void
.end method

.method protected onStartReordering()V
  .registers 1
  .prologue
  .line 563
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onStartReordering()V
  .line 564
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->enablePageContentLayers()V
  .line 565
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->reorderStarting()V
  .line 566
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 207
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->captureUserInteraction(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L0
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method protected onUnhandledTap(Landroid/view/MotionEvent;)V
  .registers 2
  .prologue
  .line 398
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->showPagingFeedback()V
  .line 399
    return-void
.end method

.method protected overScroll(F)V
  .registers 2
  .prologue
  .line 460
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->acceleratedOverScroll(F)V
  .line 461
    return-void
.end method

.method public removeWidget(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 705
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-eqz v0, :L1
  .line 706
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->removeView(Landroid/view/View;)V
  :L0
  .line 719
    return-void
  :L1
  .line 710
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageIndex(Landroid/view/View;)I
    move-result v0
  .line 711
    const/4 v1, -1
    if-eq v0, v1, :L2
  .line 712
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
  .line 713
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->removeView(Landroid/view/View;)V
  .line 714
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->removeView(Landroid/view/View;)V
    goto :L0
  :L2
  .line 716
    const-string v0, "KeyguardWidgetPager44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "removeWidget() can't find:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
.end method

.method protected reorderStarting()V
  .registers 1
  .prologue
  .line 558
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->showOutlinesAndSidePages()V
  .line 559
    return-void
.end method

.method protected screenScrolled(I)V
  .registers 9
  .prologue
    const/4 v1, 0
    const/4 v6, 0
  .line 495
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mScreenCenter:I
  .line 496
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->updatePageAlphaValues(I)V
    move v0, v1
  :L0
  .line 497
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L8
  .line 498
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v3
  .line 499
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mDragView:Landroid/view/View;
    if-ne v3, v2, :L2
  :L1
  .line 497
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 500
    if-eqz v3, :L1
  .line 501
    invoke-virtual { p0, p1, v3, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getScrollProgress(ILandroid/view/View;I)F
    move-result v2
  .line 503
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mDensity:F
    sget v5, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->CAMERA_DISTANCE:F
    mul-float/2addr v4, v5
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setCameraDistance(F)V
  .line 505
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isOverScrollChild(IF)Z
    move-result v4
    if-eqz v4, :L6
  .line 506
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredWidth()I
    move-result v4
    div-int/lit8 v4, v4, 2
    int-to-float v4, v4
  .line 507
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getMeasuredHeight()I
    move-result v5
    div-int/lit8 v5, v5, 2
    int-to-float v5, v5
  .line 508
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setPivotX(F)V
  .line 509
    invoke-virtual { v3, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setPivotY(F)V
  .line 510
    sget v4, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->OVERSCROLL_MAX_ROTATION:F
    neg-float v4, v4
    mul-float/2addr v4, v2
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setRotationY(F)V
  .line 511
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpg-float v2, v2, v6
    if-gez v2, :L5
    const/4 v2, 1
  :L3
    invoke-virtual { v3, v4, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setOverScrollAmount(FZ)V
  :L4
  .line 517
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getAlpha()F
    move-result v2
  .line 520
    cmpl-float v2, v2, v6
    if-nez v2, :L7
  .line 521
    const/4 v2, 4
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setVisibility(I)V
    goto :L1
  :L5
    move v2, v1
  .line 511
    goto :L3
  :L6
  .line 513
    invoke-virtual { v3, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setRotationY(F)V
  .line 514
    invoke-virtual { v3, v6, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setOverScrollAmount(FZ)V
    goto :L4
  :L7
  .line 522
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getVisibility()I
    move-result v2
    if-eqz v2, :L1
  .line 523
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setVisibility(I)V
    goto :L1
  :L8
  .line 527
    return-void
.end method

.method public sendAccessibilityEvent(I)V
  .registers 3
  .prologue
  .line 177
    const/16 v0, 4096
    if-ne p1, v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isPageMoving()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 178
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->sendAccessibilityEvent(I)V
  :L1
  .line 180
    return-void
.end method

.method setAddWidgetEnabled(Z)V
  .registers 4
  .prologue
  .line 799
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mAddWidgetView:Landroid/view/View;
    if-eqz v0, :L1
    if-eqz p1, :L1
  .line 800
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mAddWidgetView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addView(Landroid/view/View;I)V
  .line 803
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mLastWidthMeasureSpec:I
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mLastHeightMeasureSpec:I
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->measure(II)V
  .line 805
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCurrentPage:I
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setCurrentPage(I)V
  .line 806
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mAddWidgetView:Landroid/view/View;
  :L0
  .line 814
    return-void
  :L1
  .line 807
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mAddWidgetView:Landroid/view/View;
    if-nez v0, :L0
    if-nez p1, :L0
  .line 808
    const v0, 1279983617
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 809
    if-eqz v0, :L0
  .line 810
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mAddWidgetView:Landroid/view/View;
  .line 811
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->removeView(Landroid/view/View;)V
    goto :L0
.end method

.method setBouncerAnimationDuration(I)V
  .registers 2
  .prologue
  .line 747
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBouncerZoomInOutDuration:I
  .line 748
    return-void
.end method

.method public setCallbacks(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;)V
  .registers 2
  .prologue
  .line 237
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
  .line 238
    return-void
.end method

.method setCurrentPage(I)V
  .registers 2
  .prologue
  .line 599
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setCurrentPage(I)V
  .line 600
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->updateWidgetFramesImportantForAccessibility()V
  .line 601
    return-void
.end method

.method public setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .registers 2
  .prologue
  .line 122
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 123
    return-void
.end method

.method protected setPageHoveringOverDeleteDropTarget(IZ)V
  .registers 4
  .prologue
  .line 732
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 733
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setIsHoveringOverDeleteDropTarget(Z)V
  .line 734
    return-void
.end method

.method public setViewStateManager(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)V
  .registers 2
  .prologue
  .line 118
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
  .line 119
    return-void
.end method

.method public setWidgetToResetOnPageFadeOut(I)V
  .registers 2
  .prologue
  .line 622
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mWidgetToResetAfterFadeOut:I
  .line 623
    return-void
.end method

.method protected shouldSetTopAlignedPivotForWidget(I)Z
  .registers 3
  .prologue
  .line 828
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isCameraPage(I)Z
    move-result v0
    if-nez v0, :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->shouldSetTopAlignedPivotForWidget(I)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public showInitialPageHints()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 583
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mShowingInitialHints:Z
  .line 584
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v1
  .line 585
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L3
  .line 586
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v2
  .line 587
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCurrentPage:I
    if-eq v0, v3, :L2
  .line 588
    const v3, 1058642330
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setBackgroundAlpha(F)V
  .line 589
    invoke-virtual { v2, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setContentAlpha(F)V
  :L1
  .line 585
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 591
    invoke-virtual { v2, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setBackgroundAlpha(F)V
  .line 592
    const/high16 v3, 0x3f800000
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setContentAlpha(F)V
    goto :L1
  :L3
  .line 595
    return-void
.end method

.method showOutlinesAndSidePages()V
  .registers 2
  .prologue
  .line 575
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->animateOutlinesAndSidePages(Z)V
  .line 576
    return-void
.end method

.method public showPagingFeedback()V
  .registers 1
  .prologue
  .line 222
    return-void
.end method

.method zoomInFromBouncer()V
  .registers 9
  .prologue
    const/4 v7, 1
    const/4 v6, 0
    const/high16 v5, 0x3f800000
  .line 752
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 753
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  :L0
  .line 755
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getCurrentPage()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
  .line 756
    invoke-virtual { v0 }, Landroid/view/View;->getScaleX()F
    move-result v1
    cmpg-float v1, v1, v5
    if-ltz v1, :L1
    invoke-virtual { v0 }, Landroid/view/View;->getScaleY()F
    move-result v1
    cmpg-float v1, v1, v5
    if-gez v1, :L2
  :L1
  .line 757
    new-instance v1, Landroid/animation/AnimatorSet;
    invoke-direct { v1 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
  .line 758
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    const/4 v2, 2
    new-array v2, v2, [Landroid/animation/Animator;
    const-string v3, "scaleX"
    new-array v4, v7, [F
    aput v5, v4, v6
  .line 759
    invoke-static { v0, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
    aput-object v3, v2, v6
    const-string v3, "scaleY"
    new-array v4, v7, [F
    aput v5, v4, v6
  .line 760
    invoke-static { v0, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
    aput-object v3, v2, v7
  .line 758
    invoke-virtual { v1, v2 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 761
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBouncerZoomInOutDuration:I
    int-to-long v2, v2
    invoke-virtual { v1, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 762
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v3, 0x3fc00000
    invoke-direct { v2, v3 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v1, v2 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 763
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v1 }, Landroid/animation/AnimatorSet;->start()V
  :L2
  .line 765
    instance-of v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-eqz v1, :L3
  .line 766
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onBouncerShowing(Z)V
  :L3
  .line 768
    return-void
.end method

.method zoomOutToBouncer()V
  .registers 9
  .prologue
    const/high16 v3, 0x3f800000
    const/4 v2, 0
    const/4 v7, 0
    const/4 v6, 1
  .line 772
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 773
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  :L0
  .line 775
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getCurrentPage()I
    move-result v1
  .line 776
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
  .line 777
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->shouldSetTopAlignedPivotForWidget(I)Z
    move-result v1
    if-eqz v1, :L1
  .line 778
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotY(F)V
  .line 781
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 782
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  :L1
  .line 784
    invoke-virtual { v0 }, Landroid/view/View;->getScaleX()F
    move-result v1
    cmpg-float v1, v1, v3
    if-ltz v1, :L2
    invoke-virtual { v0 }, Landroid/view/View;->getScaleY()F
    move-result v1
    cmpg-float v1, v1, v3
    if-ltz v1, :L2
  .line 785
    new-instance v1, Landroid/animation/AnimatorSet;
    invoke-direct { v1 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
  .line 786
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    const/4 v2, 2
    new-array v2, v2, [Landroid/animation/Animator;
    const-string v3, "scaleX"
    new-array v4, v6, [F
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->BOUNCER_SCALE_FACTOR:F
    aput v5, v4, v7
  .line 787
    invoke-static { v0, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
    aput-object v3, v2, v7
    const-string v3, "scaleY"
    new-array v4, v6, [F
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->BOUNCER_SCALE_FACTOR:F
    aput v5, v4, v7
  .line 788
    invoke-static { v0, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
    aput-object v3, v2, v6
  .line 786
    invoke-virtual { v1, v2 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 789
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mBouncerZoomInOutDuration:I
    int-to-long v2, v2
    invoke-virtual { v1, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 790
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v3, 0x3fc00000
    invoke-direct { v2, v3 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v1, v2 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 791
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v1 }, Landroid/animation/AnimatorSet;->start()V
  :L2
  .line 793
    instance-of v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-eqz v1, :L3
  .line 794
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onBouncerShowing(Z)V
  :L3
  .line 796
    return-void
.end method
