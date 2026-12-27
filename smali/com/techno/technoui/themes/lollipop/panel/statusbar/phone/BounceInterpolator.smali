.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/BounceInterpolator;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "BounceInterpolator.java"

.field private final static SCALE_FACTOR:F = 7.5625F

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 5
  .prologue
    const/high16 v2, 0x40f20000
  .line 30
    const v0, 1066192077
    mul-float/2addr v0, p1
  .line 31
    const v1, 1052389004
    cmpg-float v1, v0, v1
    if-gez v1, :L1
  .line 32
    mul-float v1, v2, v0
    mul-float/2addr v0, v1
  :L0
  .line 40
    return v0
  :L1
  .line 33
    const v1, 1060777612
    cmpg-float v1, v0, v1
    if-gez v1, :L2
  .line 34
    const v1, 1057727209
    sub-float/2addr v0, v1
  .line 35
    mul-float v1, v2, v0
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f400000
    add-float/2addr v0, v1
    goto :L0
  :L2
  .line 36
    const v1, 1063828015
    cmpg-float v1, v0, v1
    if-gez v1, :L3
  .line 37
    const v1, 1062302813
    sub-float/2addr v0, v1
  .line 38
    mul-float v1, v2, v0
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f700000
    add-float/2addr v0, v1
    goto :L0
  :L3
  .line 40
    const/high16 v0, 0x3f800000
    goto :L0
.end method
