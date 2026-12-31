.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quint$2;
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
  .line 100
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 5
  .prologue
    const/high16 v2, 0x3f800000
  .line 102
    div-float v0, p1, v2
    sub-float/2addr v0, v2
    mul-float v1, v0, v0
    mul-float/2addr v1, v0
    mul-float/2addr v1, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    mul-float/2addr v0, v2
    const/4 v1, 0
    add-float/2addr v0, v1
    return v0
.end method
