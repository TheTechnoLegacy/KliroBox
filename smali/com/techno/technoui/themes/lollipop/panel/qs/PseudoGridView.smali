.class public Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;
.super Landroid/view/ViewGroup;
.source "PseudoGridView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;
  }
.end annotation

.field private mHorizontalSpacing:I

.field private mNumColumns:I

.field private mVerticalSpacing:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v0, 3
    const/high16 v1, 0x40800000
  .line 43
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 38
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
  .line 45
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
  .line 46
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mVerticalSpacing:I
  .line 47
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mHorizontalSpacing:I
  .line 48
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 20
  .prologue
  .line 90
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L6
    const/4 v0, 1
  :L0
  .line 91
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getChildCount()I
    move-result v6
  .line 92
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    add-int/2addr v1, v6
    add-int/lit8 v1, v1, -1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    div-int v7, v1, v2
  .line 93
    const/4 v2, 0
  .line 94
    const/4 v1, 0
    move v4, v1
    move v5, v2
  :L1
    if-ge v4, v7, :L11
  .line 95
    if-eqz v0, :L7
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getWidth()I
    move-result v1
  :L2
  .line 96
    const/4 v3, 0
  .line 97
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    mul-int/2addr v2, v4
  .line 98
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    add-int/2addr v8, v2
    invoke-static { v8, v6 }, Ljava/lang/Math;->min(II)I
    move-result v8
  :L3
  .line 99
    if-ge v2, v8, :L9
  .line 100
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getChildAt(I)Landroid/view/View;
    move-result-object v9
  .line 101
    invoke-virtual { v9 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
  .line 102
    invoke-virtual { v9 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v11
  .line 103
    if-eqz v0, :L4
  .line 104
    sub-int/2addr v1, v10
  :L4
  .line 106
    add-int v12, v1, v10
    add-int v13, v5, v11
    invoke-virtual { v9, v1, v5, v12, v13 }, Landroid/view/View;->layout(IIII)V
  .line 107
    invoke-static { v3, v11 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 108
    if-eqz v0, :L8
  .line 109
    iget v9, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mHorizontalSpacing:I
    sub-int/2addr v1, v9
  :L5
  .line 99
    add-int/lit8 v2, v2, 1
    goto :L3
  :L6
  .line 90
    const/4 v0, 0
    goto :L0
  :L7
  .line 95
    const/4 v1, 0
    goto :L2
  :L8
  .line 111
    iget v9, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mHorizontalSpacing:I
    add-int/2addr v9, v10
    add-int/2addr v1, v9
    goto :L5
  :L9
  .line 114
    add-int v1, v5, v3
  .line 115
    if-lez v4, :L10
  .line 116
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mVerticalSpacing:I
    add-int/2addr v1, v2
  :L10
  .line 94
    add-int/lit8 v2, v4, 1
    move v4, v2
    move v5, v1
    goto :L1
  :L11
  .line 119
    return-void
.end method

.method protected onMeasure(II)V
  .registers 16
  .prologue
  .line 52
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    if-nez v0, :L0
  .line 53
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "Needs a maximum width"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 55
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v5
  .line 57
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    add-int/lit8 v0, v0, -1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mHorizontalSpacing:I
    mul-int/2addr v0, v1
    sub-int v0, v5, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    div-int/2addr v0, v1
  .line 58
    const/high16 v1, 0x40000000
    invoke-static { v0, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v6
  .line 59
    const/4 v7, 0
  .line 60
    const/4 v1, 0
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getChildCount()I
    move-result v8
  .line 62
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    add-int/2addr v0, v8
    add-int/lit8 v0, v0, -1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    div-int v9, v0, v2
  .line 63
    const/4 v0, 0
    move v3, v0
    move v4, v1
  :L1
    if-ge v3, v9, :L8
  .line 64
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    mul-int/2addr v0, v3
  .line 65
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mNumColumns:I
    add-int/2addr v1, v0
    invoke-static { v1, v8 }, Ljava/lang/Math;->min(II)I
    move-result v10
  .line 66
    const/4 v2, 0
    move v1, v0
  :L2
  .line 67
    if-ge v1, v10, :L3
  .line 68
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getChildAt(I)Landroid/view/View;
    move-result-object v11
  .line 69
    invoke-virtual { v11, v6, v7 }, Landroid/view/View;->measure(II)V
  .line 70
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v11
    invoke-static { v2, v11 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 67
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 72
    const/high16 v1, 0x40000000
    invoke-static { v2, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  :L4
  .line 73
    if-ge v0, v10, :L6
  .line 74
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getChildAt(I)Landroid/view/View;
    move-result-object v11
  .line 75
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v12
    if-eq v12, v2, :L5
  .line 76
    invoke-virtual { v11, v6, v1 }, Landroid/view/View;->measure(II)V
  :L5
  .line 73
    add-int/lit8 v0, v0, 1
    goto :L4
  :L6
  .line 79
    add-int v0, v4, v2
  .line 80
    if-lez v3, :L7
  .line 81
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->mVerticalSpacing:I
    add-int/2addr v0, v1
  :L7
  .line 63
    add-int/lit8 v1, v3, 1
    move v3, v1
    move v4, v0
    goto :L1
  :L8
  .line 85
    invoke-static { v4, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->getDefaultSize(II)I
    move-result v0
    invoke-virtual { p0, v5, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;->setMeasuredDimension(II)V
  .line 86
    return-void
.end method
