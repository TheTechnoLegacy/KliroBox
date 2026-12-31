.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
.super Ljava/lang/Object;
.source "QSDetailClipper.java"

.field private mAnimator:Landroid/animation/Animator;

.field private final mBackground:Landroid/graphics/drawable/TransitionDrawable;

.field private final mDetail:Landroid/view/View;

.field private final mGoneOnEnd:Landroid/animation/AnimatorListenerAdapter;

.field private final mReverseBackground:Ljava/lang/Runnable;

.field private final mVisibleOnStart:Landroid/animation/AnimatorListenerAdapter;

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 68
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mReverseBackground:Ljava/lang/Runnable;
  .line 77
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mVisibleOnStart:Landroid/animation/AnimatorListenerAdapter;
  .line 88
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mGoneOnEnd:Landroid/animation/AnimatorListenerAdapter;
  .line 35
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
  .line 36
    invoke-virtual { p1 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/TransitionDrawable;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mBackground:Landroid/graphics/drawable/TransitionDrawable;
  .line 37
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/animation/Animator;
  .registers 2
  .prologue
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    return-object v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;Landroid/animation/Animator;)Landroid/animation/Animator;
  .registers 2
  .prologue
  .line 27
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    return-object p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/graphics/drawable/TransitionDrawable;
  .registers 2
  .prologue
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mBackground:Landroid/graphics/drawable/TransitionDrawable;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/view/View;
  .registers 2
  .prologue
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
    return-object v0
.end method

.method public animateCircularClip(IIZLandroid/animation/Animator$AnimatorListener;)V
  .registers 12
  .prologue
    const/4 v6, 0
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    if-eqz v0, :L0
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
  :L0
  .line 43
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    sub-int/2addr v0, p1
  .line 44
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    sub-int/2addr v1, p2
  .line 45
    mul-int v2, p1, p1
    mul-int v3, p2, p2
    add-int/2addr v2, v3
    int-to-double v2, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v2
    double-to-int v2, v2
  .line 46
    int-to-double v2, v2
    mul-int v4, v0, v0
    mul-int v5, p2, p2
    add-int/2addr v4, v5
    int-to-double v4, v4
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v2
    double-to-int v2, v2
  .line 47
    int-to-double v2, v2
    mul-int/2addr v0, v0
    mul-int v4, v1, v1
    add-int/2addr v0, v4
    int-to-double v4, v0
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v2
    double-to-int v0, v2
  .line 48
    int-to-double v2, v0
    mul-int v0, p1, p1
    mul-int/2addr v1, v1
    add-int/2addr v0, v1
    int-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    invoke-static { v2, v3, v0, v1 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
    double-to-int v0, v0
  .line 49
    if-eqz p3, :L4
  .line 50
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
    int-to-float v0, v0
    invoke-static { v1, p1, p2, v6, v0 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
  :L1
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v2
    long-to-double v2, v2
    const-wide v4, 4609434218613702656L
    mul-double/2addr v2, v4
    double-to-long v2, v2
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 55
    if-eqz p4, :L2
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0, p4 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L2
  .line 58
    if-eqz p3, :L5
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mBackground:Landroid/graphics/drawable/TransitionDrawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v2
    long-to-double v2, v2
    const-wide v4, 4603579539098121011L
    mul-double/2addr v2, v4
    double-to-int v1, v2
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mVisibleOnStart:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L3
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  .line 66
    return-void
  :L4
  .line 52
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
    int-to-float v0, v0
    invoke-static { v1, p1, p2, v0, v6 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    goto :L1
  :L5
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mDetail:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mReverseBackground:Ljava/lang/Runnable;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v2 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v2
    long-to-double v2, v2
    const-wide v4, 4604029899060858061L
    mul-double/2addr v2, v4
    double-to-long v2, v2
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mAnimator:Landroid/animation/Animator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->mGoneOnEnd:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    goto :L3
.end method
