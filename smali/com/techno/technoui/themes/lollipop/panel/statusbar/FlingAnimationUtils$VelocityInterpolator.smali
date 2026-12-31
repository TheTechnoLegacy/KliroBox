.class public final Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "FlingAnimationUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "VelocityInterpolator"
.end annotation

.field private mDiff:F

.field private mDurationSeconds:F

.field private mVelocity:F

.method private constructor <init>(FFF)V
  .registers 4
  .prologue
  .line 287
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 288
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;->mDurationSeconds:F
  .line 289
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;->mVelocity:F
  .line 290
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;->mDiff:F
  .line 291
    return-void
.end method

.method synthetic constructor <init>(FFFLcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$1;)V
  .registers 5
  .prologue
  .line 281
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;-><init>(FFF)V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 4
  .prologue
  .line 295
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;->mDurationSeconds:F
    mul-float/2addr v0, p1
  .line 296
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;->mVelocity:F
    mul-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;->mDiff:F
    div-float/2addr v0, v1
    return v0
.end method
