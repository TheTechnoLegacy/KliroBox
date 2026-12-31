.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
.super Landroid/widget/ScrollView;
.source "ObservableScrollView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
  }
.end annotation

.field private mBlockFlinging:Z

.field private mHandlingTouchEvent:Z

.field private mLastOverscrollAmount:I

.field private mLastX:F

.field private mLastY:F

.field private mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;

.field private mTouchCancelled:Z

.field private mTouchEnabled:Z

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 40
    invoke-direct { p0, p1, p2 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 32
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchEnabled:Z
  .line 41
    return-void
.end method

.method private getMaxScrollY()I
  .registers 5
  .prologue
    const/4 v0, 0
  .line 60
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 62
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 64
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 63
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 66
    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v3, 1
    const/4 v0, 0
  .line 91
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
    if-nez v1, :L3
  .line 92
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchEnabled:Z
    if-nez v1, :L1
  .line 93
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchCancelled:Z
  :L0
  .line 107
    return v0
  :L1
  .line 96
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchCancelled:Z
  :L2
  .line 107
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
  :L3
  .line 97
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchCancelled:Z
    if-nez v1, :L0
  .line 99
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchEnabled:Z
    if-nez v1, :L2
  .line 100
    invoke-static { p1 }, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    move-result-object v1
  .line 101
    const/4 v2, 3
    invoke-virtual { v1, v2 }, Landroid/view/MotionEvent;->setAction(I)V
  .line 102
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .line 103
    invoke-virtual { v1 }, Landroid/view/MotionEvent;->recycle()V
  .line 104
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchCancelled:Z
    goto :L0
.end method

.method public fling(I)V
  .registers 3
  .prologue
  .line 133
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mBlockFlinging:Z
    if-nez v0, :L0
  .line 134
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->fling(I)V
  :L0
  .line 136
    return-void
.end method

.method public isHandlingTouchEvent()Z
  .registers 2
  .prologue
  .line 56
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mHandlingTouchEvent:Z
    return v0
.end method

.method public isScrolledToBottom()Z
  .registers 3
  .prologue
  .line 52
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getScrollY()I
    move-result v0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getMaxScrollY()I
    move-result v1
    if-ne v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 81
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mHandlingTouchEvent:Z
  .line 82
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastX:F
  .line 83
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastY:F
  .line 84
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 85
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mHandlingTouchEvent:Z
  .line 86
    return v0
.end method

.method protected onOverScrolled(IIZZ)V
  .registers 9
  .prologue
  .line 140
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/ScrollView;->onOverScrolled(IIZZ)V
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
    if-eqz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastOverscrollAmount:I
    if-lez v0, :L0
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastX:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastY:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastOverscrollAmount:I
    invoke-interface { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;->onOverscrolled(FFI)V
  :L0
  .line 144
    return-void
.end method

.method protected onScrollChanged(IIII)V
  .registers 6
  .prologue
  .line 112
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/ScrollView;->onScrollChanged(IIII)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
    if-eqz v0, :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;->onScrollChanged()V
  :L0
  .line 116
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 71
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mHandlingTouchEvent:Z
  .line 72
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastX:F
  .line 73
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastY:F
  .line 74
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 75
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mHandlingTouchEvent:Z
  .line 76
    return v0
.end method

.method protected overScrollBy(IIIIIIIIZ)Z
  .registers 13
  .prologue
  .line 122
    const/4 v0, 0
    add-int v1, p4, p2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getMaxScrollY()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mLastOverscrollAmount:I
  .line 123
    invoke-super/range { p0 .. p9 }, Landroid/widget/ScrollView;->overScrollBy(IIIIIIIIZ)Z
    move-result v0
    return v0
.end method

.method public setBlockFlinging(Z)V
  .registers 2
  .prologue
  .line 128
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mBlockFlinging:Z
  .line 129
    return-void
.end method

.method public setListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;)V
  .registers 2
  .prologue
  .line 44
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
  .line 45
    return-void
.end method

.method public setTouchEnabled(Z)V
  .registers 2
  .prologue
  .line 48
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->mTouchEnabled:Z
  .line 49
    return-void
.end method
