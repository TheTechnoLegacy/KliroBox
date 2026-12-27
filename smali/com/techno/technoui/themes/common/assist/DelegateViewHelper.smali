.class public Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
.super Ljava/lang/Object;
.source "DelegateViewHelper.java"

.field private mBar:Lcom/techno/technoui/themes/common/assist/AssistHost;

.field private mDelegateView:Landroid/view/View;

.field private mDisabled:Z

.field private mDownPoint:[F

.field mInitialTouch:Landroid/graphics/RectF;

.field private mPanelShowing:Z

.field private mSourceView:Landroid/view/View;

.field private mStarted:Z

.field private mSwapXY:Z

.field private mTempPoint:[I

.field private mTriggerThreshhold:F

.method public constructor <init>(Landroid/view/View;F)V
  .registers 5
  .prologue
    const/4 v1, 2
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 15
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
  .line 16
    new-array v0, v1, [F
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
  .line 20
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mInitialTouch:Landroid/graphics/RectF;
  .line 22
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mSwapXY:Z
  .line 26
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mSourceView:Landroid/view/View;
  .line 27
    iput p2, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTriggerThreshhold:F
  .line 28
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 11
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mSourceView:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDelegateView:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mBar:Lcom/techno/technoui/themes/common/assist/AssistHost;
    if-nez v0, :L1
  :L0
  .line 84
    return v2
  :L1
  .line 43
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mSourceView:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
    invoke-virtual { v0, v3 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 44
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
    aget v0, v0, v2
    int-to-float v5, v0
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
    aget v0, v0, v1
    int-to-float v6, v0
  .line 47
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
  .line 48
    packed-switch v3, :L15
  :L2
  .line 57
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mStarted:Z
    if-eqz v0, :L0
  .line 61
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDisabled:Z
    if-nez v0, :L7
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mPanelShowing:Z
    if-nez v0, :L7
    const/4 v0, 2
    if-ne v3, v0, :L7
  .line 62
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v7
    move v4, v2
  :L3
  .line 63
    add-int/lit8 v0, v7, 1
    if-ge v4, v0, :L7
  .line 64
    if-ge v4, v7, :L11
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getHistoricalX(I)F
    move-result v0
    move v3, v0
  :L4
  .line 65
    if-ge v4, v7, :L12
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getHistoricalY(I)F
    move-result v0
  :L5
  .line 66
    iget-boolean v8, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mSwapXY:Z
    if-eqz v8, :L13
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
    aget v0, v0, v2
    sub-float/2addr v0, v3
  :L6
  .line 67
    iget v3, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTriggerThreshhold:F
    cmpl-float v0, v0, v3
    if-lez v0, :L14
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mBar:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->showSearchPanel()V
  .line 69
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mPanelShowing:Z
  :L7
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDelegateView:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
    invoke-virtual { v0, v3 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
    aget v0, v0, v2
    int-to-float v0, v0
  .line 77
    iget-object v2, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mTempPoint:[I
    aget v1, v2, v1
    int-to-float v1, v1
  .line 79
    sub-float v0, v5, v0
  .line 80
    sub-float v1, v6, v1
  .line 81
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 82
    iget-object v2, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDelegateView:Landroid/view/View;
    invoke-virtual { v2, p1 }, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .line 83
    neg-float v0, v0
    neg-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 84
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mPanelShowing:Z
    goto :L0
  :L8
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDelegateView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L10
    move v0, v1
  :L9
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mPanelShowing:Z
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v4
    aput v4, v0, v2
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    aput v4, v0, v1
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mInitialTouch:Landroid/graphics/RectF;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
    aget v4, v4, v2
    add-float/2addr v4, v5
    iget-object v7, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
    aget v7, v7, v1
    add-float/2addr v7, v6
    invoke-virtual { v0, v4, v7 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mStarted:Z
    goto/16 :L2
  :L10
    move v0, v2
  .line 50
    goto :L9
  :L11
  .line 64
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    move v3, v0
    goto :L4
  :L12
  .line 65
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    goto :L5
  :L13
  .line 66
    iget-object v3, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDownPoint:[F
    aget v3, v3, v1
    sub-float v0, v3, v0
    goto :L6
  :L14
  .line 63
    add-int/lit8 v0, v4, 1
    move v4, v0
    goto/16 :L3
  .line 48
  :L15
  .packed-switch 0
    :L8
  .end packed-switch
.end method

.method public setBar(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .registers 2
  .prologue
  .line 35
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mBar:Lcom/techno/technoui/themes/common/assist/AssistHost;
  .line 36
    return-void
.end method

.method public setDelegateView(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 31
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDelegateView:Landroid/view/View;
  .line 32
    return-void
.end method

.method public setDisabled(Z)V
  .registers 2
  .prologue
  .line 111
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mDisabled:Z
  .line 112
    return-void
.end method

.method public varargs setInitialTouchRegion([Landroid/view/View;)V
  .registers 13
  .prologue
    const/4 v3, 1
    const/4 v1, 0
  .line 89
    new-instance v4, Landroid/graphics/RectF;
    invoke-direct { v4 }, Landroid/graphics/RectF;-><init>()V
  .line 90
    const/4 v0, 2
    new-array v5, v0, [I
    move v0, v1
    move v2, v3
  :L0
  .line 92
    array-length v6, p1
    if-ge v0, v6, :L4
  .line 93
    aget-object v6, p1, v0
  .line 94
    if-nez v6, :L2
  :L1
  .line 92
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 95
    invoke-virtual { v6, v5 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 96
    if-eqz v2, :L3
  .line 97
    aget v2, v5, v1
    int-to-float v2, v2
    aget v7, v5, v3
    int-to-float v7, v7
    aget v8, v5, v1
    invoke-virtual { v6 }, Landroid/view/View;->getWidth()I
    move-result v9
    add-int/2addr v8, v9
    int-to-float v8, v8
    aget v9, v5, v3
    invoke-virtual { v6 }, Landroid/view/View;->getHeight()I
    move-result v6
    add-int/2addr v6, v9
    int-to-float v6, v6
    invoke-virtual { v4, v2, v7, v8, v6 }, Landroid/graphics/RectF;->set(FFFF)V
    move v2, v1
  .line 98
    goto :L1
  :L3
  .line 100
    aget v7, v5, v1
    int-to-float v7, v7
    aget v8, v5, v3
    int-to-float v8, v8
    aget v9, v5, v1
    invoke-virtual { v6 }, Landroid/view/View;->getWidth()I
    move-result v10
    add-int/2addr v9, v10
    int-to-float v9, v9
    aget v10, v5, v3
    invoke-virtual { v6 }, Landroid/view/View;->getHeight()I
    move-result v6
    add-int/2addr v6, v10
    int-to-float v6, v6
    invoke-virtual { v4, v7, v8, v9, v6 }, Landroid/graphics/RectF;->union(FFFF)V
    goto :L1
  :L4
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mInitialTouch:Landroid/graphics/RectF;
    invoke-virtual { v0, v4 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 104
    return-void
.end method

.method public setSwapXY(Z)V
  .registers 2
  .prologue
  .line 107
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->mSwapXY:Z
  .line 108
    return-void
.end method
