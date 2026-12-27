.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quart$2;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Ease$Quart;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 80
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 6
  .prologue
    const/high16 v3, 0x3f800000
  .line 82
    const/high16 v0, 0xbf800000
    div-float v1, p1, v3
    sub-float/2addr v1, v3
    mul-float v2, v1, v1
    mul-float/2addr v2, v1
    mul-float/2addr v1, v2
    sub-float/2addr v1, v3
    mul-float/2addr v0, v1
    const/4 v1, 0
    add-float/2addr v0, v1
    return v0
.end method
