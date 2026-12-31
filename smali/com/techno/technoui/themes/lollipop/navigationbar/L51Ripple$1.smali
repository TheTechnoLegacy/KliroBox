.class public Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$1;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "L51Ripple.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)V
  .registers 2
  .prologue
  .line 29
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$1;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 10
  .prologue
  .line 32
    const/high16 v0, 0x3f800000
    const-wide v2, 4645744490609377280L
    neg-float v1, p1
    float-to-double v4, v1
    const-wide v6, 4608983858650965606L
    mul-double/2addr v4, v6
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    double-to-float v1, v2
    sub-float/2addr v0, v1
    return v0
.end method
