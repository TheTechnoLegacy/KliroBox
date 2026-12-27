.class public abstract Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
.super Landroid/widget/FrameLayout;
.source "ExpandableView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
  }
.end annotation

.field private mActualHeight:I

.field private mActualHeightInitialized:Z

.field protected mClipTopAmount:I

.field private mDark:Z

.field private mMatchParentViews:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private final mMaxNotificationHeight:I

.field private mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
  .line 46
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 43
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mMatchParentViews:Ljava/util/ArrayList;
  .line 47
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_max_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mMaxNotificationHeight:I
  .line 49
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 122
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->filterMotionEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
  .line 123
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L0
  .line 125
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected filterMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 129
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 130
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mClipTopAmount:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeight:I
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gez v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 129
    return v0
  :L2
  .line 130
    const/4 v0, 0
    goto :L1
.end method

.method public getActualHeight()I
  .registers 2
  .prologue
  .line 158
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeight:I
    return v0
.end method

.method public getClipTopAmount()I
  .registers 2
  .prologue
  .line 234
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mClipTopAmount:I
    return v0
.end method

.method public getDrawingRect(Landroid/graphics/Rect;)V
  .registers 5
  .prologue
  .line 294
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 295
    iget v0, p1, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationX()F
    move-result v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Landroid/graphics/Rect;->left:I
  .line 296
    iget v0, p1, Landroid/graphics/Rect;->right:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationX()F
    move-result v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Landroid/graphics/Rect;->right:I
  .line 297
    iget v0, p1, Landroid/graphics/Rect;->top:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v1
    add-float/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Landroid/graphics/Rect;->bottom:I
  .line 298
    iget v0, p1, Landroid/graphics/Rect;->top:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Landroid/graphics/Rect;->top:I
  .line 299
    return-void
.end method

.method protected getInitialHeight()I
  .registers 2
  .prologue
  .line 117
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getHeight()I
    move-result v0
    return v0
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 220
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getHeight()I
    move-result v0
    return v0
.end method

.method public getMaxHeight()I
  .registers 2
  .prologue
  .line 165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getHeight()I
    move-result v0
    return v0
.end method

.method public getMinHeight()I
  .registers 2
  .prologue
  .line 172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getHeight()I
    move-result v0
    return v0
.end method

.method public isContentExpandable()Z
  .registers 2
  .prologue
  .line 245
    const/4 v0, 0
    return v0
.end method

.method public isDark()Z
  .registers 2
  .prologue
  .line 196
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mDark:Z
    return v0
.end method

.method public isTransparent()Z
  .registers 2
  .prologue
  .line 255
    const/4 v0, 0
    return v0
.end method

.method public notifyHeightChanged()V
  .registers 2
  .prologue
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
    if-eqz v0, :L0
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;->onHeightChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  :L0
  .line 252
    return-void
.end method

.method public onHeightReset()V
  .registers 2
  .prologue
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
    if-eqz v0, :L0
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;->onReset(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  :L0
  .line 281
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 7
  .prologue
  .line 98
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 99
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeightInitialized:Z
    if-nez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeight:I
    if-nez v0, :L0
  .line 100
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getInitialHeight()I
    move-result v0
  .line 101
    if-eqz v0, :L0
  .line 102
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(I)V
  :L0
  .line 105
    return-void
.end method

.method protected onMeasure(II)V
  .registers 15
  .prologue
    const/4 v1, 1
    const/high16 v3, 0x80000000
    const/high16 v11, 0x40000000
    const/4 v5, 0
  .line 53
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mMaxNotificationHeight:I
  .line 54
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v2
  .line 55
    if-ne v2, v11, :L7
    move v6, v1
  :L0
  .line 56
    if-ne v2, v3, :L8
  :L1
  .line 57
    if-nez v6, :L2
    if-eqz v1, :L3
  :L2
  .line 58
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 59
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L3
  .line 61
    invoke-static { v0, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 63
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getChildCount()I
    move-result v7
    move v4, v5
    move v3, v5
  :L4
  .line 64
    if-ge v4, v7, :L11
  .line 65
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getChildAt(I)Landroid/view/View;
    move-result-object v8
  .line 67
    invoke-virtual { v8 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v9
  .line 68
    iget v1, v9, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v10, -1
    if-eq v1, v10, :L10
  .line 69
    iget v1, v9, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-ltz v1, :L15
  .line 71
    iget v1, v9, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-le v1, v0, :L9
  .line 72
    invoke-static { v0, v11 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  :L5
  .line 75
    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 76
    invoke-static { p1, v5, v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getChildMeasureSpec(III)I
    move-result v9
  .line 75
    invoke-virtual { v8, v9, v1 }, Landroid/view/View;->measure(II)V
  .line 78
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
  .line 79
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  :L6
  .line 64
    add-int/lit8 v4, v4, 1
    move v3, v1
    goto :L4
  :L7
    move v6, v5
  .line 55
    goto :L0
  :L8
    move v1, v5
  .line 56
    goto :L1
  :L9
  .line 73
    iget v1, v9, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-static { v1, v11 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
    goto :L5
  :L10
  .line 81
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mMatchParentViews:Ljava/util/ArrayList;
    invoke-virtual { v1, v8 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move v1, v3
    goto :L6
  :L11
  .line 84
    if-eqz v6, :L12
    move v3, v0
  :L12
  .line 85
    invoke-static { v3, v11 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mMatchParentViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L13
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L14
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 88
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 87
    invoke-static { p1, v5, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getChildMeasureSpec(III)I
    move-result v4
    invoke-virtual { v0, v4, v1 }, Landroid/view/View;->measure(II)V
    goto :L13
  :L14
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mMatchParentViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 92
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 93
    invoke-virtual { p0, v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setMeasuredDimension(II)V
  .line 94
    return-void
  :L15
    move v1, v2
    goto :L5
.end method

.method public abstract performAddAnimation(JJ)V
.end method

.method public abstract performRemoveAnimation(JFLjava/lang/Runnable;)V
.end method

.method protected resetActualHeight()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 111
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeight:I
  .line 112
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeightInitialized:Z
  .line 113
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->requestLayout()V
  .line 114
    return-void
.end method

.method public setActualHeight(I)V
  .registers 3
  .prologue
  .line 149
    const/4 v0, 1
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(IZ)V
  .line 150
    return-void
.end method

.method public setActualHeight(IZ)V
  .registers 4
  .prologue
  .line 141
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeightInitialized:Z
  .line 142
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mActualHeight:I
  .line 143
    if-eqz p2, :L0
  .line 144
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->notifyHeightChanged()V
  :L0
  .line 146
    return-void
.end method

.method public setBelowSpeedBump(Z)V
  .registers 2
  .prologue
  .line 275
    return-void
.end method

.method public setClipTopAmount(I)V
  .registers 2
  .prologue
  .line 230
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mClipTopAmount:I
  .line 231
    return-void
.end method

.method public setDark(ZZJ)V
  .registers 5
  .prologue
  .line 192
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mDark:Z
  .line 193
    return-void
.end method

.method public setDimmed(ZZ)V
  .registers 3
  .prologue
  .line 182
    return-void
.end method

.method public setHideSensitive(ZZJJ)V
  .registers 7
  .prologue
  .line 214
    return-void
.end method

.method public setHideSensitiveForIntrinsicHeight(Z)V
  .registers 2
  .prologue
  .line 207
    return-void
.end method

.method public setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
  .registers 2
  .prologue
  .line 238
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
  .line 239
    return-void
.end method
