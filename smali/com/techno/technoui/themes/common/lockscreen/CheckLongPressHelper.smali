.class public Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
.super Ljava/lang/Object;
.source "CheckLongPressHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
  }
.end annotation

.field private mDownX:F

.field private mDownY:F

.field private mHasPerformedLongPress:Z

.field private mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;

.field private mSlop:I

.field private mView:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mView:Landroid/view/View;
  .line 30
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mSlop:I
  .line 31
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Landroid/view/View;
  .registers 2
  .prologue
  .line 8
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mView:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Z
  .registers 2
  .prologue
  .line 8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mHasPerformedLongPress:Z
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;Z)Z
  .registers 2
  .prologue
  .line 8
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mHasPerformedLongPress:Z
    return p1
.end method

.method public cancelLongPress()V
  .registers 3
  .prologue
  .line 50
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mHasPerformedLongPress:Z
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
    if-eqz v0, :L0
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mView:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
    invoke-virtual { v0, v1 }, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 53
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
  :L0
  .line 55
    return-void
.end method

.method public hasPerformedLongPress()Z
  .registers 2
  .prologue
  .line 58
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mHasPerformedLongPress:Z
    return v0
.end method

.method public onMove(Landroid/view/MotionEvent;)V
  .registers 4
  .prologue
  .line 44
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mDownX:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mSlop:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-gtz v0, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mDownY:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mSlop:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L1
  :L0
  .line 45
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->cancelLongPress()V
  :L1
  .line 47
    return-void
.end method

.method public postCheckForLongPress(Landroid/view/MotionEvent;)V
  .registers 6
  .prologue
  .line 34
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mHasPerformedLongPress:Z
  .line 35
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mDownX:F
  .line 36
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mDownY:F
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
    if-nez v0, :L0
  .line 38
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;-><init>(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
  :L0
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mView:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->mPendingCheckForLongPress:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v2
    int-to-long v2, v2
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 41
    return-void
.end method
