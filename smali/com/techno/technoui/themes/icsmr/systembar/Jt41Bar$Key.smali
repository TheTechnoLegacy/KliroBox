.class final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
.super Landroid/widget/ImageView;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Key"
.end annotation

.field private final static GLOW_MAX_SCALE:F = 1.8F

.field private final static QUIESCENT:F = 0.7F

.field private anim:Landroid/animation/AnimatorSet;

.field private drawingAlpha:F

.field private final glow:Landroid/graphics/drawable/Drawable;

.field private glowAlpha:F

.field private glowScale:F

.field private final slop:I

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
  .registers 5
  .prologue
    const v1, 1060320051
  .line 58
    invoke-direct { p0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 53
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
    iput v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->drawingAlpha:F
  .line 59
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 60
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 61
    const-string v0, "ic_sysbar_highlight"
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
  .line 62
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setDrawingAlpha(F)V
  .line 63
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setClickable(Z)V
  .line 64
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->slop:I
  .line 65
    return-void
.end method

.method public getDrawingAlpha()F
  .registers 2
  .prologue
  .line 73
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->drawingAlpha:F
    return v0
.end method

.method public getGlowAlpha()F
  .registers 2
  .prologue
  .line 82
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowAlpha:F
    return v0
.end method

.method public getGlowScale()F
  .registers 2
  .prologue
  .line 94
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 10
  .prologue
    const/high16 v7, 0x3f000000
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowAlpha:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 100
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->getHeight()I
    move-result v1
  .line 102
    int-to-float v2, v1
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v2, v3
    float-to-int v2, v2
  .line 103
    sub-int v3, v2, v0
    div-int/lit8 v3, v3, 2
  .line 104
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
    iget v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
    int-to-float v0, v0
    mul-float/2addr v0, v7
    int-to-float v6, v1
    mul-float/2addr v6, v7
    invoke-virtual { p1, v4, v5, v0, v6 }, Landroid/graphics/Canvas;->scale(FFFF)V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
    neg-int v4, v3
    const/4 v5, 0
    sub-int/2addr v2, v3
    invoke-virtual { v0, v4, v5, v2, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->drawingAlpha:F
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowAlpha:F
    mul-float/2addr v1, v2
    const/high16 v2, 0x437f0000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 108
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L0
  .line 110
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V
  .line 111
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v0, 0
    const/4 v1, 1
  .line 140
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L6
  :L0
  .line 161
    return v1
  :L1
  .line 142
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setPressed(Z)V
  .line 143
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->performHapticFeedback(I)Z
    goto :L0
  :L2
  .line 146
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->slop:I
    neg-int v3, v3
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-ltz v2, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->getWidth()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->slop:I
    add-int/2addr v3, v4
    int-to-float v3, v3
    cmpg-float v2, v2, v3
    if-gez v2, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->slop:I
    neg-int v3, v3
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-ltz v2, :L3
  .line 147
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->getHeight()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->slop:I
    add-int/2addr v3, v4
    int-to-float v3, v3
    cmpg-float v2, v2, v3
    if-gez v2, :L3
    move v0, v1
  :L3
  .line 146
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setPressed(Z)V
    goto :L0
  :L4
  .line 150
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->isPressed()Z
    move-result v2
  .line 151
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setPressed(Z)V
  .line 152
    if-eqz v2, :L0
  .line 153
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->playSoundEffect(I)V
  .line 154
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->performClick()Z
    goto :L0
  :L5
  .line 158
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setPressed(Z)V
    goto :L0
  .line 140
  :L6
  .packed-switch 0
    :L1
    :L4
    :L2
    :L5
  .end packed-switch
.end method

.method public setDrawingAlpha(F)V
  .registers 3
  .prologue
  .line 68
    const/high16 v0, 0x437f0000
    mul-float/2addr v0, p1
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setImageAlpha(I)V
  .line 69
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->drawingAlpha:F
  .line 70
    return-void
.end method

.method public setGlowAlpha(F)V
  .registers 2
  .prologue
  .line 77
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowAlpha:F
  .line 78
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->invalidate()V
  .line 79
    return-void
.end method

.method public setGlowScale(F)V
  .registers 3
  .prologue
  .line 86
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->invalidate()V
  .line 88
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/view/View;
    if-eqz v0, :L0
  .line 89
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->invalidate()V
  :L0
  .line 91
    return-void
.end method

.method public setPressed(Z)V
  .registers 11
  .prologue
    const v4, 1072064102
    const v8, 1060320051
    const/high16 v7, 0x3f800000
    const/4 v6, 1
    const/4 v5, 0
  .line 115
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->isPressed()Z
    move-result v0
    if-eq p1, v0, :L2
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  :L0
  .line 119
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
  .line 120
    if-eqz p1, :L3
  .line 121
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
    invoke-static { v0, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowScale:F
  .line 122
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowAlpha:F
    invoke-static { v0, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->glowAlpha:F
  .line 123
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->setDrawingAlpha(F)V
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    const/4 v1, 2
    new-array v1, v1, [Landroid/animation/Animator;
    const-string v2, "glowAlpha"
    new-array v3, v6, [F
    aput v7, v3, v5
    invoke-static { p0, v2, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v5
    const-string v2, "glowScale"
    new-array v3, v6, [F
    aput v4, v3, v5
  .line 125
    invoke-static { p0, v2, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v6
  .line 124
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    const-wide/16 v2, 50
    invoke-virtual { v0, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  :L1
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
  :L2
  .line 135
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->setPressed(Z)V
  .line 136
    return-void
  :L3
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    const/4 v1, 3
    new-array v1, v1, [Landroid/animation/Animator;
    const-string v2, "glowAlpha"
    new-array v3, v6, [F
    const/4 v4, 0
    aput v4, v3, v5
    invoke-static { p0, v2, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v5
    const-string v2, "glowScale"
    new-array v3, v6, [F
    aput v7, v3, v5
  .line 129
    invoke-static { p0, v2, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v6
    const/4 v2, 2
    const-string v3, "drawingAlpha"
    new-array v4, v6, [F
    aput v8, v4, v5
  .line 130
    invoke-static { p0, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
    aput-object v3, v1, v2
  .line 128
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;->anim:Landroid/animation/AnimatorSet;
    const-wide/16 v2, 500
    invoke-virtual { v0, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
    goto :L1
.end method
