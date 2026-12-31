.class public Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;
.super Landroid/animation/AnimatorListenerAdapter;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "FirstFrameAnimatorHelper44.java"

.field private final static DEBUG:Z = false

.field private final static IDEAL_FRAME_DURATION:I = 16

.field private final static MAX_DELAY:I = 1000

.field private static sGlobalDrawListener:Landroid/view/ViewTreeObserver$OnDrawListener;

.field private static sGlobalFrameCounter:J

.field private mAdjustedSecondFrameTime:Z

.field private mHandlingOnAnimationUpdate:Z

.field private mStartFrame:J

.field private mStartTime:J

.field private mTarget:Landroid/view/View;

.method public constructor <init>(Landroid/animation/ValueAnimator;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 32
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
  .line 25
    const-wide/16 v0, -1
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
  .line 33
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mTarget:Landroid/view/View;
  .line 34
    invoke-virtual { p1, p0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 35
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewPropertyAnimator;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 37
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
  .line 25
    const-wide/16 v0, -1
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
  .line 38
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mTarget:Landroid/view/View;
  .line 39
    invoke-virtual { p1, p0 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
  .line 40
    return-void
.end method

.method static synthetic access$008()J
  .registers 4
  .prologue
  .line 18
    sget-wide v0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalFrameCounter:J
    const-wide/16 v2, 1
    add-long/2addr v2, v0
    sput-wide v2, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalFrameCounter:J
    return-wide v0
.end method

.method public static initializeDrawListener(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 50
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalDrawListener:Landroid/view/ViewTreeObserver$OnDrawListener;
    if-eqz v0, :L0
  .line 51
    invoke-virtual { p0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalDrawListener:Landroid/view/ViewTreeObserver$OnDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V
  :L0
  .line 53
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalDrawListener:Landroid/view/ViewTreeObserver$OnDrawListener;
  .line 64
    invoke-virtual { p0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalDrawListener:Landroid/view/ViewTreeObserver$OnDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V
  .line 65
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 44
    check-cast p1, Landroid/animation/ValueAnimator;
  .line 45
    invoke-virtual { p1, p0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 46
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .line 47
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 10
  .prologue
  .line 68
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 69
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
    const-wide/16 v4, -1
    cmp-long v2, v2, v4
    if-nez v2, :L0
  .line 70
    sget-wide v2, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalFrameCounter:J
    iput-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartFrame:J
  .line 71
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
  :L0
  .line 74
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mHandlingOnAnimationUpdate:Z
    if-nez v2, :L2
  .line 78
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J
    move-result-wide v2
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getDuration()J
    move-result-wide v4
    cmp-long v2, v2, v4
    if-gez v2, :L2
  .line 79
    const/4 v2, 1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mHandlingOnAnimationUpdate:Z
  .line 80
    sget-wide v2, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalFrameCounter:J
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartFrame:J
    sub-long/2addr v2, v4
  .line 84
    const-wide/16 v4, 0
    cmp-long v4, v2, v4
    if-nez v4, :L3
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
    const-wide/16 v6, 1000
    add-long/2addr v4, v6
    cmp-long v4, v0, v4
    if-gez v4, :L3
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mTarget:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->invalidate()V
  .line 88
    const-wide/16 v0, 0
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V
  :L1
  .line 108
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mHandlingOnAnimationUpdate:Z
  :L2
  .line 112
    return-void
  :L3
  .line 93
    const-wide/16 v4, 1
    cmp-long v4, v2, v4
    if-nez v4, :L4
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
    const-wide/16 v6, 1000
    add-long/2addr v4, v6
    cmp-long v4, v0, v4
    if-gez v4, :L4
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mAdjustedSecondFrameTime:Z
    if-nez v4, :L4
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartTime:J
    const-wide/16 v6, 16
    add-long/2addr v4, v6
    cmp-long v0, v0, v4
    if-lez v0, :L4
  .line 96
    const-wide/16 v0, 16
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V
  .line 97
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mAdjustedSecondFrameTime:Z
    goto :L1
  :L4
  .line 99
    const-wide/16 v0, 1
    cmp-long v0, v2, v0
    if-lez v0, :L1
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mTarget:Landroid/view/View;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;Landroid/animation/ValueAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto :L1
.end method

.method public print(Landroid/animation/ValueAnimator;)V
  .registers 10
  .prologue
  .line 115
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J
    move-result-wide v0
    long-to-float v0, v0
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getDuration()J
    move-result-wide v2
    long-to-float v1, v2
    div-float/2addr v0, v1
  .line 116
    const-string v1, "FirstFrameAnimatorHelper44"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    sget-wide v4, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalFrameCounter:J
    invoke-virtual { v2, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "("
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    sget-wide v4, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->sGlobalFrameCounter:J
    iget-wide v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mStartFrame:J
    sub-long/2addr v4, v6
    invoke-virtual { v2, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ") "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mTarget:Landroid/view/View;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " dirty? "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->mTarget:Landroid/view/View;
  .line 118
    invoke-virtual { v3 }, Landroid/view/View;->isDirty()Z
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 116
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 119
    return-void
.end method
