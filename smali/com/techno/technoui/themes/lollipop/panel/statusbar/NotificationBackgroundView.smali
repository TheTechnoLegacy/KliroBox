.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
.super Landroid/view/View;
.source "NotificationBackgroundView.java"

.field private mActualHeight:I

.field private mBackground:Landroid/graphics/drawable/Drawable;

.field private mClipTopAmount:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 38
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 39
    return-void
.end method

.method private draw(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;)V
  .registers 7
  .prologue
  .line 47
    if-eqz p2, :L0
  .line 48
    const/4 v0, 0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mClipTopAmount:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->getWidth()I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mActualHeight:I
    invoke-virtual { p2, v0, v1, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 49
    invoke-virtual { p2, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 51
    return-void
.end method

.method private drawableStateChanged(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .prologue
  .line 64
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result v0
    if-eqz v0, :L0
  .line 65
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->getDrawableState()[I
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
  :L0
  .line 67
    return-void
.end method

.method public drawableHotspotChanged(FF)V
  .registers 4
  .prologue
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/drawable/Drawable;->setHotspot(FF)V
  :L0
  .line 74
    return-void
.end method

.method protected drawableStateChanged()V
  .registers 2
  .prologue
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->drawableStateChanged(Landroid/graphics/drawable/Drawable;)V
  .line 61
    return-void
.end method

.method public getActualHeight()I
  .registers 2
  .prologue
  .line 112
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mActualHeight:I
    return v0
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 124
    const/4 v0, 0
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 3
  .prologue
  .line 43
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->draw(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;)V
  .line 44
    return-void
.end method

.method public setActualHeight(I)V
  .registers 2
  .prologue
  .line 107
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mActualHeight:I
  .line 108
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->invalidate()V
  .line 109
    return-void
.end method

.method public setClipTopAmount(I)V
  .registers 2
  .prologue
  .line 116
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mClipTopAmount:I
  .line 117
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->invalidate()V
  .line 118
    return-void
.end method

.method public setCustomBackground(I)V
  .registers 3
  .prologue
  .line 93
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 94
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setCustomBackground(Landroid/graphics/drawable/Drawable;)V
  .line 95
    return-void
.end method

.method public setCustomBackground(Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .prologue
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 85
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
  :L1
  .line 89
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->invalidate()V
  .line 90
    return-void
.end method

.method public setRippleColor(I)V
  .registers 4
  .prologue
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v0, :L0
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/RippleDrawable;
  .line 134
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V
  :L0
  .line 136
    return-void
.end method

.method public setState([I)V
  .registers 3
  .prologue
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
  .line 129
    return-void
.end method

.method public setTint(I)V
  .registers 4
  .prologue
  .line 98
    if-eqz p1, :L1
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, p1, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L0
  .line 103
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->invalidate()V
  .line 104
    return-void
  :L1
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->clearColorFilter()V
    goto :L0
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
  .registers 3
  .prologue
  .line 55
    invoke-super { p0, p1 }, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->mBackground:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
