.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$2;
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
  .line 120
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 7
  .prologue
    const/high16 v4, 0x3f800000
  .line 122
    div-float v0, p1, v4
    float-to-double v0, v0
    const-wide v2, 4609753056924675352L
    mul-double/2addr v0, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    double-to-float v0, v0
    mul-float/2addr v0, v4
    const/4 v1, 0
    add-float/2addr v0, v1
    return v0
.end method
