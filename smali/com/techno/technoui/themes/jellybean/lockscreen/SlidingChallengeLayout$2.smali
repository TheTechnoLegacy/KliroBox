.class public Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$2;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "SlidingChallengeLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 151
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 5
  .prologue
    const/high16 v2, 0x3f800000
  .line 153
    sub-float v0, p1, v2
  .line 154
    mul-float v1, v0, v0
    mul-float/2addr v1, v0
    mul-float/2addr v1, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    return v0
.end method
