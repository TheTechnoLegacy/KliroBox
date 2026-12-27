.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44$1;
.super Landroid/graphics/drawable/Drawable;
.source "KeyguardViewBase44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 22
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 4
  .prologue
  .line 25
    const/high16 v0, 0x70000000
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V
  .line 26
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 38
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 2
  .prologue
  .line 30
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 34
    return-void
.end method
