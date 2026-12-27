.class public final Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "FlingAnimationUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "InterpolatorInterpolator"
.end annotation

.field private mCrossfader:Landroid/view/animation/Interpolator;

.field private mInterpolator1:Landroid/view/animation/Interpolator;

.field private mInterpolator2:Landroid/view/animation/Interpolator;

.method constructor <init>(Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;)V
  .registers 4
  .prologue
  .line 264
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 265
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;->mInterpolator1:Landroid/view/animation/Interpolator;
  .line 266
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;->mInterpolator2:Landroid/view/animation/Interpolator;
  .line 267
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;->mCrossfader:Landroid/view/animation/Interpolator;
  .line 268
    return-void
.end method

.method public getInterpolation(F)F
  .registers 5
  .prologue
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;->mCrossfader:Landroid/view/animation/Interpolator;
    invoke-interface { v0, p1 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v0
  .line 273
    const/high16 v1, 0x3f800000
    sub-float/2addr v1, v0
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;->mInterpolator1:Landroid/view/animation/Interpolator;
    invoke-interface { v2, p1 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v2
    mul-float/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;->mInterpolator2:Landroid/view/animation/Interpolator;
  .line 274
    invoke-interface { v2, p1 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v2
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
  .line 273
    return v0
.end method
