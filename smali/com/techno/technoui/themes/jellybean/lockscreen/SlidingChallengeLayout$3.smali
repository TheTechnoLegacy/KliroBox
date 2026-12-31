.class public Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$3;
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
  .line 158
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 3
  .prologue
  .line 160
    mul-float v0, p1, p1
    return v0
.end method
