.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;
.super Landroid/widget/FrameLayout$LayoutParams;
.source "KeyguardSecurityViewFlipper44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation

.field public maxHeight:I
  .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    category = "layout"
  .end annotation
.end field

.field public maxWidth:I
  .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    category = "layout"
  .end annotation
.end field

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 266
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 268
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;
    const/4 v1, 2
    new-array v1, v1, [Ljava/lang/String;
    const-string v2, "layout_maxWidth"
    aput-object v2, v1, v3
    const-string v2, "layout_maxHeight"
    aput-object v2, v1, v4
    invoke-direct { v0, p1, p2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V
  .line 269
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->a:Landroid/content/res/TypedArray;
  .line 270
    iget-object v2, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->ix:[I
    aget v2, v2, v3
    invoke-virtual { v1, v2, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxWidth:I
  .line 271
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->ix:[I
    aget v0, v0, v4
    invoke-virtual { v1, v0, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxHeight:I
  .line 272
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 273
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 2
  .prologue
  .line 255
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
  .line 256
    return-void
.end method

.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;)V
  .registers 3
  .prologue
  .line 259
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V
  .line 261
    iget v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxWidth:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxWidth:I
  .line 262
    iget v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxHeight:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44$LayoutParams;->maxHeight:I
  .line 263
    return-void
.end method
