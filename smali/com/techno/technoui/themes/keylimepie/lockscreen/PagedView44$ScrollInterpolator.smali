.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$ScrollInterpolator;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ScrollInterpolator"
.end annotation

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 1733
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1734
    return-void
.end method

.method public getInterpolation(F)F
  .registers 5
  .prologue
    const/high16 v2, 0x3f800000
  .line 1737
    sub-float v0, p1, v2
  .line 1738
    mul-float v1, v0, v0
    mul-float/2addr v1, v0
    mul-float/2addr v1, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    return v0
.end method
