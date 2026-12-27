.class public Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;
.super Ljava/lang/Object;
.source "FontSizeUtils.java"

.field public final static LARGE_TEXT_SCALE:F = 1.3F

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static updateFontSize(Landroid/view/View;II)V
  .registers 4
  .prologue
  .line 31
    invoke-virtual { p0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 32
    return-void
.end method

.method public static updateFontSize(Landroid/widget/TextView;I)V
  .registers 4
  .prologue
  .line 35
    if-eqz p0, :L0
  .line 36
    const/4 v0, 0
  .line 37
    invoke-virtual { p0 }, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    int-to-float v1, v1
  .line 36
    invoke-virtual { p0, v0, v1 }, Landroid/widget/TextView;->setTextSize(IF)V
  :L0
  .line 39
    return-void
.end method
