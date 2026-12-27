.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
.super Landroid/widget/ViewFlipper;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
.source "KeyguardSecurityViewFlipper44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "KeyguardSecurityViewFlipper44"

.field private mTempRect:Landroid/graphics/Rect;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 45
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 49
    invoke-direct { p0, p1, p2 }, Landroid/widget/ViewFlipper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 42
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
  .line 50
    return-void
.end method

.method private makeChildMeasureSpec(II)I
  .registers 4
  .prologue
    const/high16 v0, 0x40000000
  .line 230
    packed-switch p2, :L2
  .line 241
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
  :L0
  .line 244
    invoke-static { p1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    return v0
  :L1
  .line 232
    const/high16 v0, 0x80000000
  .line 234
    goto :L0
  .line 230
  :L2
  .packed-switch -2
    :L1
    :L0
  .end packed-switch
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
  .registers 3
  .prologue
  .line 162
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    return v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 38
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->generateLayoutParams(Landroid/util/AttributeSet;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 167
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    if-eqz v0, :L1
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;)V
  :L0
    return-object v0
  :L1
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
  .registers 3
  .prologue
  .line 38
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->generateLayoutParams(Landroid/util/AttributeSet;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
  .registers 4
  .prologue
  .line 172
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method public getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 125
    if-eqz v0, :L1
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
  :L0
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .registers 3
  .prologue
  .line 69
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getDisplayedChild()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 70
    instance-of v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    if-eqz v1, :L1
  .line 71
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  :L0
  .line 73
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public hideBouncer(I)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 150
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v4
    move v1, v2
  :L0
  .line 151
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L4
  .line 152
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 153
    instance-of v3, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    if-eqz v3, :L2
  .line 154
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .line 155
    if-ne v0, v4, :L3
    move v3, p1
  :L1
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->hideBouncer(I)V
  :L2
  .line 151
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
    move v3, v2
  .line 155
    goto :L1
  :L4
  .line 158
    return-void
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 118
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 119
    if-eqz v0, :L1
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->needsInput()Z
    move-result v0
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected onMeasure(II)V
  .registers 16
  .prologue
  .line 177
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v6
  .line 178
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v7
  .line 188
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v5
  .line 189
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v3
  .line 192
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildCount()I
    move-result v8
  .line 193
    const/4 v0, 0
    move v4, v0
    move v2, v3
    move v1, v5
  :L0
    if-ge v4, v8, :L3
  .line 194
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 195
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
  .line 197
    iget v9, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxWidth:I
    if-lez v9, :L1
    iget v9, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxWidth:I
    if-ge v9, v1, :L1
  .line 198
    iget v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxWidth:I
  :L1
  .line 200
    iget v9, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxHeight:I
    if-lez v9, :L10
    iget v9, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxHeight:I
    if-ge v9, v2, :L10
  .line 201
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxHeight:I
  :L2
  .line 193
    add-int/lit8 v4, v4, 1
    move v2, v0
    goto :L0
  :L3
  .line 205
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getPaddingRight()I
    move-result v4
    add-int v9, v0, v4
  .line 206
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getPaddingBottom()I
    move-result v4
    add-int v10, v0, v4
  .line 207
    sub-int v11, v1, v9
  .line 208
    sub-int v12, v2, v10
  .line 210
    const/high16 v0, 0x40000000
    if-ne v6, v0, :L7
    move v4, v5
  :L4
  .line 211
    const/high16 v0, 0x40000000
    if-ne v7, v0, :L8
    move v0, v3
  :L5
  .line 212
    const/4 v1, 0
    move v2, v0
  :L6
    if-ge v1, v8, :L9
  .line 213
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v6
  .line 214
    invoke-virtual { v6 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
  .line 216
    iget v7, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->width:I
    invoke-direct { p0, v11, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->makeChildMeasureSpec(II)I
    move-result v7
  .line 217
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->height:I
    invoke-direct { p0, v12, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->makeChildMeasureSpec(II)I
    move-result v0
  .line 219
    invoke-virtual { v6, v7, v0 }, Landroid/view/View;->measure(II)V
  .line 221
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    sub-int v7, v5, v9
    invoke-static { v0, v7 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 222
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    sub-int v6, v3, v10
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 212
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L6
  :L7
  .line 210
    const/4 v4, 0
    goto :L4
  :L8
  .line 211
    const/4 v0, 0
    goto :L5
  :L9
  .line 224
    add-int v0, v4, v9
    add-int v1, v2, v10
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->setMeasuredDimension(II)V
  .line 225
    return-void
  :L10
    move v0, v2
    goto :L2
.end method

.method public onPause()V
  .registers 2
  .prologue
  .line 102
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 103
    if-eqz v0, :L0
  .line 104
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onPause()V
  :L0
  .line 106
    return-void
.end method

.method public onResume(I)V
  .registers 3
  .prologue
  .line 110
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 111
    if-eqz v0, :L0
  .line 112
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onResume(I)V
  :L0
  .line 114
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v1, 0
  .line 54
    invoke-super { p0, p1 }, Landroid/widget/ViewFlipper;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/graphics/Rect;->set(IIII)V
    move v0, v1
  :L0
  .line 56
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildCount()I
    move-result v3
    if-ge v0, v3, :L5
  .line 57
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 58
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v4
    if-nez v4, :L3
  .line 59
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->offsetRectIntoDescendantCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 60
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->left:I
    int-to-float v4, v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->top:I
    int-to-float v5, v5
    invoke-virtual { p1, v4, v5 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 61
    invoke-virtual { v3, p1 }, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v3
    if-nez v3, :L1
    if-eqz v2, :L4
  :L1
    const/4 v2, 1
  :L2
  .line 62
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->left:I
    neg-int v3, v3
    int-to-float v3, v3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->mTempRect:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->top:I
    neg-int v4, v4
    int-to-float v4, v4
    invoke-virtual { p1, v3, v4 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  :L3
  .line 56
    add-int/lit8 v0, v0, 1
    goto :L0
  :L4
    move v2, v1
  .line 61
    goto :L2
  :L5
  .line 65
    return v2
.end method

.method public reset()V
  .registers 2
  .prologue
  .line 94
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 95
    if-eqz v0, :L0
  .line 96
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->reset()V
  :L0
  .line 98
    return-void
.end method

.method public setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  .registers 3
  .prologue
  .line 78
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 79
    if-eqz v0, :L0
  .line 80
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  :L0
  .line 82
    return-void
.end method

.method public setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .registers 3
  .prologue
  .line 86
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 87
    if-eqz v0, :L0
  .line 88
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  :L0
  .line 90
    return-void
.end method

.method public showBouncer(I)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 138
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v4
    move v1, v2
  :L0
  .line 139
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L4
  .line 140
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 141
    instance-of v3, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    if-eqz v3, :L2
  .line 142
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .line 143
    if-ne v0, v4, :L3
    move v3, p1
  :L1
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->showBouncer(I)V
  :L2
  .line 139
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
    move v3, v2
  .line 143
    goto :L1
  :L4
  .line 146
    return-void
.end method

.method public showUsabilityHint()V
  .registers 2
  .prologue
  .line 130
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getSecurityView()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 131
    if-eqz v0, :L0
  .line 132
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->showUsabilityHint()V
  :L0
  .line 134
    return-void
.end method
