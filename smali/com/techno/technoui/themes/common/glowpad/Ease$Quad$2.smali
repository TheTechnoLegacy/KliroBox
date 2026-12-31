.class public Lcom/techno/technoui/themes/common/glowpad/Ease$Quad$2;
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
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 5
  .prologue
  .line 62
    const/high16 v0, 0xbf800000
    const/high16 v1, 0x3f800000
    div-float v1, p1, v1
    mul-float/2addr v0, v1
    const/high16 v2, 0x40000000
    sub-float/2addr v1, v2
    mul-float/2addr v0, v1
    const/4 v1, 0
    add-float/2addr v0, v1
    return v0
.end method
