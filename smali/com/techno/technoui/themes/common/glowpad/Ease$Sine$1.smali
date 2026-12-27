.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Sine$1;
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
  .line 115
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 9
  .prologue
    const/high16 v6, 0x3f800000
  .line 117
    const/high16 v0, 0xbf800000
    div-float v1, p1, v6
    float-to-double v2, v1
    const-wide v4, 4609753056924675352L
    mul-double/2addr v2, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    double-to-float v1, v2
    mul-float/2addr v0, v1
    add-float/2addr v0, v6
    const/4 v1, 0
    add-float/2addr v0, v1
    return v0
.end method
