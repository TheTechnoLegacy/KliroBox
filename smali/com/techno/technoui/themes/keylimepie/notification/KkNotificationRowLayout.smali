.class public Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;
.super Landroid/view/ViewGroup;
.source "JbNotificationRowLayout.java"

# interfaces
.implements Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;
    }
.end annotation


# static fields
.field private static final APPEAR_ANIM_LEN:I = 0xfa

.field private static final DISAPPEAR_ANIM_LEN:I = 0xfa


# instance fields
.field private listener:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;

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

    .line 46
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 29
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAnimateBounds:Z

    .line 31
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mNumRows:I

    .line 32
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    .line 33
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mHeight:I

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    .line 43
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRemoveViews:Z

    .line 47
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    .line 48
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 49
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v1

    int-to-float v1, v1

    .line 50
    new-instance v2, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-direct {v2, p0, v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;-><init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;FF)V

    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    .line 51
    return-void
.end method

.method static synthetic access$001(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 20
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 4

    .prologue
    .line 119
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 123
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAnimateBounds:Z

    if-eqz v0, :cond_0

    .line 125
    const-string v0, "alpha"

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {p1, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 126
    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 127
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;

    invoke-direct {v1, p0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 134
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 135
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->requestLayout()V

    .line 139
    :cond_0
    return-void

    .line 125
    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public canChildBeDismissed(Landroid/view/View;)Z
    .locals 1

    .prologue
    .line 72
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    invoke-virtual {p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->isClearable()Z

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
    .line 160
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->dismissRowAnimated(Landroid/view/View;I)V

    .line 161
    return-void
.end method

.method public dismissRowAnimated(Landroid/view/View;I)V
    .locals 2

    .prologue
    .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    int-to-float v1, p2

    invoke-virtual {v0, p1, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dismissChild(Landroid/view/View;F)V

    .line 165
    return-void
.end method

.method public getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 92
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildCount()I

    move-result v3

    .line 94
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v4, v0

    move v2, v1

    move v0, v1

    .line 97
    :goto_0
    if-ge v2, v3, :cond_2

    .line 98
    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 99
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_1

    .line 97
    :cond_0
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    .line 102
    :cond_1
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    invoke-static {v1, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->h(Landroid/view/View;I)I

    move-result v5

    add-int/2addr v0, v5

    .line 103
    if-ge v4, v0, :cond_0

    move-object v0, v1

    .line 105
    :goto_1
    return-object v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getChildContentView(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .prologue
    .line 109
    return-object p1
.end method

.method public getForcedHeight()I
    .locals 1

    .prologue
    .line 305
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mHeight:I

    return v0
.end method

.method public isDisappearing(Landroid/view/View;)Z
    .locals 1

    .prologue
    .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isViewRemovalEnabled()Z
    .locals 1

    .prologue
    .line 152
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRemoveViews:Z

    return v0
.end method

.method public moveChild(Landroid/view/View;I)V
    .locals 1

    .prologue
    .line 169
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 170
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 171
    invoke-super {p0, p1, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 172
    return-void
.end method

.method public onBeginDrag(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 84
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->requestDisallowInterceptTouchEvent(Z)V

    .line 85
    return-void
.end method

.method public onChildDismissed(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 76
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRemoveViews:Z

    if-eqz v0, :cond_0

    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->listener:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->listener:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;

    check-cast p1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;->onRowDismissed(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;)V

    .line 79
    :cond_0
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .prologue
    .line 114
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 115
    return-void
.end method

.method public onDragCancelled(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 88
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onLayout(ZIIII)V
    .locals 9

    .prologue
    const/4 v4, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 273
    sub-int v5, p4, p2

    .line 274
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildCount()I

    move-result v6

    move v3, v4

    move v2, v4

    .line 276
    :goto_0
    if-ge v3, v6, :cond_3

    .line 277
    invoke-virtual {p0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 278
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v8, 0x8

    if-ne v0, v8, :cond_0

    move v0, v2

    .line 276
    :goto_1
    add-int/lit8 v3, v3, 0x1

    move v2, v0

    goto :goto_0

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    sub-float v0, v1, v0

    .line 287
    :goto_2
    cmpl-float v8, v0, v1

    if-lez v8, :cond_1

    move v0, v1

    .line 290
    :cond_1
    iget v8, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    invoke-static {v7, v8}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->h(Landroid/view/View;I)I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v0, v8

    float-to-int v0, v0

    .line 291
    add-int v8, v2, v0

    invoke-virtual {v7, v4, v2, v5, v8}, Landroid/view/View;->layout(IIII)V

    .line 293
    add-int/2addr v0, v2

    goto :goto_1

    .line 284
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    sub-float v0, v1, v0

    goto :goto_2

    .line 295
    :cond_3
    return-void

    :cond_4
    move v0, v1

    goto :goto_2
.end method

.method protected onMeasure(II)V
    .locals 7

    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->w(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-static {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->upd(Landroid/view/ViewGroup;Ljava/util/HashMap;)V

    .prologue
    const/16 v6, 0x8

    const/4 v1, 0x0

    .line 227
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildCount()I

    move-result v3

    move v2, v1

    move v0, v1

    .line 231
    :goto_0
    if-ge v2, v3, :cond_2

    .line 232
    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 233
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-ne v5, v6, :cond_1

    .line 231
    :cond_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 236
    :cond_1
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 239
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 241
    :cond_2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mNumRows:I

    if-ne v0, v2, :cond_chg

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getForcedHeight()I

    move-result v2

    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-static {p0, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->total(Landroid/view/ViewGroup;ILjava/util/HashMap;)I

    move-result v4

    if-eq v2, v4, :cond_3

    :cond_chg
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-static {p0, v2, v4}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->total(Landroid/view/ViewGroup;ILjava/util/HashMap;)I

    move-result v2

    .line 245
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mNumRows:I

    .line 246
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAnimateBounds:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->isShown()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 247
    const-string v0, "forcedHeight"

    const/4 v4, 0x1

    new-array v4, v4, [I

    aput v2, v4, v1

    invoke-static {p0, v0, v4}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xfa

    .line 248
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 249
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 257
    :cond_3
    :goto_2
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    move v0, v1

    .line 258
    :goto_3
    if-ge v0, v3, :cond_6

    .line 259
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 260
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-ne v4, v6, :cond_5

    .line 258
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 251
    :cond_4
    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->setForcedHeight(I)V

    goto :goto_2

    .line 263
    :cond_5
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRowHeight:I

    invoke-static {v1, v4}, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->h(Landroid/view/View;I)I

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-virtual {v1, p1, v4}, Landroid/view/View;->measure(II)V

    goto :goto_4

    .line 267
    :cond_6
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getDefaultSize(II)I

    move-result v0

    .line 268
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getForcedHeight()I

    move-result v1

    invoke-static {v1, p2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->resolveSize(II)I

    move-result v1

    .line 266
    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->setMeasuredDimension(II)V

    .line 269
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mSwipeHelper:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public removeView(Landroid/view/View;)V
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x0

    .line 176
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRemoveViews:Z

    if-nez v0, :cond_1

    .line 223
    :cond_0
    :goto_0
    return-void

    .line 182
    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 186
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAnimateBounds:Z

    if-eqz v0, :cond_5

    .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    .line 196
    float-to-double v2, v0

    const-wide v4, 0x3fb999999999999aL    # 0.1

    cmpl-double v1, v2, v4

    if-lez v1, :cond_3

    .line 197
    const-string v1, "alpha"

    new-array v2, v7, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v6, v2, v0

    invoke-static {p1, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 205
    :goto_1
    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 207
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$2;

    invoke-direct {v1, p0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$2;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 216
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 217
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->requestLayout()V

    goto :goto_0

    .line 199
    :cond_3
    cmpl-float v0, v0, v6

    if-lez v0, :cond_4

    .line 201
    invoke-virtual {p1, v6}, Landroid/view/View;->setAlpha(F)V

    .line 203
    :cond_4
    new-array v0, v7, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_1

    .line 221
    :cond_5
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    .line 203
    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAnimateBounds(Z)V
    .locals 0

    .prologue
    .line 58
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAnimateBounds:Z

    .line 59
    return-void
.end method

.method public setForcedHeight(I)V
    .locals 1

    .prologue
    .line 298
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mHeight:I

    if-eq p1, v0, :cond_0

    .line 299
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mHeight:I

    .line 300
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->requestLayout()V

    .line 302
    :cond_0
    return-void
.end method

.method public setListener(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;)V
    .locals 0

    .prologue
    .line 54
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->listener:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;

    .line 55
    return-void
.end method

.method public setViewRemoval(Z)V
    .locals 0

    .prologue
    .line 148
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mRemoveViews:Z

    .line 149
    return-void
.end method
