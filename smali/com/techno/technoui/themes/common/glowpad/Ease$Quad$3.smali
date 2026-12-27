.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$3;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 65
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 7
  .prologue
    const/high16 v2, 0x3f000000
    const/4 v4, 0
    const/high16 v3, 0x3f800000
  .line 67
    div-float v0, p1, v2
    cmpg-float v1, v0, v3
    if-gez v1, :L1
  .line 68
    mul-float v1, v2, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v4
  :L0
  .line 67
    return v0
  :L1
  .line 69
    const/high16 v1, 0xbf000000
    sub-float/2addr v0, v3
    const/high16 v2, 0x40000000
    sub-float v2, v0, v2
    mul-float/2addr v0, v2
    sub-float/2addr v0, v3
    mul-float/2addr v0, v1
    add-float/2addr v0, v4
    goto :L0
.end method
