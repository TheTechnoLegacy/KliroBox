.class public final Lcom/techno/technoui/themes/lollipop/panel/BitmapHelper;
.super Ljava/lang/Object;
.source "BitmapHelper.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createCircularClip(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 12
  .prologue
    const/4 v0, 0
    const/4 v8, 0
    const/high16 v7, 0x40000000
  .line 12
    if-nez p0, :L1
  :L0
  .line 18
    return-object v0
  :L1
  .line 13
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { p1, p2, v1 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 14
    new-instance v2, Landroid/graphics/Canvas;
    invoke-direct { v2, v1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    new-instance v3, Landroid/graphics/Paint;
    const/4 v4, 3
    invoke-direct { v3, v4 }, Landroid/graphics/Paint;-><init>(I)V
  .line 15
    int-to-float v4, p1
    div-float/2addr v4, v7
    int-to-float v5, p2
    div-float/2addr v5, v7
    int-to-float v6, p1
    div-float/2addr v6, v7
    invoke-virtual { v2, v4, v5, v6, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 16
    new-instance v4, Landroid/graphics/PorterDuffXfermode;
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v4, v5 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v3, v4 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
  .line 17
    new-instance v4, Landroid/graphics/RectF;
    int-to-float v5, p1
    int-to-float v6, p2
    invoke-direct { v4, v8, v8, v5, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual { v2, p0, v0, v4, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    move-object v0, v1
  .line 18
    goto :L0
.end method
