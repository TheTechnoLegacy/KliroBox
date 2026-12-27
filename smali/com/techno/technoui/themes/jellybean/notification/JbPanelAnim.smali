.class public final Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;
.super Ljava/lang/Object;
.source "JbPanelAnim.java"


# instance fields
.field private closing:Z

.field private dens:F

.field private eh:F

.field private fh:F

.field private finalY:F

.field private initY:F

.field private justPeeked:Z

.field private final panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

.field private peekAnim:Landroid/animation/ObjectAnimator;

.field private final r:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;

.field private rubber:Z

.field private timeAnim:Landroid/animation/TimeAnimator;

.field private tn:I

.field private touchOffset:F

.field private tracking:Z

.field private tt:[J

.field private tx:[F

.field private ty:[F

.field private vel:F

.field private vx:F

.field private vy:F


# direct methods
.method public constructor <init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->dens:F

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->r:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;

    new-instance v1, Landroid/animation/TimeAnimator;

    invoke-direct {v1}, Landroid/animation/TimeAnimator;-><init>()V

    invoke-virtual {v1, v0}, Landroid/animation/TimeAnimator;->setTimeListener(Landroid/animation/TimeAnimator$TimeListener;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    const/16 v2, 0x8

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tx:[F

    new-array v0, v2, [F

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->ty:[F

    new-array v0, v2, [J

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tt:[J

    return-void
.end method

.method private computeVel()V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/high16 v2, 0x41200000    # 10.0f

    const/4 v3, 0x0

    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tn:I

    add-int/lit8 v4, v4, -0x1

    :goto_0
    const/4 v5, 0x1

    if-lt v4, v5, :cond_0

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tt:[J

    add-int/lit8 v6, v4, -0x1

    aget-wide v7, v5, v6

    aget-wide v9, v5, v4

    sub-long/2addr v7, v9

    long-to-float v7, v7

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v7, v8

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tx:[F

    aget v8, v5, v6

    aget v9, v5, v4

    sub-float/2addr v8, v9

    mul-float/2addr v8, v2

    div-float/2addr v8, v7

    add-float/2addr v0, v8

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->ty:[F

    aget v8, v5, v6

    aget v9, v5, v4

    sub-float/2addr v8, v9

    mul-float/2addr v8, v2

    div-float/2addr v8, v7

    add-float/2addr v1, v8

    add-float/2addr v3, v2

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v2, v5

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    cmpl-float v5, v3, v5

    if-lez v5, :cond_1

    div-float/2addr v0, v3

    div-float/2addr v1, v3

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1
    cmpl-float v5, v0, v0

    if-eqz v5, :cond_2

    const/4 v0, 0x0

    :cond_2
    cmpl-float v5, v1, v1

    if-eqz v5, :cond_3

    const/4 v1, 0x0

    :cond_3
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vx:F

    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vy:F

    return-void
.end method

.method private d(F)F
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->dens:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private fling(FZ)V
    .locals 2

    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vel:F

    if-nez p2, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1

    :cond_0
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tick(J)V

    :cond_1
    return-void
.end method

.method private notifyP()V
    .locals 4

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-gtz v3, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    div-float v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_1

    move v1, v2

    :cond_1
    :goto_0
    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v3, v0, v1, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbNotify(FFZ)V

    return-void
.end method

.method private runPeek()V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->peekAnim:Landroid/animation/ObjectAnimator;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/high16 v1, 0x42a80000    # 84.0f

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    const-string v1, "expandedHeight"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->peekAnim:Landroid/animation/ObjectAnimator;

    :cond_1
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method private setInternal(F)V
    .locals 4

    cmpl-float v0, p1, p1

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    const/4 v1, 0x0

    cmpl-float v2, p1, v1

    if-gez v2, :cond_1

    move p1, v1

    :cond_1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    if-nez v2, :cond_2

    cmpl-float v2, p1, v0

    if-lez v2, :cond_2

    move p1, v0

    :cond_2
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v2, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbSet(F)V

    return-void
.end method

.method private track(Landroid/view/MotionEvent;)V
    .locals 9

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tn:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tx:[F

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x7

    invoke-static {v2, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->ty:[F

    invoke-static {v2, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tt:[J

    invoke-static {v2, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x7

    :cond_0
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tx:[F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    aput v3, v2, v0

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->ty:[F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    aput v3, v2, v0

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tt:[J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    aput-wide v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tn:I

    return-void
.end method


# virtual methods
.method public collapse()V
    .locals 3

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    const/high16 v0, 0x44fa0000    # 2000.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v0

    neg-float v0, v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fling(FZ)V

    :cond_0
    return-void
.end method

.method public expand()V
    .locals 3

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    const/high16 v0, 0x44fa0000    # 2000.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fling(FZ)V

    :cond_0
    return-void
.end method

.method public getExpandedHeight()F
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    return v0
.end method

.method public idle()Z
    .locals 3

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v1}, Landroid/animation/Animator;->isStarted()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->peekAnim:Landroid/animation/ObjectAnimator;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/animation/Animator;->isStarted()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public isTracking()Z
    .locals 1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    return v0
.end method

.method public onTouch(Landroid/view/MotionEvent;)V
    .locals 9

    invoke-static {p1}, Lcom/techno/technoui/themes/common/notification/FastSwipe;->track(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    if-nez v0, :cond_0

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->initY:F

    const/4 v3, 0x0

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tn:I

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->track(Landroid/view/MotionEvent;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v3}, Landroid/animation/Animator;->cancel()V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbTrack(Z)V

    invoke-virtual {v3, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbPress(Z)V

    invoke-virtual {v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbFull()F

    move-result v3

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    sub-float v4, v2, v3

    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->touchOffset:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_e

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->justPeeked:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->runPeek()V

    return-void

    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_4

    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    if-eqz v3, :cond_e

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->touchOffset:F

    sub-float v3, v2, v3

    const/high16 v4, 0x42a80000    # 84.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v4

    cmpl-float v4, v3, v4

    if-lez v4, :cond_2

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->peekAnim:Landroid/animation/ObjectAnimator;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/animation/Animator;->isStarted()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Landroid/animation/Animator;->cancel()V

    :cond_1
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->justPeeked:Z

    :cond_2
    iget-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->justPeeked:Z

    if-nez v4, :cond_3

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->setInternal(F)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->notifyP()V

    :cond_3
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->track(Landroid/view/MotionEvent;)V

    return-void

    :cond_4
    const/4 v3, 0x1

    if-eq v0, v3, :cond_5

    const/4 v3, 0x3

    if-ne v0, v3, :cond_e

    :cond_5
    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    if-eqz v3, :cond_e

    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->finalY:F

    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tracking:Z

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v4, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbTrack(Z)V

    invoke-virtual {v4, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbPress(Z)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->notifyP()V

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->track(Landroid/view/MotionEvent;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->computeVel()V

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vy:F

    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vx:F

    const/4 v6, 0x0

    const/4 v7, 0x0

    cmpl-float v5, v3, v6

    if-gez v5, :cond_6

    const/4 v7, 0x1

    :cond_6
    cmpl-float v5, v4, v6

    if-gez v5, :cond_7

    neg-float v4, v4

    :cond_7
    const/high16 v5, 0x43480000    # 200.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v5

    cmpl-float v8, v4, v5

    if-lez v8, :cond_8

    move v4, v5

    :cond_8
    float-to-double v0, v3

    float-to-double v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v3, v0

    const v5, 0x453b8000    # 3000.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v5

    cmpl-float v8, v3, v5

    if-lez v8, :cond_9

    move v3, v5

    :cond_9
    move v5, v3

    if-eqz v7, :fs_a

    neg-float v5, v5

    :fs_a
    invoke-static {p1, v5}, Lcom/techno/technoui/themes/common/notification/FastSwipe;->adjust(Landroid/view/MotionEvent;F)F

    move-result v5

    const/4 v7, 0x0

    cmpl-float v8, v5, v6

    if-gez v8, :fs_b

    const/4 v7, 0x1

    neg-float v5, v5

    :fs_b
    move v3, v5
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->finalY:F

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->initY:F

    sub-float/2addr v1, v2

    cmpl-float v2, v1, v6

    if-gez v2, :cond_a

    neg-float v1, v1

    :cond_a
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v2

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_b

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v2

    cmpl-float v2, v3, v2

    if-gez v2, :cond_c

    :cond_b
    const/4 v3, 0x0

    :cond_c
    if-eqz v7, :cond_d

    neg-float v3, v3

    :cond_d
    const/4 v2, 0x1

    invoke-direct {p0, v3, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fling(FZ)V

    :cond_e
    return-void
.end method

.method public refit(F)V
    .locals 2

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_0

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    cmpl-float v1, v0, p1

    if-eqz v1, :cond_1

    :cond_0
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbSet(F)V

    :cond_1
    return-void
.end method

.method public setExpandedHeight(F)V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->r:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->setInternal(F)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->notifyP()V

    return-void
.end method

.method public stop()V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->end()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    :cond_0
    return-void
.end method

.method public tick(J)V
    .locals 9

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Landroid/animation/TimeAnimator;

    invoke-direct {v0}, Landroid/animation/TimeAnimator;-><init>()V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->r:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;

    invoke-virtual {v0, v1}, Landroid/animation/TimeAnimator;->setTimeListener(Landroid/animation/TimeAnimator$TimeListener;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->timeAnim:Landroid/animation/TimeAnimator;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->peekAnim:Landroid/animation/ObjectAnimator;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/animation/Animator;->cancel()V

    :cond_0
    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbFull()F

    move-result v1

    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    cmpl-float v3, v2, v1

    if-lez v3, :cond_1

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vel:F

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v4

    neg-float v4, v4

    cmpl-float v5, v3, v4

    if-ltz v5, :cond_1

    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    iput-boolean v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    return-void

    :cond_1
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vel:F

    const/4 v4, 0x0

    cmpl-float v5, v3, v4

    if-nez v5, :cond_3

    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->finalY:F

    div-float/2addr v5, v1

    const/high16 v6, 0x3f000000    # 0.5f

    cmpl-float v7, v5, v6

    const/4 v8, 0x0

    if-gez v7, :cond_2

    const/4 v8, 0x1

    :cond_2
    iput-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    return-void

    :cond_3
    const/4 v8, 0x0

    cmpl-float v5, v2, v4

    if-lez v5, :cond_4

    cmpl-float v5, v3, v4

    if-gez v5, :cond_4

    const/4 v8, 0x1

    :cond_4
    iput-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    return-void

    :cond_5
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_d

    long-to-float v0, p1

    const v1, 0x3a83126f    # 0.001f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->fh:F

    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    const/high16 v3, 0x44fa0000    # 2000.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v3

    if-eqz v2, :cond_6

    neg-float v3, v3

    :cond_6
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vel:F

    mul-float/2addr v3, v0

    add-float/2addr v4, v3

    if-eqz v2, :cond_7

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v3

    neg-float v3, v3

    cmpl-float v5, v4, v3

    if-lez v5, :cond_8

    move v4, v3

    goto :goto_0

    :cond_7
    const v3, 0x453b8000    # 3000.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->d(F)F

    move-result v3

    cmpl-float v5, v4, v3

    if-lez v5, :cond_8

    move v4, v3

    :cond_8
    :goto_0
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vel:F

    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    mul-float v6, v4, v0

    add-float/2addr v5, v6

    iget-boolean v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    if-eqz v6, :cond_9

    cmpl-float v6, v5, v1

    if-gez v6, :cond_9

    move v5, v1

    :cond_9
    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->setInternal(F)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->notifyP()V

    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->vel:F

    const/4 v6, 0x0

    cmpl-float v7, v5, v6

    if-eqz v7, :cond_c

    iget v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->eh:F

    iget-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    if-eqz v8, :cond_a

    cmpl-float v8, v7, v6

    if-eqz v8, :cond_c

    :cond_a
    iget-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->rubber:Z

    if-nez v8, :cond_b

    iget-boolean v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->closing:Z

    if-nez v8, :cond_d

    :cond_b
    cmpl-float v8, v7, v1

    if-eqz v8, :cond_c

    goto :goto_1

    :cond_c
    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->panel:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->r:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;

    invoke-virtual {v5, v6}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_d
    :goto_1
    return-void
.end method
