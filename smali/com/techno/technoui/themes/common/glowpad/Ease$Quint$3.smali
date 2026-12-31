.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$3;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease$Quint;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 105
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 7
  .prologue
    const/high16 v4, 0x40000000
    const/4 v3, 0
    const/high16 v2, 0x3f000000
  .line 107
    div-float v0, p1, v2
    const/high16 v1, 0x3f800000
    cmpg-float v1, v0, v1
    if-gez v1, :L1
  .line 108
    mul-float v1, v2, v0
    mul-float/2addr v1, v0
    mul-float/2addr v1, v0
    mul-float/2addr v1, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v3
  :L0
  .line 107
    return v0
  :L1
  .line 109
    sub-float/2addr v0, v4
    mul-float v1, v0, v0
    mul-float/2addr v1, v0
    mul-float/2addr v1, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v4
    mul-float/2addr v0, v2
    add-float/2addr v0, v3
    goto :L0
.end method
