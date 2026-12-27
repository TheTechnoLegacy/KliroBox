.class public Lcom/techno/technoui/themes/keylimepie/recents/ColorDrawableWithDimensions44;
.super Landroid/graphics/drawable/ColorDrawable;
.source "ColorDrawableWithDimensions44.java"

.field private mHeight:I

.field private mWidth:I

.method public constructor <init>(III)V
  .registers 4
  .prologue
  .line 12
    invoke-direct { p0, p1 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  .line 13
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/ColorDrawableWithDimensions44;->mWidth:I
  .line 14
    iput p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/ColorDrawableWithDimensions44;->mHeight:I
  .line 15
    return-void
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 24
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/ColorDrawableWithDimensions44;->mHeight:I
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .prologue
  .line 19
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/ColorDrawableWithDimensions44;->mWidth:I
    return v0
.end method
