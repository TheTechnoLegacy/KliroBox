.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;
.super Landroid/widget/Button;
.source "DismissViewButton.java"

.field private mActiveDrawable:Landroid/graphics/drawable/Drawable;

.field private mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;

.field private final mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 40
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 41
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 44
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 45
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 48
    const/4 v0, 0
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 49
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 9
  .prologue
    const/4 v3, 0
  .line 53
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 54
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->dismiss_all_shape_animation:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 55
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/AnimatedVectorDrawable;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
  .line 59
    invoke-virtual { v1 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->getIntrinsicWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
  .line 60
    invoke-virtual { v2 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->getIntrinsicHeight()I
    move-result v2
  .line 57
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->setBounds(IIII)V
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->dismiss_all_shape:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
  .line 65
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
  .line 66
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 63
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mActiveDrawable:Landroid/graphics/drawable/Drawable;
  .line 69
    return-void
.end method

.method public getDrawingRect(Landroid/graphics/Rect;)V
  .registers 5
  .prologue
  .line 116
    invoke-super { p0, p1 }, Landroid/widget/Button;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 117
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getTranslationX()F
    move-result v1
  .line 118
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getTranslationY()F
    move-result v0
  .line 119
    iget v2, p1, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    add-float/2addr v2, v1
    float-to-int v2, v2
    iput v2, p1, Landroid/graphics/Rect;->left:I
  .line 120
    iget v2, p1, Landroid/graphics/Rect;->right:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, p1, Landroid/graphics/Rect;->right:I
  .line 121
    iget v1, p1, Landroid/graphics/Rect;->top:I
    int-to-float v1, v1
    add-float/2addr v1, v0
    float-to-int v1, v1
    iput v1, p1, Landroid/graphics/Rect;->top:I
  .line 122
    iget v1, p1, Landroid/graphics/Rect;->bottom:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Landroid/graphics/Rect;->bottom:I
  .line 123
    return-void
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 103
    const/4 v0, 0
    return v0
.end method

.method public isButtonStatic()Z
  .registers 3
  .prologue
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mActiveDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
    if-ne v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 8
  .prologue
    const/4 v0, 1
    const/high16 v5, 0x40000000
    const/high16 v1, 0xbf800000
  .line 73
    invoke-super { p0, p1 }, Landroid/widget/Button;->onDraw(Landroid/graphics/Canvas;)V
  .line 74
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 75
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mActiveDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v3
  .line 76
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getLayoutDirection()I
    move-result v2
    if-ne v2, v0, :L3
    move v2, v0
  :L0
  .line 77
    if-eqz v2, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    div-int/lit8 v4, v3, 2
    add-int/2addr v0, v4
  :L1
  .line 78
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getHeight()I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v4, v5
    int-to-float v3, v3
    div-float/2addr v3, v5
    add-float/2addr v3, v4
    invoke-virtual { p1, v0, v3 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 80
    if-eqz v2, :L5
    move v0, v1
  :L2
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mActiveDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 82
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 83
    return-void
  :L3
  .line 76
    const/4 v0, 0
    move v2, v0
    goto :L0
  :L4
  .line 77
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    div-int/lit8 v4, v3, 2
    sub-int/2addr v0, v4
    goto :L1
  :L5
  .line 80
    const/high16 v0, 0x3f800000
    goto :L2
.end method

.method public performClick()Z
  .registers 2
  .prologue
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->isRunning()Z
    move-result v0
    if-nez v0, :L0
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mActiveDrawable:Landroid/graphics/drawable/Drawable;
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->start()V
  :L0
  .line 91
    invoke-super { p0 }, Landroid/widget/Button;->performClick()Z
    move-result v0
    return v0
.end method

.method public showButton()V
  .registers 2
  .prologue
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mActiveDrawable:Landroid/graphics/drawable/Drawable;
  .line 127
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->invalidate()V
  .line 128
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
  .registers 3
  .prologue
  .line 96
    invoke-super { p0, p1 }, Landroid/widget/Button;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mAnimatedDismissDrawable:Landroid/graphics/drawable/AnimatedVectorDrawable;
    if-eq p1, v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->mStaticDismissDrawable:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
