.class public Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
.super Landroid/view/ViewGroup;
.source "JbNotificationRowLayout.java"

# interfaces
.implements Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;
    }
.end annotation


# static fields
.field private static final APPEAR_ANIM_LEN:I = 0xfa

.field private static final DISAPPEAR_ANIM_LEN:I = 0xfa


# instance fields
.field private listener:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;

.field mAnimateBounds:Z

.field mAppearingViews:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/view/View;",
            "Landroid/animation/ValueAnimator;",
            ">;"
        }
    .end annotation
.end field

.field mDisappearingViews:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/view/View;",
            "Landroid/animation/ValueAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private mExpand:Lcom/techno/technoui/themes/jellybean/notification/JbExpand;

.field mHeight:I

.field mNumRows:I

.field mRemoveViews:Z

.field mRowHeight:I

.field private final mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAnimateBounds:Z

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mNumRows:I

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRowHeight:I

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mHeight:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRemoveViews:Z

    iput p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRowHeight:I

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-direct {v2, p0, v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;-><init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;FF)V

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;

    invoke-direct {v0, p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mExpand:Lcom/techno/technoui/themes/jellybean/notification/JbExpand;

    return-void
.end method

.method static synthetic access$001(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;Landroid/view/View;)V
    .locals 0

    .prologue
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method private childrenBusy()Z
    .locals 4

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    invoke-virtual {v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->isBusy()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 4

    .prologue
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAnimateBounds:Z

    if-eqz v0, :cond_0

    const-string v0, "alpha"

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {p1, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$1;

    invoke-direct {v1, p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$1;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->requestLayout()V

    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->updateExpansion()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public canChildBeDismissed(Landroid/view/View;)Z
    .locals 1

    .prologue
    instance-of v0, p1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    invoke-virtual {p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->isClearable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public dismissRowAnimated(Landroid/view/View;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->dismissRowAnimated(Landroid/view/View;I)V

    return-void
.end method

.method public dismissRowAnimated(Landroid/view/View;I)V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    int-to-float v1, p2

    invoke-virtual {v0, p1, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dismissChild(Landroid/view/View;F)V

    return-void
.end method

.method public getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
    .locals 6

    .prologue
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_loop
    if-ge v2, v1, :cond_none

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_next

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    if-lt v0, v4, :cond_next

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    if-ge v0, v4, :cond_next

    return-object v3

    :cond_next
    add-int/lit8 v2, v2, 0x1

    goto :goto_loop

    :cond_none
    const/4 v3, 0x0

    return-object v3
.end method

.method public getChildContentView(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .prologue
    return-object p1
.end method

.method public getForcedHeight()I
    .locals 1

    .prologue
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mHeight:I

    return v0
.end method

.method public isDisappearing(Landroid/view/View;)Z
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isViewRemovalEnabled()Z
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRemoveViews:Z

    return v0
.end method

.method public moveChild(Landroid/view/View;I)V
    .locals 1

    .prologue
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-super {p0, p1, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public onBeginDrag(Landroid/view/View;)V
    .locals 1

    .prologue
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public onChildDismissed(Landroid/view/View;)V
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRemoveViews:Z

    if-eqz v0, :cond_0

    instance-of v0, p1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->listener:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->listener:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;

    check-cast p1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;->onRowDismissed(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;)V

    :cond_0
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .prologue
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onDragCancelled(Landroid/view/View;)V
    .locals 0

    .prologue
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mExpand:Lcom/techno/technoui/themes/jellybean/notification/JbExpand;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;->onIntercept(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onLayout(ZIIII)V
    .locals 9

    .prologue
    const/4 v4, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-int v5, p4, p2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v6

    move v3, v4

    move v2, v4

    :goto_0
    if-ge v3, v6, :cond_3

    invoke-virtual {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v8, 0x8

    if-ne v0, v8, :cond_0

    move v0, v2

    :goto_1
    add-int/lit8 v3, v3, 0x1

    move v2, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    sub-float v0, v1, v0

    :goto_2
    cmpl-float v8, v0, v1

    if-lez v8, :cond_1

    move v0, v1

    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v0, v8

    float-to-int v0, v0

    add-int v8, v2, v0

    invoke-virtual {v7, v4, v2, v5, v8}, Landroid/view/View;->layout(IIII)V

    add-int/2addr v0, v2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    sub-float v0, v1, v0

    goto :goto_2

    :cond_3
    return-void

    :cond_4
    move v0, v1

    goto :goto_2
.end method

.method protected onMeasure(II)V
    .locals 9

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v3

    const/4 v1, 0x0

    move v2, v1

    move v0, v1

    const/4 v8, 0x0

    invoke-static {v8, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    :goto_0
    if-ge v2, v3, :cond_1

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-eq v5, v6, :cond_0

    invoke-virtual {v4, p1, v8}, Landroid/view/View;->measure(II)V

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    add-int/2addr v0, v5

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mNumRows:I

    if-eq v0, v2, :cond_4

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mNumRows:I

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getRootView()Landroid/view/View;

    move-result-object v4

    instance-of v5, v4, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    if-eqz v5, :cond_2

    check-cast v4, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    new-instance v5, Lcom/techno/technoui/themes/jellybean/notification/JbRefit;

    invoke-direct {v5, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbRefit;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->childrenBusy()Z

    move-result v4

    if-nez v4, :cond_3

    iget-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAnimateBounds:Z

    if-eqz v4, :cond_3

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->isShown()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "forcedHeight"

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v6, 0x0

    aput v0, v5, v6

    invoke-static {p0, v4, v5}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v4

    const-wide/16 v5, 0xfa

    invoke-virtual {v4, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {v4}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->setForcedHeight(I)V

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getDefaultSize(II)I

    move-result v0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getForcedHeight()I

    move-result v1

    invoke-static {v1, p2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->resolveSize(II)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mExpand:Lcom/techno/technoui/themes/jellybean/notification/JbExpand;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbExpand;->onTouch(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public removeView(Landroid/view/View;)V
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRemoveViews:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAnimateBounds:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    float-to-double v2, v0

    const-wide v4, 0x3fb999999999999aL    # 0.1

    cmpl-double v1, v2, v4

    if-lez v1, :cond_3

    const-string v1, "alpha"

    new-array v2, v7, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v6, v2, v0

    invoke-static {p1, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    :goto_1
    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$2;

    invoke-direct {v1, p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$2;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->requestLayout()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->updateExpansion()V

    goto :goto_0

    :cond_3
    cmpl-float v0, v0, v6

    if-lez v0, :cond_4

    invoke-virtual {p1, v6}, Landroid/view/View;->setAlpha(F)V

    :cond_4
    new-array v0, v7, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_1

    :cond_5
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->updateExpansion()V

    goto :goto_0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAnimateBounds(Z)V
    .locals 0

    .prologue
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mAnimateBounds:Z

    return-void
.end method

.method public setForcedHeight(I)V
    .locals 1

    .prologue
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mHeight:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mHeight:I

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setListener(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;)V
    .locals 0

    .prologue
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->listener:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;

    return-void
.end method

.method public setViewRemoval(Z)V
    .locals 0

    .prologue
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mRemoveViews:Z

    return-void
.end method

.method public updateExpansion()V
    .locals 6

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :cond_0
    :goto_0
    if-ge v1, v0, :cond_3

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    instance-of v4, v3, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_0

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    check-cast v3, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    invoke-virtual {v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->isUserLocked()Z

    move-result v4

    if-nez v4, :cond_2

    if-eqz v2, :cond_1

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->setExpanded(Z)V

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->isUserExpanded()Z

    move-result v4

    if-nez v4, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->setExpanded(Z)V

    :cond_2
    :goto_1
    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    return-void
.end method
