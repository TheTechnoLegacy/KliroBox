.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "FlingAlongVectorAnimatorUpdateListener"
.end annotation

.field private final mAlphaInterpolator:Landroid/animation/TimeInterpolator;

.field private mDragView:Landroid/view/View;

.field private mFriction:F

.field private mFrom:Landroid/graphics/Rect;

.field private mPrevTime:J

.field private mVelocity:Landroid/graphics/PointF;

.method public constructor <init>(Landroid/view/View;Landroid/graphics/PointF;Landroid/graphics/Rect;JF)V
  .registers 9
  .prologue
  .line 2281
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 2278
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 0x3f400000
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mAlphaInterpolator:Landroid/animation/TimeInterpolator;
  .line 2282
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mDragView:Landroid/view/View;
  .line 2283
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mVelocity:Landroid/graphics/PointF;
  .line 2284
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFrom:Landroid/graphics/Rect;
  .line 2285
    iput-wide p4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mPrevTime:J
  .line 2286
    const/high16 v0, 0x3f800000
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mDragView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, p6
    sub-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFriction:F
  .line 2287
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 11
  .prologue
    const/high16 v8, 0x447a0000
  .line 2291
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
  .line 2292
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v2
  .line 2294
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFrom:Landroid/graphics/Rect;
    iget v4, v1, Landroid/graphics/Rect;->left:I
    int-to-float v4, v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mVelocity:Landroid/graphics/PointF;
    iget v5, v5, Landroid/graphics/PointF;->x:F
    iget-wide v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mPrevTime:J
    sub-long v6, v2, v6
    long-to-float v6, v6
    mul-float/2addr v5, v6
    div-float/2addr v5, v8
    add-float/2addr v4, v5
    float-to-int v4, v4
    iput v4, v1, Landroid/graphics/Rect;->left:I
  .line 2295
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFrom:Landroid/graphics/Rect;
    iget v4, v1, Landroid/graphics/Rect;->top:I
    int-to-float v4, v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mVelocity:Landroid/graphics/PointF;
    iget v5, v5, Landroid/graphics/PointF;->y:F
    iget-wide v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mPrevTime:J
    sub-long v6, v2, v6
    long-to-float v6, v6
    mul-float/2addr v5, v6
    div-float/2addr v5, v8
    add-float/2addr v4, v5
    float-to-int v4, v4
    iput v4, v1, Landroid/graphics/Rect;->top:I
  .line 2297
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mDragView:Landroid/view/View;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFrom:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->left:I
    int-to-float v4, v4
    invoke-virtual { v1, v4 }, Landroid/view/View;->setTranslationX(F)V
  .line 2298
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mDragView:Landroid/view/View;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFrom:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->top:I
    int-to-float v4, v4
    invoke-virtual { v1, v4 }, Landroid/view/View;->setTranslationY(F)V
  .line 2299
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mDragView:Landroid/view/View;
    const/high16 v4, 0x3f800000
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mAlphaInterpolator:Landroid/animation/TimeInterpolator;
    invoke-interface { v5, v0 }, Landroid/animation/TimeInterpolator;->getInterpolation(F)F
    move-result v0
    sub-float v0, v4, v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 2301
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mVelocity:Landroid/graphics/PointF;
    iget v1, v0, Landroid/graphics/PointF;->x:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFriction:F
    mul-float/2addr v1, v4
    iput v1, v0, Landroid/graphics/PointF;->x:F
  .line 2302
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mVelocity:Landroid/graphics/PointF;
    iget v1, v0, Landroid/graphics/PointF;->y:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mFriction:F
    mul-float/2addr v1, v4
    iput v1, v0, Landroid/graphics/PointF;->y:F
  .line 2303
    iput-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;->mPrevTime:J
  .line 2304
    return-void
.end method
