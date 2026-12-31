.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$3;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease$Sine;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 125
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 8
  .prologue
  .line 127
    const/high16 v0, 0xbf000000
    const-wide v2, 4614256656552045848L
    float-to-double v4, p1
    mul-double/2addr v2, v4
    const-wide v4, 4607182418800017408L
    div-double/2addr v2, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    double-to-float v1, v2
    const/high16 v2, 0x3f800000
    sub-float/2addr v1, v2
    mul-float/2addr v0, v1
    const/4 v1, 0
    add-float/2addr v0, v1
    return v0
.end method
