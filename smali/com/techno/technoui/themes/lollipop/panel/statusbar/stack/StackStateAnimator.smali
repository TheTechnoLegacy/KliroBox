.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
.super Ljava/lang/Object;
.source "StackStateAnimator.java"

.field public final static ANIMATION_DELAY_PER_ELEMENT_DARK:I = 24

.field public final static ANIMATION_DELAY_PER_ELEMENT_GO_TO_FULL_SHADE:I = 48

.field public final static ANIMATION_DELAY_PER_ELEMENT_INTERRUPTING:I = 80

.field public final static ANIMATION_DELAY_PER_ELEMENT_MANUAL:I = 32

.field public final static ANIMATION_DURATION_APPEAR_DISAPPEAR:I = 464

.field public final static ANIMATION_DURATION_DIMMED_ACTIVATED:I = 220

.field public final static ANIMATION_DURATION_GO_TO_FULL_SHADE:I = 448

.field public final static ANIMATION_DURATION_STANDARD:I = 360

.field private final static DELAY_EFFECT_MAX_INDEX_DIFFERENCE:I = 2

.field private final static TAG_ANIMATOR_ALPHA:I

.field private final static TAG_ANIMATOR_HEIGHT:I

.field private final static TAG_ANIMATOR_SCALE:I

.field private final static TAG_ANIMATOR_TOP_INSET:I

.field private final static TAG_ANIMATOR_TRANSLATION_Y:I

.field private final static TAG_ANIMATOR_TRANSLATION_Z:I

.field private final static TAG_END_ALPHA:I

.field private final static TAG_END_HEIGHT:I

.field private final static TAG_END_SCALE:I

.field private final static TAG_END_TOP_INSET:I

.field private final static TAG_END_TRANSLATION_Y:I

.field private final static TAG_END_TRANSLATION_Z:I

.field private final static TAG_START_ALPHA:I

.field private final static TAG_START_HEIGHT:I

.field private final static TAG_START_SCALE:I

.field private final static TAG_START_TOP_INSET:I

.field private final static TAG_START_TRANSLATION_Y:I

.field private final static TAG_START_TRANSLATION_Z:I

.field private mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;

.field private mAnimationListenerPool:Ljava/util/Stack;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Stack",
      "<",
      "Landroid/animation/AnimatorListenerAdapter;",
      ">;"
    }
  .end annotation
.end field

.field private mAnimatorSet:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set",
      "<",
      "Landroid/animation/Animator;",
      ">;"
    }
  .end annotation
.end field

.field private mBottomOverScrollAnimator:Landroid/animation/ValueAnimator;

.field private mCurrentAdditionalDelay:J

.field private mCurrentLastNotAddedIndex:I

.field private mCurrentLength:J

.field private final mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private final mGoToFullShadeAppearingTranslation:I

.field public mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;

.field private mNewAddChildren:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mNewEvents:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;",
      ">;"
    }
  .end annotation
.end field

.field private mTopOverScrollAnimator:Landroid/animation/ValueAnimator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 52
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->translation_y_animator_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Y:I
  .line 53
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->translation_z_animator_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Z:I
  .line 54
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->scale_animator_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_SCALE:I
  .line 55
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->alpha_animator_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_ALPHA:I
  .line 56
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->height_animator_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_HEIGHT:I
  .line 57
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->top_inset_animator_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TOP_INSET:I
  .line 58
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->translation_y_animator_end_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Y:I
  .line 59
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->translation_z_animator_end_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Z:I
  .line 60
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->scale_animator_end_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_SCALE:I
  .line 61
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->alpha_animator_end_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_ALPHA:I
  .line 62
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->height_animator_end_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_HEIGHT:I
  .line 63
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->top_inset_animator_end_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TOP_INSET:I
  .line 64
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->translation_y_animator_start_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Y:I
  .line 65
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->translation_z_animator_start_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Z:I
  .line 66
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->scale_animator_start_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_SCALE:I
  .line 67
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->alpha_animator_start_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_ALPHA:I
  .line 68
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->height_animator_start_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_HEIGHT:I
  .line 69
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->top_inset_animator_start_value_tag:I
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TOP_INSET:I
    return-void
.end method

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .registers 4
  .prologue
  .line 89
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 74
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewEvents:Ljava/util/ArrayList;
  .line 76
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewAddChildren:Ljava/util/ArrayList;
  .line 77
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimatorSet:Ljava/util/Set;
  .line 78
    new-instance v0, Ljava/util/Stack;
    invoke-direct { v0 }, Ljava/util/Stack;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationListenerPool:Ljava/util/Stack;
  .line 79
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .line 90
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 91
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563661
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 94
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->go_to_full_shade_appearing_translation:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mGoToFullShadeAppearingTranslation:I
  .line 96
    return-void
.end method

.method static synthetic access$000()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_HEIGHT:I
    return v0
.end method

.method static synthetic access$100()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_HEIGHT:I
    return v0
.end method

.method static synthetic access$1000()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Z:I
    return v0
.end method

.method static synthetic access$1100()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Z:I
    return v0
.end method

.method static synthetic access$1200()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Y:I
    return v0
.end method

.method static synthetic access$1300()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Y:I
    return v0
.end method

.method static synthetic access$1400()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Y:I
    return v0
.end method

.method static synthetic access$1500()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_SCALE:I
    return v0
.end method

.method static synthetic access$1600()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_SCALE:I
    return v0
.end method

.method static synthetic access$1700()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_SCALE:I
    return v0
.end method

.method static synthetic access$1800(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;)Ljava/util/Set;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimatorSet:Ljava/util/Set;
    return-object v0
.end method

.method static synthetic access$1900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;)V
  .registers 1
  .prologue
  .line 40
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->onAnimationFinished()V
    return-void
.end method

.method static synthetic access$200()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_HEIGHT:I
    return v0
.end method

.method static synthetic access$2000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;)Ljava/util/Stack;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationListenerPool:Ljava/util/Stack;
    return-object v0
.end method

.method static synthetic access$2102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mTopOverScrollAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$2202(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mBottomOverScrollAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$300()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TOP_INSET:I
    return v0
.end method

.method static synthetic access$400()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TOP_INSET:I
    return v0
.end method

.method static synthetic access$500()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TOP_INSET:I
    return v0
.end method

.method static synthetic access$600()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_ALPHA:I
    return v0
.end method

.method static synthetic access$700()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_ALPHA:I
    return v0
.end method

.method static synthetic access$800()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_ALPHA:I
    return v0
.end method

.method static synthetic access$900()I
  .registers 1
  .prologue
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Z:I
    return v0
.end method

.method private calculateChildAnimationDelay(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)J
  .registers 13
  .prologue
    const/4 v9, 2
    const/4 v7, 0
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDarkEvent:Z
    if-eqz v0, :L1
  .line 268
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->calculateDelayDark(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;)J
    move-result-wide v2
  :L0
  .line 314
    return-wide v2
  :L1
  .line 270
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasGoToFullShadeEvent:Z
    if-eqz v0, :L2
  .line 271
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->calculateDelayGoToFullShade(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;)J
    move-result-wide v2
    goto :L0
  :L2
  .line 273
    const-wide/16 v0, 0
  .line 274
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewEvents:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v8
    move-wide v2, v0
  :L3
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L0
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
  .line 275
    const-wide/16 v4, 80
  .line 276
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    packed-switch v1, :L14
    move-wide v0, v2
  :L4
    move-wide v2, v0
  .line 313
    goto :L3
  :L5
  .line 278
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  .line 279
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->changingView:Landroid/view/View;
  .line 280
    invoke-virtual { p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v0
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  .line 281
    sub-int v0, v1, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
  .line 282
    add-int/lit8 v0, v0, -1
    invoke-static { v9, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v7, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 284
    rsub-int/lit8 v0, v0, 2
    int-to-long v0, v0
    mul-long/2addr v0, v4
  .line 285
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
    goto :L4
  :L6
  .line 289
    const-wide/16 v4, 32
  :L7
  .line 291
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  .line 292
    iget-object v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->viewAfterChangingView:Landroid/view/View;
    if-nez v6, :L11
    const/4 v6, 1
  :L8
  .line 293
    if-eqz v6, :L12
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLastChildNotGone()Landroid/view/View;
    move-result-object v0
  :L9
  .line 298
    invoke-virtual { p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v0
    iget v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  .line 299
    if-lt v1, v6, :L13
  .line 301
    add-int/lit8 v0, v1, 1
  :L10
  .line 303
    sub-int/2addr v0, v6
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
  .line 304
    add-int/lit8 v0, v0, -1
    invoke-static { v9, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v7, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 306
    int-to-long v0, v0
    mul-long/2addr v0, v4
  .line 307
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
    goto :L4
  :L11
    move v6, v7
  .line 292
    goto :L8
  :L12
  .line 295
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->viewAfterChangingView:Landroid/view/View;
    goto :L9
  :L13
    move v0, v1
    goto :L10
  .line 276
  :L14
  .packed-switch 0
    :L5
    :L7
    :L6
  .end packed-switch
.end method

.method private calculateDelayDark(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;)J
  .registers 4
  .prologue
  .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->darkAnimationOriginIndex:I
    const/4 v1, -1
    if-ne v0, v1, :L1
  .line 321
    const/4 v0, 0
  :L0
  .line 328
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
    sub-int/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    mul-int/lit8 v0, v0, 24
    int-to-long v0, v0
    return-wide v0
  :L1
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->darkAnimationOriginIndex:I
    const/4 v1, -2
    if-ne v0, v1, :L2
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->darkAnimationOriginIndex:I
    goto :L0
.end method

.method private calculateDelayGoToFullShade(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;)J
  .registers 6
  .prologue
  .line 332
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
    int-to-float v0, v0
  .line 333
    float-to-double v0, v0
    const-wide v2, 4604480258916220928L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
  .line 334
    const/high16 v1, 0x42400000
    mul-float/2addr v0, v1
    float-to-long v0, v0
    return-wide v0
.end method

.method private cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
  .registers 9
  .prologue
  .line 738
  .line 739
    if-eqz p3, :L0
  .line 742
    invoke-virtual { p3 }, Landroid/animation/ValueAnimator;->getDuration()J
    move-result-wide v0
  .line 743
    invoke-virtual { p3 }, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 742
    invoke-static { v0, v1, p1, p2 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide p1
  .line 744
    invoke-virtual { p3 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 746
    return-wide p1
.end method

.method private findLastNotAddedIndex(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)I
  .registers 7
  .prologue
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v0
  .line 134
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L4
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 137
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v2
  .line 138
    if-eqz v2, :L1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-ne v3, v4, :L2
  :L1
  .line 134
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 141
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewAddChildren:Ljava/util/ArrayList;
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 142
    iget v0, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  :L3
  .line 145
    return v0
  :L4
    const/4 v0, -1
    goto :L3
.end method

.method private static getChildTag(Landroid/view/View;I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Landroid/view/View;",
      "I)TT;"
    }
  .end annotation
  .registers 3
  .prologue
  .line 727
    invoke-virtual { p0, p1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public static getFinalActualHeight(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)I
  .registers 2
  .prologue
  .line 876
    if-nez p0, :L1
  .line 877
    const/4 v0, 0
  :L0
  .line 883
    return v0
  :L1
  .line 879
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_HEIGHT:I
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/ValueAnimator;
  .line 880
    if-nez v0, :L2
  .line 881
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v0
    goto :L0
  :L2
  .line 883
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_HEIGHT:I
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    goto :L0
.end method

.method private getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
  .registers 2
  .prologue
  .line 697
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationListenerPool:Ljava/util/Stack;
    invoke-virtual { v0 }, Ljava/util/Stack;->empty()Z
    move-result v0
    if-nez v0, :L1
  .line 698
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationListenerPool:Ljava/util/Stack;
    invoke-virtual { v0 }, Ljava/util/Stack;->pop()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/AnimatorListenerAdapter;
  :L0
  .line 702
    return-object v0
  :L1
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$9;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$9;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;)V
    goto :L0
.end method

.method private onAnimationFinished()V
  .registers 2
  .prologue
  .line 750
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onChildAnimationFinished()V
  .line 751
    return-void
.end method

.method private processAnimationEvents(Ljava/util/ArrayList;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;",
      ">;",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;",
      ")V"
    }
  .end annotation
  .registers 13
  .prologue
    const/16 v9, 8
    const/high16 v8, 0x40000000
    const/high16 v3, 0xbf800000
  .line 762
    invoke-virtual { p1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
  .line 763
    iget-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->changingView:Landroid/view/View;
    check-cast v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 764
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    if-nez v2, :L3
  .line 769
    invoke-virtual { p2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v2
  .line 770
    if-eqz v2, :L0
  .line 774
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v5
    if-ne v5, v9, :L1
  .line 776
    invoke-virtual { p2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->removeViewStateForView(Landroid/view/View;)V
    goto :L0
  :L1
  .line 779
    iget v5, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
    invoke-virtual { v1, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setAlpha(F)V
  .line 780
    iget v5, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    invoke-virtual { v1, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationY(F)V
  .line 781
    iget v5, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    invoke-virtual { v1, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationZ(F)V
  .line 782
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    const/4 v5, 0
    invoke-virtual { v1, v2, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(IZ)V
  .line 783
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewAddChildren:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L2
  .line 822
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewEvents:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L3
  .line 785
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    const/4 v5, 1
    if-ne v2, v5, :L6
  .line 787
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v2
    if-ne v2, v9, :L4
  .line 788
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
    goto :L0
  :L4
  .line 794
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->viewAfterChangingView:Landroid/view/View;
  .line 795
    invoke-virtual { p2, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v2
  .line 796
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v5
  .line 799
    if-eqz v2, :L8
  .line 802
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 803
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v6
    int-to-float v7, v5
    div-float/2addr v7, v8
    add-float/2addr v6, v7
    sub-float/2addr v2, v6
    mul-float/2addr v2, v8
    int-to-float v5, v5
    div-float/2addr v2, v5
  .line 805
    const/high16 v5, 0x3f800000
    invoke-static { v2, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  :L5
  .line 808
    const-wide/16 v6, 464
    new-instance v5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;
    invoke-direct { v5, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v1, v6, v7, v2, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->performRemoveAnimation(JFLjava/lang/Runnable;)V
    goto :L2
  :L6
  .line 816
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    const/4 v5, 2
    if-ne v2, v5, :L2
  .line 820
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
    goto :L2
  :L7
  .line 824
    return-void
  :L8
    move v2, v3
    goto :L5
.end method

.method private startAlphaAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
  .registers 16
  .prologue
    const/4 v7, 1
    const/4 v6, 2
    const/4 v5, 0
  .line 456
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_ALPHA:I
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
  .line 457
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_ALPHA:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
  .line 458
    iget v3, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  .line 459
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    cmpl-float v2, v2, v3
    if-nez v2, :L1
  :L0
  .line 526
    return-void
  :L1
  .line 462
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_ALPHA:I
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ObjectAnimator;
  .line 463
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha:Z
    if-nez v4, :L3
  .line 465
    if-eqz v2, :L2
  .line 468
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 469
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    sub-float v1, v3, v1
  .line 470
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    add-float/2addr v0, v1
  .line 471
    aget-object v1, v4, v5
    new-array v4, v6, [F
    aput v0, v4, v5
    aput v3, v4, v7
    invoke-virtual { v1, v4 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 472
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_ALPHA:I
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 473
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_ALPHA:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 474
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setCurrentPlayTime(J)V
    goto :L0
  :L2
  .line 478
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setAlpha(F)V
  .line 479
    const/4 v0, 0
    cmpl-float v0, v3, v0
    if-nez v0, :L3
  .line 480
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setVisibility(I)V
  :L3
  .line 485
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;
    new-array v1, v6, [F
  .line 486
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getAlpha()F
    move-result v4
    aput v4, v1, v5
    aput v3, v1, v7
  .line 485
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 487
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 489
    const/4 v1, 0
    invoke-virtual { p1, v6, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setLayerType(ILandroid/graphics/Paint;)V
  .line 490
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;
    invoke-direct { v1, p0, p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;F)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 515
    invoke-direct { p0, p3, p4, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
    move-result-wide v4
  .line 516
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 517
    const-wide/16 v4, 0
    cmp-long v1, p5, v4
    if-lez v1, :L5
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v1
    if-nez v1, :L5
  :L4
  .line 518
    invoke-virtual { v0, p5, p6 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  :L5
  .line 520
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 522
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimator(Landroid/animation/ValueAnimator;)V
  .line 523
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_ALPHA:I
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 524
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_ALPHA:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getAlpha()F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 525
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_ALPHA:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
    goto/16 :L0
.end method

.method private startAnimations(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;I)V
  .registers 26
  .prologue
  .line 153
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v4
  .line 154
    if-nez v4, :L26
    const/4 v4, 1
  :L0
  .line 155
    move-object/from16 v0, p2
    iget v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  .line 156
    if-nez v4, :L1
    const/4 v4, 0
    cmpl-float v4, v6, v4
    if-eqz v4, :L1
    move-object/from16 v0, p2
    iget-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->gone:Z
    if-nez v4, :L1
  .line 157
    const/4 v4, 0
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setVisibility(I)V
  :L1
  .line 160
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v4
    move-object/from16 v0, p2
    iget v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    cmpl-float v4, v4, v5
    if-eqz v4, :L27
    const/4 v4, 1
  :L2
  .line 161
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationZ()F
    move-result v5
    move-object/from16 v0, p2
    iget v7, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    cmpl-float v5, v5, v7
    if-eqz v5, :L28
    const/4 v5, 1
    move v12, v5
  :L3
  .line 162
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getScaleX()F
    move-result v5
    move-object/from16 v0, p2
    iget v7, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    cmpl-float v5, v5, v7
    if-eqz v5, :L29
    const/4 v5, 1
    move v13, v5
  :L4
  .line 163
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getAlpha()F
    move-result v5
    cmpl-float v5, v6, v5
    if-eqz v5, :L30
    const/4 v5, 1
    move v14, v5
  :L5
  .line 164
    move-object/from16 v0, p2
    iget v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v6
    if-eq v5, v6, :L31
    const/4 v5, 1
    move v15, v5
  :L6
  .line 165
    move-object/from16 v0, p2
    iget-boolean v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dark:Z
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->isDark()Z
    move-result v6
    if-eq v5, v6, :L32
    const/4 v5, 1
  :L7
  .line 166
    move-object/from16 v0, p2
    iget v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v7
    if-eq v6, v7, :L33
    const/4 v6, 1
    move/from16 v16, v6
  :L8
  .line 167
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewAddChildren:Ljava/util/ArrayList;
    move-object/from16 v0, p1
    invoke-virtual { v6, v0 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v20
  .line 168
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v6, v6, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays:Z
  .line 169
    if-nez v4, :L9
    if-nez v12, :L9
    if-nez v13, :L9
    if-nez v14, :L9
    if-nez v15, :L9
    if-nez v16, :L9
    if-eqz v5, :L34
  :L9
    const/4 v5, 1
  :L10
  .line 172
    const-wide/16 v10, 0
  .line 173
    move-object/from16 v0, p0
    iget-wide v8, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentLength:J
  .line 174
    if-eqz v6, :L11
    if-nez v5, :L12
  :L11
    if-eqz v20, :L13
  :L12
  .line 175
    move-object/from16 v0, p0
    iget-wide v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentAdditionalDelay:J
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    move-object/from16 v2, p3
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->calculateChildAnimationDelay(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)J
    move-result-wide v10
    add-long/2addr v10, v6
  :L13
  .line 178
    if-eqz v20, :L14
    move-object/from16 v0, p0
    iget-object v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v5, v5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasGoToFullShadeEvent:Z
    if-eqz v5, :L14
  .line 179
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v4
    move-object/from16 v0, p0
    iget v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mGoToFullShadeAppearingTranslation:I
    int-to-float v5, v5
    add-float/2addr v4, v5
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationY(F)V
  .line 180
    const/4 v4, 1
  .line 181
    move-object/from16 v0, p2
    iget v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentLastNotAddedIndex:I
    sub-int/2addr v5, v6
    int-to-float v5, v5
  .line 182
    float-to-double v6, v5
    const-wide v8, 4604480258916220928L
    invoke-static { v6, v7, v8, v9 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    double-to-float v5, v6
  .line 183
    const-wide/16 v6, 514
    const/high16 v8, 0x42c80000
    mul-float/2addr v5, v8
    float-to-long v8, v5
    add-long/2addr v8, v6
  :L14
  .line 188
    if-eqz v4, :L15
  .line 189
    if-eqz v20, :L35
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasGoToFullShadeEvent:Z
    if-nez v4, :L35
  .line 190
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationY(F)V
  :L15
  .line 197
    if-eqz v12, :L16
  .line 198
    if-eqz v20, :L36
  .line 199
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationZ(F)V
  :L16
  .line 206
    if-eqz v13, :L17
  .line 207
    if-eqz v20, :L37
  .line 208
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setScaleX(F)V
  .line 209
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setScaleY(F)V
  :L17
  .line 216
    if-eqz v14, :L18
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationX()F
    move-result v4
    const/4 v5, 0
    cmpl-float v4, v4, v5
    if-nez v4, :L18
  .line 217
    if-eqz v20, :L38
  .line 218
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setAlpha(F)V
  :L18
  .line 225
    if-eqz v15, :L19
    invoke-virtual/range { p1 .. p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v4
    if-eqz v4, :L19
  .line 226
    if-eqz v20, :L39
  .line 227
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    const/4 v5, 0
    move-object/from16 v0, p1
    invoke-virtual { v0, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(IZ)V
  :L19
  .line 234
    if-eqz v16, :L20
  .line 235
    if-eqz v20, :L40
  .line 236
    move-object/from16 v0, p2
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setClipTopAmount(I)V
  :L20
  .line 243
    move-object/from16 v0, p2
    iget-boolean v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dimmed:Z
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed:Z
    if-eqz v4, :L41
    if-nez v20, :L41
    if-nez v20, :L41
    const/4 v4, 1
  :L21
    move-object/from16 v0, p1
    invoke-virtual { v0, v5, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setDimmed(ZZ)V
  .line 247
    move-object/from16 v0, p2
    iget-boolean v5, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dark:Z
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark:Z
    if-eqz v4, :L42
    if-nez v20, :L42
    const/4 v4, 1
  :L22
    move-object/from16 v0, p1
    invoke-virtual { v0, v5, v4, v10, v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setDark(ZZJ)V
  .line 250
    move-object/from16 v0, p2
    iget-boolean v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->belowSpeedBump:Z
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setBelowSpeedBump(Z)V
  .line 253
    move-object/from16 v0, p2
    iget-boolean v14, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->hideSensitive:Z
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive:Z
    if-eqz v4, :L43
    if-nez v20, :L43
    if-nez v20, :L43
    const/4 v15, 1
  :L23
    move-object/from16 v13, p1
    move-wide/from16 v16, v10
    move-wide/from16 v18, v8
    invoke-virtual/range { v13 .. v19 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setHideSensitive(ZZJJ)V
  .line 256
    if-eqz v20, :L24
  .line 257
    move-object/from16 v0, p0
    iget-wide v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentLength:J
    move-object/from16 v0, p1
    invoke-virtual { v0, v10, v11, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->performAddAnimation(JJ)V
  :L24
  .line 259
    move-object/from16 v0, p1
    instance-of v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    if-eqz v4, :L25
    move-object/from16 v6, p1
  .line 260
    check-cast v6, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    add-long/2addr v8, v10
    move-object/from16 v4, p3
    move/from16 v5, p4
    move-object/from16 v7, p2
    invoke-virtual/range { v4 .. v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->performSpeedBumpAnimation(ILcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;J)V
  :L25
  .line 263
    return-void
  :L26
  .line 154
    const/4 v4, 0
    goto/16 :L0
  :L27
  .line 160
    const/4 v4, 0
    goto/16 :L2
  :L28
  .line 161
    const/4 v5, 0
    move v12, v5
    goto/16 :L3
  :L29
  .line 162
    const/4 v5, 0
    move v13, v5
    goto/16 :L4
  :L30
  .line 163
    const/4 v5, 0
    move v14, v5
    goto/16 :L5
  :L31
  .line 164
    const/4 v5, 0
    move v15, v5
    goto/16 :L6
  :L32
  .line 165
    const/4 v5, 0
    goto/16 :L7
  :L33
  .line 166
    const/4 v6, 0
    move/from16 v16, v6
    goto/16 :L8
  :L34
  .line 169
    const/4 v5, 0
    goto/16 :L10
  :L35
    move-object/from16 v5, p0
    move-object/from16 v6, p1
    move-object/from16 v7, p2
  .line 192
    invoke-direct/range { v5 .. v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startYTranslationAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
    goto/16 :L15
  :L36
    move-object/from16 v5, p0
    move-object/from16 v6, p1
    move-object/from16 v7, p2
  .line 201
    invoke-direct/range { v5 .. v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startZTranslationAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
    goto/16 :L16
  :L37
  .line 211
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-direct { v0, v1, v2, v8, v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startScaleAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;J)V
    goto/16 :L17
  :L38
    move-object/from16 v5, p0
    move-object/from16 v6, p1
    move-object/from16 v7, p2
  .line 220
    invoke-direct/range { v5 .. v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAlphaAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
    goto/16 :L18
  :L39
    move-object/from16 v5, p0
    move-object/from16 v6, p1
    move-object/from16 v7, p2
  .line 229
    invoke-direct/range { v5 .. v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startHeightAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
    goto/16 :L19
  :L40
    move-object/from16 v5, p0
    move-object/from16 v6, p1
    move-object/from16 v7, p2
  .line 238
    invoke-direct/range { v5 .. v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startInsetAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
    goto/16 :L20
  :L41
  .line 243
    const/4 v4, 0
    goto/16 :L21
  :L42
  .line 247
    const/4 v4, 0
    goto/16 :L22
  :L43
  .line 253
    const/4 v15, 0
    goto/16 :L23
.end method

.method private startAnimator(Landroid/animation/ValueAnimator;)V
  .registers 3
  .prologue
  .line 688
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimatorSet:Ljava/util/Set;
    invoke-interface { v0, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 689
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 690
    return-void
.end method

.method private startHeightAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
  .registers 16
  .prologue
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 339
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_HEIGHT:I
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 340
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_HEIGHT:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 341
    iget v3, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  .line 342
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-ne v2, v3, :L1
  :L0
  .line 394
    return-void
  :L1
  .line 345
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_HEIGHT:I
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ValueAnimator;
  .line 346
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight:Z
    if-nez v4, :L3
  .line 348
    if-eqz v2, :L2
  .line 351
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 352
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    sub-int v1, v3, v1
  .line 353
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/2addr v0, v1
  .line 354
    aget-object v1, v4, v5
    new-array v4, v7, [I
    aput v0, v4, v5
    aput v3, v4, v6
    invoke-virtual { v1, v4 }, Landroid/animation/PropertyValuesHolder;->setIntValues([I)V
  .line 355
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_HEIGHT:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 356
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_HEIGHT:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 357
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V
    goto :L0
  :L2
  .line 361
    invoke-virtual { p1, v3, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(IZ)V
    goto :L0
  :L3
  .line 366
    new-array v0, v7, [I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v1
    aput v1, v0, v5
    aput v3, v0, v6
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 367
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$1;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 374
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 375
    invoke-direct { p0, p3, p4, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
    move-result-wide v4
  .line 376
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 377
    const-wide/16 v4, 0
    cmp-long v1, p5, v4
    if-lez v1, :L5
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v1
    if-nez v1, :L5
  :L4
  .line 378
    invoke-virtual { v0, p5, p6 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  :L5
  .line 380
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 382
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 390
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimator(Landroid/animation/ValueAnimator;)V
  .line 391
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_HEIGHT:I
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 392
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_HEIGHT:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 393
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_HEIGHT:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
    goto/16 :L0
.end method

.method private startInsetAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
  .registers 16
  .prologue
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 398
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TOP_INSET:I
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 399
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TOP_INSET:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 400
    iget v3, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
  .line 401
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-ne v2, v3, :L1
  :L0
  .line 452
    return-void
  :L1
  .line 404
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TOP_INSET:I
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ValueAnimator;
  .line 405
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset:Z
    if-nez v4, :L3
  .line 407
    if-eqz v2, :L2
  .line 410
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 411
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    sub-int v1, v3, v1
  .line 412
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/2addr v0, v1
  .line 413
    aget-object v1, v4, v5
    new-array v4, v7, [I
    aput v0, v4, v5
    aput v3, v4, v6
    invoke-virtual { v1, v4 }, Landroid/animation/PropertyValuesHolder;->setIntValues([I)V
  .line 414
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TOP_INSET:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 415
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TOP_INSET:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 416
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V
    goto :L0
  :L2
  .line 420
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setClipTopAmount(I)V
    goto :L0
  :L3
  .line 425
    new-array v0, v7, [I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v1
    aput v1, v0, v5
    aput v3, v0, v6
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 426
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$3;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 432
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 433
    invoke-direct { p0, p3, p4, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
    move-result-wide v4
  .line 434
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 435
    const-wide/16 v4, 0
    cmp-long v1, p5, v4
    if-lez v1, :L5
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v1
    if-nez v1, :L5
  :L4
  .line 436
    invoke-virtual { v0, p5, p6 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  :L5
  .line 438
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 440
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$4;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 448
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimator(Landroid/animation/ValueAnimator;)V
  .line 449
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TOP_INSET:I
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 450
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TOP_INSET:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 451
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TOP_INSET:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
    goto/16 :L0
.end method

.method private startScaleAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;J)V
  .registers 14
  .prologue
    const/4 v8, 2
    const/4 v7, 1
    const/4 v6, 0
  .line 635
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_SCALE:I
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
  .line 636
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_SCALE:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
  .line 637
    iget v3, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
  .line 638
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    cmpl-float v2, v2, v3
    if-nez v2, :L1
  :L0
  .line 685
    return-void
  :L1
  .line 641
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_SCALE:I
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ObjectAnimator;
  .line 642
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale:Z
    if-nez v4, :L3
  .line 644
    if-eqz v2, :L2
  .line 647
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 648
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    sub-float v1, v3, v1
  .line 649
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    add-float/2addr v0, v1
  .line 650
    aget-object v1, v4, v6
    new-array v5, v8, [F
    aput v0, v5, v6
    aput v3, v5, v7
    invoke-virtual { v1, v5 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 651
    aget-object v1, v4, v7
    new-array v4, v8, [F
    aput v0, v4, v6
    aput v3, v4, v7
    invoke-virtual { v1, v4 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 652
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_SCALE:I
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 653
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_SCALE:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 654
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setCurrentPlayTime(J)V
    goto :L0
  :L2
  .line 658
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setScaleX(F)V
  .line 659
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setScaleY(F)V
  :L3
  .line 663
    sget-object v0, Landroid/view/View;->SCALE_X:Landroid/util/Property;
    new-array v1, v8, [F
  .line 664
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getScaleX()F
    move-result v4
    aput v4, v1, v6
    aput v3, v1, v7
    invoke-static { v0, v1 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v0
  .line 665
    sget-object v1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;
    new-array v4, v8, [F
  .line 666
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getScaleY()F
    move-result v5
    aput v5, v4, v6
    aput v3, v4, v7
    invoke-static { v1, v4 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v1
  .line 667
    new-array v4, v8, [Landroid/animation/PropertyValuesHolder;
    aput-object v0, v4, v6
    aput-object v1, v4, v7
    invoke-static { p1, v4 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 668
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 669
    invoke-direct { p0, p3, p4, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
    move-result-wide v4
  .line 670
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 671
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 673
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 681
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimator(Landroid/animation/ValueAnimator;)V
  .line 682
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_SCALE:I
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 683
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_SCALE:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getScaleX()F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 684
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_SCALE:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
    goto/16 :L0
.end method

.method private startYTranslationAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
  .registers 16
  .prologue
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 582
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Y:I
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
  .line 583
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Y:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
  .line 584
    iget v3, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 585
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    cmpl-float v2, v2, v3
    if-nez v2, :L1
  :L0
  .line 631
    return-void
  :L1
  .line 588
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Y:I
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ObjectAnimator;
  .line 589
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY:Z
    if-nez v4, :L3
  .line 591
    if-eqz v2, :L2
  .line 594
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 595
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    sub-float v1, v3, v1
  .line 596
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    add-float/2addr v0, v1
  .line 597
    aget-object v1, v4, v5
    new-array v4, v7, [F
    aput v0, v4, v5
    aput v3, v4, v6
    invoke-virtual { v1, v4 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 598
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Y:I
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 599
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Y:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 600
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setCurrentPlayTime(J)V
    goto :L0
  :L2
  .line 604
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationY(F)V
    goto :L0
  :L3
  .line 609
    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;
    new-array v1, v7, [F
  .line 610
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v4
    aput v4, v1, v5
    aput v3, v1, v6
  .line 609
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 611
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 612
    invoke-direct { p0, p3, p4, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
    move-result-wide v4
  .line 613
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 614
    const-wide/16 v4, 0
    cmp-long v1, p5, v4
    if-lez v1, :L5
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v1
    if-nez v1, :L5
  :L4
  .line 615
    invoke-virtual { v0, p5, p6 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  :L5
  .line 617
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 619
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$7;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$7;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 627
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimator(Landroid/animation/ValueAnimator;)V
  .line 628
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Y:I
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 629
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Y:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 630
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Y:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
    goto/16 :L0
.end method

.method private startZTranslationAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
  .registers 16
  .prologue
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 530
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Z:I
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
  .line 531
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Z:I
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
  .line 532
    iget v3, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
  .line 533
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    cmpl-float v2, v2, v3
    if-nez v2, :L1
  :L0
  .line 578
    return-void
  :L1
  .line 536
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Z:I
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getChildTag(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ObjectAnimator;
  .line 537
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ:Z
    if-nez v4, :L3
  .line 539
    if-eqz v2, :L2
  .line 542
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 543
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    sub-float v1, v3, v1
  .line 544
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    add-float/2addr v0, v1
  .line 545
    aget-object v1, v4, v5
    new-array v4, v7, [F
    aput v0, v4, v5
    aput v3, v4, v6
    invoke-virtual { v1, v4 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 546
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Z:I
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 547
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Z:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 548
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setCurrentPlayTime(J)V
    goto :L0
  :L2
  .line 552
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationZ(F)V
  :L3
  .line 556
    sget-object v0, Landroid/view/View;->TRANSLATION_Z:Landroid/util/Property;
    new-array v1, v7, [F
  .line 557
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationZ()F
    move-result v4
    aput v4, v1, v5
    aput v3, v1, v6
  .line 556
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 558
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 559
    invoke-direct { p0, p3, p4, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelAnimatorAndGetNewDuration(JLandroid/animation/ValueAnimator;)J
    move-result-wide v4
  .line 560
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 561
    const-wide/16 v4, 0
    cmp-long v1, p5, v4
    if-lez v1, :L5
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v1
    if-nez v1, :L5
  :L4
  .line 562
    invoke-virtual { v0, p5, p6 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  :L5
  .line 564
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getGlobalAnimationFinishedListener()Landroid/animation/AnimatorListenerAdapter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 566
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$6;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$6;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 574
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimator(Landroid/animation/ValueAnimator;)V
  .line 575
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_ANIMATOR_TRANSLATION_Z:I
    invoke-virtual { p1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 576
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_START_TRANSLATION_Z:I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationZ()F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 577
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->TAG_END_TRANSLATION_Z:I
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
    goto/16 :L0
.end method

.method public animateOverScrollToAmount(FZZ)V
  .registers 8
  .prologue
  .line 828
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v0
  .line 829
    cmpl-float v1, p1, v0
    if-nez v1, :L1
  :L0
  .line 862
    return-void
  :L1
  .line 832
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelOverScrollAnimators(Z)V
  .line 833
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    aput v0, v1, v2
    const/4 v0, 1
    aput p1, v1, v0
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 835
    const-wide/16 v2, 360
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 836
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$11;
    invoke-direct { v1, p0, p2, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$11;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;ZZ)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 845
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 846
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$12;
    invoke-direct { v1, p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$12;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Z)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 856
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 857
    if-eqz p2, :L2
  .line 858
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mTopOverScrollAnimator:Landroid/animation/ValueAnimator;
    goto :L0
  :L2
  .line 860
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mBottomOverScrollAnimator:Landroid/animation/ValueAnimator;
    goto :L0
.end method

.method public cancelOverScrollAnimators(Z)V
  .registers 3
  .prologue
  .line 865
    if-eqz p1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mTopOverScrollAnimator:Landroid/animation/ValueAnimator;
  :L0
  .line 866
    if-eqz v0, :L1
  .line 867
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 869
    return-void
  :L2
  .line 865
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mBottomOverScrollAnimator:Landroid/animation/ValueAnimator;
    goto :L0
.end method

.method public isRunning()Z
  .registers 2
  .prologue
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimatorSet:Ljava/util/Set;
    invoke-interface { v0 }, Ljava/util/Set;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public startAnimationForEvents(Ljava/util/ArrayList;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;J)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;",
      ">;",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;",
      "J)V"
    }
  .end annotation
  .registers 12
  .prologue
  .line 106
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->processAnimationEvents(Ljava/util/ArrayList;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mAnimationFilter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewEvents:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->applyCombination(Ljava/util/ArrayList;)V
  .line 110
    iput-wide p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentAdditionalDelay:J
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewEvents:Ljava/util/ArrayList;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->combineLength(Ljava/util/ArrayList;)J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentLength:J
  .line 112
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->findLastNotAddedIndex(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mCurrentLastNotAddedIndex:I
  .line 113
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 116
    invoke-virtual { p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v3
  .line 117
    if-eqz v3, :L1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-ne v4, v5, :L2
  :L1
  .line 113
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 121
    const/4 v4, 0
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setClipBounds(Landroid/graphics/Rect;)V
  .line 122
    invoke-direct { p0, v0, v3, p2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimations(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;I)V
    goto :L1
  :L3
  .line 124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L4
  .line 126
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->onAnimationFinished()V
  :L4
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewEvents:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mNewAddChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 130
    return-void
.end method
