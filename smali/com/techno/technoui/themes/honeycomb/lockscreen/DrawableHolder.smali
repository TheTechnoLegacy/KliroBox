.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
.super Ljava/lang/Object;
.implements Landroid/animation/Animator$AnimatorListener;
.source "DrawableHolder.java"

.field private final static DBG:Z = false

.field public final static EASE_OUT_INTERPOLATOR:Landroid/view/animation/DecelerateInterpolator;

.field private final static TAG:Ljava/lang/String; = "DrawableHolder"

.field private mAlpha:F

.field private mAnimators:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/animation/ObjectAnimator;",
      ">;"
    }
  .end annotation
.end field

.field private mDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field private mNeedToStart:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/animation/ObjectAnimator;",
      ">;"
    }
  .end annotation
.end field

.field private mScaleX:F

.field private mScaleY:F

.field private mX:F

.field private mY:F

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 35
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->EASE_OUT_INTERPOLATOR:Landroid/view/animation/DecelerateInterpolator;
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/BitmapDrawable;)V
  .registers 3
  .prologue
    const/4 v0, 0
  .line 48
    invoke-direct { p0, p1, v0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;-><init>(Landroid/graphics/drawable/BitmapDrawable;FF)V
  .line 49
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/BitmapDrawable;FF)V
  .registers 8
  .prologue
    const/4 v3, 0
    const/4 v1, 0
    const/high16 v0, 0x3f800000
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mX:F
  .line 39
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mY:F
  .line 40
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleX:F
  .line 41
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleY:F
  .line 43
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAlpha:F
  .line 44
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAnimators:Ljava/util/ArrayList;
  .line 45
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mNeedToStart:Ljava/util/ArrayList;
  .line 52
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
  .line 53
    iput p2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mX:F
  .line 54
    iput p3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mY:F
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v2 }, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicHeight()I
    move-result v2
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V
  .line 57
    return-void
.end method

.method private addAnimation(Landroid/animation/ObjectAnimator;Z)Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .registers 4
  .prologue
  .line 116
    if-eqz p1, :L0
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAnimators:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mNeedToStart:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 119
    return-object p0
.end method

.method public addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .registers 11
  .prologue
  .line 73
    if-eqz p7, :L0
    invoke-virtual { p0, p5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  :L0
  .line 75
    const/4 v0, 1
    new-array v0, v0, [F
    const/4 v1, 0
    aput p6, v0, v1
    invoke-static { p0, p5, v0 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 76
    invoke-virtual { v0, p1, p2 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 77
    invoke-virtual { v0, p3, p4 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  .line 78
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->EASE_OUT_INTERPOLATOR:Landroid/view/animation/DecelerateInterpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 79
    invoke-direct { p0, v0, p7 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimation(Landroid/animation/ObjectAnimator;Z)Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 81
    return-object v0
.end method

.method public clearAnimations()V
  .registers 3
  .prologue
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAnimators:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/ObjectAnimator;
  .line 103
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
    goto :L0
  :L1
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAnimators:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 106
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 5
  .prologue
    const/high16 v2, 0xbf000000
  .line 129
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAlpha:F
    const/high16 v1, 0x3b800000
    cmpg-float v0, v0, v1
    if-gtz v0, :L1
  :L0
  .line 138
    return-void
  :L1
  .line 131
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->save(I)I
  .line 132
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mX:F
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mY:F
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 133
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleX:F
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleY:F
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getWidth()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getHeight()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, v2
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAlpha:F
    const/high16 v2, 0x437f0000
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 137
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    goto :L0
.end method

.method public getAlpha()F
  .registers 2
  .prologue
  .line 195
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAlpha:F
    return v0
.end method

.method public getDrawable()Landroid/graphics/drawable/BitmapDrawable;
  .registers 2
  .prologue
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    return-object v0
.end method

.method public getHeight()I
  .registers 2
  .prologue
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicHeight()I
    move-result v0
    return v0
.end method

.method public getScaleX()F
  .registers 2
  .prologue
  .line 187
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleX:F
    return v0
.end method

.method public getScaleY()F
  .registers 2
  .prologue
  .line 191
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleY:F
    return v0
.end method

.method public getWidth()I
  .registers 2
  .prologue
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mDrawable:Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicWidth()I
    move-result v0
    return v0
.end method

.method public getX()F
  .registers 2
  .prologue
  .line 179
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mX:F
    return v0
.end method

.method public getY()F
  .registers 2
  .prologue
  .line 183
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mY:F
    return v0
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 212
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAnimators:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 216
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 220
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 224
    return-void
.end method

.method public removeAnimationFor(Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAnimators:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/ArrayList;
  .line 91
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/ObjectAnimator;
  .line 92
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getPropertyName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  .line 93
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
    goto :L0
  :L1
  .line 96
    return-void
.end method

.method public setAlpha(F)V
  .registers 2
  .prologue
  .line 175
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mAlpha:F
  .line 176
    return-void
.end method

.method public setScaleX(F)V
  .registers 2
  .prologue
  .line 167
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleX:F
  .line 168
    return-void
.end method

.method public setScaleY(F)V
  .registers 2
  .prologue
  .line 171
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mScaleY:F
  .line 172
    return-void
.end method

.method public setX(F)V
  .registers 2
  .prologue
  .line 159
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mX:F
  .line 160
    return-void
.end method

.method public setY(F)V
  .registers 2
  .prologue
  .line 163
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mY:F
  .line 164
    return-void
.end method

.method public startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .registers 4
  .prologue
  .line 148
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mNeedToStart:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mNeedToStart:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/ObjectAnimator;
  .line 150
    invoke-virtual { v0, p1 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 151
    invoke-virtual { v0, p0 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 152
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 148
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->mNeedToStart:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 155
    return-void
.end method
