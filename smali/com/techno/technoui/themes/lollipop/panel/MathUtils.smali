.class public final Lcom/techno/technoui/themes/lollipop/panel/MathUtils;
.super Ljava/lang/Object;
.source "MathUtils.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static constrain(FFF)F
  .registers 4
  .prologue
  .line 11
    cmpg-float v0, p0, p1
    if-gez v0, :L1
  :L0
    return p1
  :L1
    cmpl-float v0, p0, p2
    if-lez v0, :L2
    move p1, p2
    goto :L0
  :L2
    move p1, p0
    goto :L0
.end method

.method public static constrain(III)I
  .registers 3
  .prologue
  .line 12
    if-ge p0, p1, :L1
  :L0
    return p1
  :L1
    if-le p0, p2, :L2
    move p1, p2
    goto :L0
  :L2
    move p1, p0
    goto :L0
.end method

.method public static lerp(FFF)F
  .registers 4
  .prologue
  .line 13
    sub-float v0, p1, p0
    mul-float/2addr v0, p2
    add-float/2addr v0, p0
    return v0
.end method
