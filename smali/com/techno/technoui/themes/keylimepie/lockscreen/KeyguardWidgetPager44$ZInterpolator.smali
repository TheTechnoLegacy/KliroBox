.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "KeyguardWidgetPager44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "ZInterpolator"
.end annotation

.field private focalLength:F

.method public constructor <init>(F)V
  .registers 2
  .prologue
  .line 448
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 449
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;->focalLength:F
  .line 450
    return-void
.end method

.method public getInterpolation(F)F
  .registers 6
  .prologue
    const/high16 v3, 0x3f800000
  .line 453
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;->focalLength:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;->focalLength:F
    add-float/2addr v1, p1
    div-float/2addr v0, v1
    sub-float v0, v3, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;->focalLength:F
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$ZInterpolator;->focalLength:F
    add-float/2addr v2, v3
    div-float/2addr v1, v2
    sub-float v1, v3, v1
    div-float/2addr v0, v1
    return v0
.end method
