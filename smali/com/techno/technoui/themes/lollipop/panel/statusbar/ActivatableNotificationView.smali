.class public abstract Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;
  }
.end annotation

.field private final static ACTIVATE_ANIMATION_LENGTH:I = 220

.field private final static ACTIVATE_INVERSE_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private final static ACTIVATE_INVERSE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private final static ALPHA_ANIMATION_END:F = 0.0F

.field private final static BACKGROUND_ANIMATION_LENGTH_MS:I = 220

.field private final static DARK_ANIMATION_LENGTH:I = 170

.field private final static DARK_EXIT_SCALE_START:F = 0.93F

.field private final static DOUBLETAP_TIMEOUT_MS:J = 1200L

.field private final static HORIZONTAL_ANIMATION_END:F = 0.2F

.field private final static HORIZONTAL_ANIMATION_START:F = 1.0F

.field private final static HORIZONTAL_COLLAPSED_REST_PARTIAL:F = 0.05F

.field private final static VERTICAL_ANIMATION_START:F = 1.0F

.field private mActivated:Z

.field private mAnimationTranslationY:F

.field private mAppearAnimationFilter:Landroid/graphics/PorterDuffColorFilter;

.field private mAppearAnimationFraction:F

.field private mAppearAnimationRect:Landroid/graphics/RectF;

.field private mAppearAnimationTranslation:F

.field private mAppearAnimator:Landroid/animation/ValueAnimator;

.field private mAppearPaint:Landroid/graphics/Paint;

.field private mBackgroundAnimator:Landroid/animation/ObjectAnimator;

.field private mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;

.field private mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;

.field private mBgTint:I

.field private mCurrentAlphaInterpolator:Landroid/view/animation/Interpolator;

.field private mCurrentAppearInterpolator:Landroid/view/animation/Interpolator;

.field private mDark:Z

.field private mDimmed:Z

.field private mDownX:F

.field private mDownY:F

.field private mDrawingAppearAnimation:Z

.field private final mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mIsBelowSpeedBump:Z

.field private final mLegacyColor:I

.field private final mLinearInterpolator:Landroid/view/animation/Interpolator;

.field private final mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private final mLowPriorityColor:I

.field private final mLowPriorityRippleColor:I

.field private final mNormalColor:I

.field private final mNormalRippleColor:I

.field private mOnActivatedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;

.field private final mRoundedRectCornerRadius:I

.field private mShowingLegacyBackground:Z

.field private final mSlowOutFastInInterpolator:Landroid/view/animation/Interpolator;

.field private final mSlowOutLinearInInterpolator:Landroid/view/animation/Interpolator;

.field private final mTapTimeoutRunnable:Ljava/lang/Runnable;

.field private final mTintedRippleColor:I

.field private final mTouchSlop:F

.method static constructor <clinit>()V
  .registers 5
  .prologue
    const/high16 v4, 0x3f800000
    const/high16 v3, 0x3f000000
    const/4 v2, 0
  .line 91
    new-instance v0, Landroid/view/animation/PathInterpolator;
    const v1, 1058642330
    invoke-direct { v0, v1, v2, v3, v4 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->ACTIVATE_INVERSE_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 93
    new-instance v0, Landroid/view/animation/PathInterpolator;
    invoke-direct { v0, v2, v2, v3, v4 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->ACTIVATE_INVERSE_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 9
  .prologue
    const v5, 1061997773
    const/4 v4, 0
    const/high16 v3, 0x3f800000
    const/4 v2, 0
  .line 143
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 102
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBgTint:I
  .line 128
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationRect:Landroid/graphics/RectF;
  .line 132
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearPaint:Landroid/graphics/Paint;
  .line 134
    const/high16 v0, 0xbf800000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
  .line 180
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTapTimeoutRunnable:Ljava/lang/Runnable;
  .line 144
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTouchSlop:F
  .line 145
    const v0, 17563661
  .line 146
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 147
    new-instance v0, Landroid/view/animation/PathInterpolator;
    const v1, 1058642330
    invoke-direct { v0, v5, v4, v1, v3 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mSlowOutFastInInterpolator:Landroid/view/animation/Interpolator;
  .line 148
    const v0, 17563662
  .line 149
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 150
    new-instance v0, Landroid/view/animation/PathInterpolator;
    invoke-direct { v0, v5, v4, v3, v3 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mSlowOutLinearInInterpolator:Landroid/view/animation/Interpolator;
  .line 151
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearInterpolator:Landroid/view/animation/Interpolator;
  .line 152
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setClipChildren(Z)V
  .line 153
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setClipToPadding(Z)V
  .line 154
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v0, v2, v1 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFilter:Landroid/graphics/PorterDuffColorFilter;
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_material_rounded_rect_radius:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mRoundedRectCornerRadius:I
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_legacy_background_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLegacyColor:I
  .line 158
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_material_background_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mNormalColor:I
  .line 159
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_material_background_low_priority_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLowPriorityColor:I
  .line 161
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_ripple_tinted_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTintedRippleColor:I
  .line 163
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_ripple_color_low_priority:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLowPriorityRippleColor:I
  .line 165
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->notification_ripple_untinted_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mNormalRippleColor:I
  .line 167
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Z
  .registers 2
  .prologue
  .line 49
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    return-object v0
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    return-object p1
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;F)F
  .registers 2
  .prologue
  .line 49
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
    return p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 1
  .prologue
  .line 49
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateAppearAnimationAlpha()V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 1
  .prologue
  .line 49
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateAppearRect()V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Z)V
  .registers 2
  .prologue
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->enableAppearDrawing(Z)V
    return-void
.end method

.method private cancelFadeAnimations()V
  .registers 2
  .prologue
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L0
  .line 494
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 498
    return-void
.end method

.method private drawAppearRect(Landroid/graphics/Canvas;)V
  .registers 6
  .prologue
  .line 732
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 733
    const/4 v0, 0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationTranslation:F
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 734
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationRect:Landroid/graphics/RectF;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mRoundedRectCornerRadius:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mRoundedRectCornerRadius:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 736
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 737
    return-void
.end method

.method private enableAppearDrawing(Z)V
  .registers 7
  .prologue
  .line 701
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDrawingAppearAnimation:Z
    if-eq p1, v0, :L0
  .line 702
    if-eqz p1, :L3
  .line 703
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getWidth()I
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getActualHeight()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 720
    return-void
  :L1
  .line 708
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getActualHeight()I
    move-result v1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 710
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 711
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->draw(Landroid/graphics/Canvas;)V
  .line 712
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearPaint:Landroid/graphics/Paint;
    new-instance v2, Landroid/graphics/BitmapShader;
    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct { v2, v0, v3, v4 }, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  :L2
  .line 717
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDrawingAppearAnimation:Z
  .line 718
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->invalidate()V
    goto :L0
  :L3
  .line 715
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearPaint:Landroid/graphics/Paint;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    goto :L2
.end method

.method private fadeDimmedBackground()V
  .registers 8
  .prologue
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    const/4 v6, 0
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 438
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L4
  .line 439
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  :L0
  .line 443
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L5
    move v0, v1
  :L1
  .line 444
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v3, :L6
  :L2
  .line 445
    const/16 v1, 220
  .line 447
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v3, :L9
  .line 448
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v3
  .line 449
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    long-to-int v0, v0
  .line 450
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->removeAllListeners()V
  .line 451
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->cancel()V
  .line 452
    if-gtz v0, :L7
  .line 453
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackground()V
  :L3
  .line 474
    return-void
  :L4
  .line 441
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
    goto :L0
  :L5
    move v0, v2
  .line 443
    goto :L1
  :L6
    move v2, v1
  .line 444
    goto :L2
  :L7
    move v1, v0
  :L8
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setAlpha(F)V
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;
    const/4 v5, 2
    new-array v5, v5, [F
    aput v3, v5, v6
    const/4 v3, 1
    aput v2, v5, v3
  .line 459
    invoke-static { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v2 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 473
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
    goto :L3
  :L9
    move v3, v0
    goto :L8
.end method

.method private fadeInFromDark(J)V
  .registers 8
  .prologue
    const/high16 v4, 0x40000000
    const v3, 1064178811
    const/high16 v2, 0x3f800000
  .line 407
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
  :L0
  .line 408
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 409
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 410
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getActualHeight()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 411
    invoke-virtual { v0, v3 }, Landroid/view/View;->setScaleX(F)V
  .line 412
    invoke-virtual { v0, v3 }, Landroid/view/View;->setScaleY(F)V
  .line 413
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 414
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 415
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 416
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const-wide/16 v2, 170
  .line 417
    invoke-virtual { v1, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 418
    invoke-virtual { v1, p1, p2 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 419
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Landroid/view/View;)V
  .line 420
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 429
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 430
    return-void
  :L1
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    goto :L0
.end method

.method private getBackgroundColor()I
  .registers 2
  .prologue
  .line 670
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBgTint:I
    if-eqz v0, :L1
  .line 671
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBgTint:I
  :L0
  .line 677
    return v0
  :L1
  .line 672
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mShowingLegacyBackground:Z
    if-eqz v0, :L2
  .line 673
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLegacyColor:I
    goto :L0
  :L2
  .line 674
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mIsBelowSpeedBump:Z
    if-eqz v0, :L3
  .line 675
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLowPriorityColor:I
    goto :L0
  :L3
  .line 677
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mNormalColor:I
    goto :L0
.end method

.method private getRippleColor()I
  .registers 2
  .prologue
  .line 682
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBgTint:I
    if-eqz v0, :L1
  .line 683
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTintedRippleColor:I
  :L0
  .line 689
    return v0
  :L1
  .line 684
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mShowingLegacyBackground:Z
    if-eqz v0, :L2
  .line 685
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTintedRippleColor:I
    goto :L0
  :L2
  .line 686
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mIsBelowSpeedBump:Z
    if-eqz v0, :L3
  .line 687
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLowPriorityRippleColor:I
    goto :L0
  :L3
  .line 689
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mNormalRippleColor:I
    goto :L0
.end method

.method private handleTouchEventDimmed(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v0, 0
    const/4 v1, 1
  .line 214
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 215
    packed-switch v2, :L8
  :L0
    move v0, v1
  :L1
  .line 250
    return v0
  :L2
  .line 217
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDownX:F
  .line 218
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDownY:F
  .line 219
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDownY:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getActualHeight()I
    move-result v3
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-lez v2, :L0
    goto :L1
  :L3
  .line 224
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->isWithinTouchSlop(Landroid/view/MotionEvent;)Z
    move-result v2
    if-nez v2, :L0
  .line 225
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->makeInactive(Z)V
    goto :L1
  :L4
  .line 230
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->isWithinTouchSlop(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L6
  .line 231
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mActivated:Z
    if-nez v0, :L5
  .line 232
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->makeActive()V
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTapTimeoutRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 1200
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L5
  .line 235
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->performClick()Z
    move-result v0
  .line 236
    if-eqz v0, :L0
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTapTimeoutRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->removeCallbacks(Ljava/lang/Runnable;)Z
    goto :L0
  :L6
  .line 241
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->makeInactive(Z)V
    goto :L0
  :L7
  .line 245
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->makeInactive(Z)V
    goto :L0
  .line 215
  :L8
  .packed-switch 0
    :L2
    :L4
    :L3
    :L7
  .end packed-switch
.end method

.method private isWithinTouchSlop(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 330
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDownX:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTouchSlop:F
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 331
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDownY:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTouchSlop:F
    cmpg-float v0, v0, v1
    if-gez v0, :L1
    const/4 v0, 1
  :L0
  .line 330
    return v0
  :L1
  .line 331
    const/4 v0, 0
    goto :L0
.end method

.method private makeActive()V
  .registers 2
  .prologue
  .line 254
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startActivateAnimation(Z)V
  .line 255
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mActivated:Z
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mOnActivatedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;
    if-eqz v0, :L0
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mOnActivatedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;->onActivated(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  :L0
  .line 259
    return-void
.end method

.method private startActivateAnimation(Z)V
  .registers 12
  .prologue
    const-wide/16 v8, 220
    const/high16 v4, 0x3f800000
    const/4 v3, 0
  .line 262
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->isAttachedToWindow()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 307
    return-void
  :L1
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 266
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->getActualHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
  .line 267
    mul-int v2, v0, v0
    mul-int v5, v1, v1
    add-int/2addr v2, v5
    int-to-double v6, v2
    invoke-static { v6, v7 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v6
    double-to-float v2, v6
  .line 269
    if-eqz p1, :L6
  .line 270
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-static { v5, v0, v1, v2, v3 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object v0
  :L2
  .line 276
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 279
    if-nez p1, :L7
  .line 280
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 281
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  :L3
  .line 286
    invoke-virtual { v0, v2 }, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 287
    invoke-virtual { v0, v8, v9 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 288
    if-eqz p1, :L8
  .line 289
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setAlpha(F)V
  .line 290
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$2;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
    invoke-virtual { v0, v2 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 298
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L4
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
  .line 304
    if-eqz p1, :L9
    move v0, v3
  :L5
    invoke-virtual { v2, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 305
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 306
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto :L0
  :L6
  .line 273
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-static { v5, v0, v1, v3, v2 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object v0
    goto :L2
  :L7
  .line 283
    sget-object v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->ACTIVATE_INVERSE_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 284
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->ACTIVATE_INVERSE_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;
    goto :L3
  :L8
  .line 300
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    const v5, 1053609165
    invoke-virtual { v2, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setAlpha(F)V
  .line 301
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
    goto :L4
  :L9
    move v0, v4
  .line 304
    goto :L5
.end method

.method private startAppearAnimation(ZFJJLjava/lang/Runnable;)V
  .registers 13
  .prologue
    const/high16 v0, 0x3f800000
    const/4 v1, 0
  .line 543
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    if-eqz v2, :L0
  .line 544
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getActualHeight()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v2, p2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAnimationTranslationY:F
  .line 547
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
    const/high16 v3, 0xbf800000
    cmpl-float v2, v2, v3
    if-nez v2, :L1
  .line 549
    if-eqz p1, :L4
  .line 550
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
  .line 551
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAnimationTranslationY:F
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationTranslation:F
  :L1
  .line 559
    if-eqz p1, :L5
  .line 560
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mSlowOutFastInInterpolator:Landroid/view/animation/Interpolator;
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAppearInterpolator:Landroid/view/animation/Interpolator;
  .line 561
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAlphaInterpolator:Landroid/view/animation/Interpolator;
  :L2
  .line 568
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
    aput v3, v1, v2
    const/4 v2, 1
    aput v0, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
  .line 570
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 571
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    long-to-float v2, p5
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
    sub-float v0, v3, v0
  .line 572
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    mul-float/2addr v0, v2
    float-to-long v2, v0
  .line 571
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 573
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 582
    const-wide/16 v0, 0
    cmp-long v0, p3, v0
    if-lez v0, :L3
  .line 584
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateAppearAnimationAlpha()V
  .line 585
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateAppearRect()V
  .line 586
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0, p3, p4 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  :L3
  .line 588
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;
    invoke-direct { v1, p0, p7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 613
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 614
    return-void
  :L4
  .line 553
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
  .line 554
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationTranslation:F
    goto :L1
  :L5
  .line 564
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAppearInterpolator:Landroid/view/animation/Interpolator;
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mSlowOutLinearInInterpolator:Landroid/view/animation/Interpolator;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAlphaInterpolator:Landroid/view/animation/Interpolator;
    move v0, v1
  .line 566
    goto :L2
.end method

.method private updateAppearAnimationAlpha()V
  .registers 5
  .prologue
    const/high16 v3, 0x3f800000
  .line 655
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getBackgroundColor()I
    move-result v0
  .line 656
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 657
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
  .line 658
    div-float/2addr v1, v3
  .line 659
    invoke-static { v3, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 660
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAlphaInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v2, v1 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v1
  .line 661
    const/high16 v2, 0x437f0000
    sub-float v1, v3, v1
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 662
    invoke-static { v0 }, Landroid/graphics/Color;->red(I)I
    move-result v2
    invoke-static { v0 }, Landroid/graphics/Color;->green(I)I
    move-result v3
  .line 663
    invoke-static { v0 }, Landroid/graphics/Color;->blue(I)I
    move-result v0
  .line 661
    invoke-static { v1, v2, v3, v0 }, Landroid/graphics/Color;->argb(IIII)I
    move-result v0
  .line 664
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v1, v0, v2 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFilter:Landroid/graphics/PorterDuffColorFilter;
  .line 665
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFilter:Landroid/graphics/PorterDuffColorFilter;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  :L0
  .line 667
    return-void
.end method

.method private updateAppearRect()V
  .registers 10
  .prologue
    const v8, 1036831949
    const/high16 v7, 0x3f800000
    const/4 v6, 0
  .line 617
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationFraction:F
    sub-float v0, v7, v0
  .line 618
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAppearInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v1, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v1
  .line 619
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAnimationTranslationY:F
    mul-float/2addr v1, v2
  .line 620
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationTranslation:F
  .line 623
    sub-float v2, v0, v6
    const v3, 1061997773
    div-float/2addr v2, v3
  .line 625
    invoke-static { v6, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    invoke-static { v7, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
  .line 626
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAppearInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v3, v2 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v2
  .line 627
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getWidth()I
    move-result v3
    int-to-float v3, v3
    const v4, 1056125747
    mul-float/2addr v3, v4
    mul-float/2addr v2, v3
  .line 629
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getWidth()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v3, v2
  .line 632
    sub-float/2addr v0, v6
    div-float/2addr v0, v7
  .line 634
    invoke-static { v6, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 635
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mCurrentAppearInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v4, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v4
  .line 639
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getActualHeight()I
    move-result v0
  .line 640
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAnimationTranslationY:F
    cmpl-float v5, v5, v6
    if-lez v5, :L1
  .line 641
    int-to-float v0, v0
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAnimationTranslationY:F
    mul-float/2addr v5, v4
    mul-float/2addr v5, v8
    sub-float/2addr v0, v5
    sub-float/2addr v0, v1
  .line 643
    mul-float v1, v0, v4
  :L0
  .line 649
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationRect:Landroid/graphics/RectF;
    invoke-virtual { v4, v2, v1, v3, v0 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 650
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationTranslation:F
    add-float/2addr v1, v4
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAppearAnimationTranslation:F
    add-float/2addr v0, v4
    invoke-virtual { p0, v2, v1, v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setOutlineRect(FFFF)V
  .line 652
    return-void
  :L1
  .line 645
    int-to-float v5, v0
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mAnimationTranslationY:F
    add-float/2addr v5, v6
    mul-float/2addr v5, v4
    mul-float/2addr v5, v8
    sub-float v1, v5, v1
  .line 647
    int-to-float v0, v0
    sub-float v5, v7, v4
    mul-float/2addr v0, v5
    mul-float/2addr v4, v1
    add-float/2addr v0, v4
    goto :L0
.end method

.method private updateBackground()V
  .registers 4
  .prologue
    const/4 v2, 0
    const/4 v1, 4
  .line 477
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->cancelFadeAnimations()V
  .line 478
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDark:Z
    if-eqz v0, :L1
  .line 479
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 480
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  :L0
  .line 490
    return-void
  :L1
  .line 481
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L2
  .line 482
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 483
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
    goto :L0
  :L2
  .line 485
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 487
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setAlpha(F)V
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTapTimeoutRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->removeCallbacks(Ljava/lang/Runnable;)Z
    goto :L0
.end method

.method private updateBackgroundTint()V
  .registers 4
  .prologue
  .line 391
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getBackgroundColor()I
    move-result v0
  .line 392
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getRippleColor()I
    move-result v1
  .line 393
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mNormalColor:I
    if-ne v0, v2, :L0
  .line 395
    const/4 v0, 0
  :L0
  .line 397
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setTint(I)V
  .line 398
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setTint(I)V
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setRippleColor(I)V
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setRippleColor(I)V
  .line 401
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 3
  .prologue
  .line 724
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDrawingAppearAnimation:Z
    if-nez v0, :L1
  .line 725
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->dispatchDraw(Landroid/graphics/Canvas;)V
  :L0
  .line 729
    return-void
  :L1
  .line 727
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->drawAppearRect(Landroid/graphics/Canvas;)V
    goto :L0
.end method

.method public drawableHotspotChanged(FF)V
  .registers 4
  .prologue
  .line 198
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-nez v0, :L0
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->drawableHotspotChanged(FF)V
  :L0
  .line 201
    return-void
.end method

.method protected drawableStateChanged()V
  .registers 3
  .prologue
  .line 205
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->drawableStateChanged()V
  .line 206
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L1
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getDrawableState()[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setState([I)V
  :L0
  .line 211
    return-void
  :L1
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getDrawableState()[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setState([I)V
    goto :L0
.end method

.method public makeInactive(Z)V
  .registers 4
  .prologue
  .line 313
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mActivated:Z
    if-eqz v0, :L1
  .line 314
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L0
  .line 315
    if-eqz p1, :L3
  .line 316
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startActivateAnimation(Z)V
  :L0
  .line 321
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mActivated:Z
  :L1
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mOnActivatedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;
    if-eqz v0, :L2
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mOnActivatedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;->onActivationReset(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  :L2
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mTapTimeoutRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 327
    return-void
  :L3
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
    goto :L0
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 171
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->onFinishInflate()V
  .line 172
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->backgroundNormal:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
  .line 173
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->backgroundDimmed:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->notification_material_bg:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setCustomBackground(I)V
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->notification_material_bg_dim:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setCustomBackground(I)V
  .line 176
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackground()V
  .line 177
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackgroundTint()V
  .line 178
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 7
  .prologue
  .line 502
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->onLayout(ZIIII)V
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setPivotX(F)V
  .line 504
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 189
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L1
  .line 190
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->handleTouchEventDimmed(Landroid/view/MotionEvent;)Z
    move-result v0
  :L0
  .line 192
    return v0
  :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method

.method public performAddAnimation(JJ)V
  .registers 14
  .prologue
    const/4 v2, 1
  .line 535
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->enableAppearDrawing(Z)V
  .line 536
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDrawingAppearAnimation:Z
    if-eqz v0, :L0
  .line 537
    const/high16 v3, 0xbf800000
    const/4 v8, 0
    move-object v1, p0
    move-wide v4, p1
    move-wide v6, p3
    invoke-direct/range { v1 .. v8 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startAppearAnimation(ZFJJLjava/lang/Runnable;)V
  :L0
  .line 539
    return-void
.end method

.method public performRemoveAnimation(JFLjava/lang/Runnable;)V
  .registers 14
  .prologue
  .line 524
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->enableAppearDrawing(Z)V
  .line 525
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDrawingAppearAnimation:Z
    if-eqz v0, :L1
  .line 526
    const/4 v2, 0
    const-wide/16 v4, 0
    move-object v1, p0
    move v3, p3
    move-wide v6, p1
    move-object v8, p4
    invoke-direct/range { v1 .. v8 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startAppearAnimation(ZFJJLjava/lang/Runnable;)V
  :L0
  .line 531
    return-void
  :L1
  .line 528
    if-eqz p4, :L0
  .line 529
    invoke-interface { p4 }, Ljava/lang/Runnable;->run()V
    goto :L0
.end method

.method public reset()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 744
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setTintColor(I)V
  .line 745
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setShowingLegacyBackground(Z)V
  .line 746
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setBelowSpeedBump(Z)V
  .line 747
    return-void
.end method

.method public setActualHeight(IZ)V
  .registers 4
  .prologue
  .line 508
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->setActualHeight(IZ)V
  .line 509
    div-int/lit8 v0, p1, 2
    int-to-float v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setPivotY(F)V
  .line 510
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setActualHeight(I)V
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setActualHeight(I)V
  .line 512
    return-void
.end method

.method public setBelowSpeedBump(Z)V
  .registers 3
  .prologue
  .line 375
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->setBelowSpeedBump(Z)V
  .line 376
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mIsBelowSpeedBump:Z
    if-eq p1, v0, :L0
  .line 377
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mIsBelowSpeedBump:Z
  .line 378
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackgroundTint()V
  :L0
  .line 380
    return-void
.end method

.method public setClipTopAmount(I)V
  .registers 3
  .prologue
  .line 516
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->setClipTopAmount(I)V
  .line 517
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setClipTopAmount(I)V
  .line 518
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setClipTopAmount(I)V
  .line 519
    return-void
.end method

.method public setDark(ZZJ)V
  .registers 8
  .prologue
    const/4 v2, 4
    const/4 v1, 0
  .line 346
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->setDark(ZZJ)V
  .line 347
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDark:Z
    if-ne v0, p1, :L1
  :L0
  .line 366
    return-void
  :L1
  .line 350
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDark:Z
  .line 351
    if-nez p1, :L5
    if-eqz p2, :L5
  .line 352
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mActivated:Z
    if-eqz v0, :L3
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  :L2
  .line 362
    invoke-direct { p0, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->fadeInFromDark(J)V
    goto :L0
  :L3
  .line 355
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eqz v0, :L4
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
    goto :L2
  :L4
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundDimmed:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBackgroundNormal:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
    goto :L2
  :L5
  .line 364
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackground()V
    goto :L0
.end method

.method public setDimmed(ZZ)V
  .registers 4
  .prologue
  .line 335
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
    if-eq v0, p1, :L0
  .line 336
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mDimmed:Z
  .line 337
    if-eqz p2, :L1
  .line 338
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->fadeDimmedBackground()V
  :L0
  .line 343
    return-void
  :L1
  .line 340
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackground()V
    goto :L0
.end method

.method public setOnActivatedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;)V
  .registers 2
  .prologue
  .line 740
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mOnActivatedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$OnActivatedListener;
  .line 741
    return-void
.end method

.method public setShowingLegacyBackground(Z)V
  .registers 2
  .prologue
  .line 369
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mShowingLegacyBackground:Z
  .line 370
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackgroundTint()V
  .line 371
    return-void
.end method

.method public setTintColor(I)V
  .registers 2
  .prologue
  .line 386
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->mBgTint:I
  .line 387
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->updateBackgroundTint()V
  .line 388
    return-void
.end method
