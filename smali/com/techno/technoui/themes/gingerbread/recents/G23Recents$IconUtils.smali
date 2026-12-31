.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;
.super Ljava/lang/Object;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "IconUtils"
.end annotation

.field final blur:Landroid/graphics/Paint;

.field final canvas:Landroid/graphics/Canvas;

.field final dm:Landroid/util/DisplayMetrics;

.field final focusedP:Landroid/graphics/Paint;

.field final old:Landroid/graphics/Rect;

.field final paint:Landroid/graphics/Paint;

.field final pressedP:Landroid/graphics/Paint;

.field final tex:I

.field final w:I

.method constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 9
  .prologue
    const/4 v6, 2
  .line 559
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 554
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->paint:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->blur:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->pressedP:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->focusedP:Landroid/graphics/Paint;
  .line 555
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->old:Landroid/graphics/Rect;
  .line 556
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0 }, Landroid/graphics/Canvas;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->canvas:Landroid/graphics/Canvas;
  .line 560
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->dm:Landroid/util/DisplayMetrics;
  .line 561
    const/high16 v0, 0x40a00000
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->dm:Landroid/util/DisplayMetrics;
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
  .line 562
    const/high16 v1, 0x42400000
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->dm:Landroid/util/DisplayMetrics;
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->w:I
  .line 563
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->w:I
    const/high16 v2, 0x40000000
    mul-float/2addr v2, v0
    float-to-int v2, v2
    add-int/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
  .line 564
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->blur:Landroid/graphics/Paint;
    new-instance v2, Landroid/graphics/BlurMaskFilter;
    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;
    invoke-direct { v2, v0, v3 }, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->pressedP:Landroid/graphics/Paint;
    const/16 v1, -15616
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 566
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->focusedP:Landroid/graphics/Paint;
    const/16 v1, -29184
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
  .line 568
    const-string v0, "android.graphics.TableMaskFilter"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
  .line 569
    const-string v1, "CreateClipTable"
    const/4 v2, 2
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v2, v3
    const/4 v3, 1
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v2, v3
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 570
    const/4 v0, 0
    const/4 v2, 2
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0
    const/4 v4, 0
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    const/4 v3, 1
    const/16 v4, 30
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/MaskFilter;
  .line 571
    const/4 v2, 0
    const/4 v3, 2
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    const/4 v5, 0
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v4
    const/4 v4, 1
    const/16 v5, 30
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v1, v2, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/MaskFilter;
  .line 572
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->pressedP:Landroid/graphics/Paint;
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;
  .line 573
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->focusedP:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;
  :L1
  .line 577
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->canvas:Landroid/graphics/Canvas;
    new-instance v1, Landroid/graphics/PaintFlagsDrawFilter;
    const/4 v2, 4
    invoke-direct { v1, v2, v6 }, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V
  .line 578
    return-void
  :L2
  .line 574
    move-exception v0
    goto :L1
.end method

.method createIconBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
  .registers 9
  .prologue
  .line 591
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->w:I
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->w:I
  .line 592
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 593
    if-lez v3, :L1
    if-lez v2, :L1
  .line 594
    if-lt v1, v3, :L0
    if-ge v0, v2, :L3
  :L0
  .line 595
    int-to-float v4, v3
    int-to-float v5, v2
    div-float/2addr v4, v5
  .line 596
    if-le v3, v2, :L2
  .line 597
    int-to-float v0, v1
    div-float/2addr v0, v4
    float-to-int v0, v0
  :L1
  .line 606
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v2, v3, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v2
  .line 607
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->canvas:Landroid/graphics/Canvas;
    invoke-virtual { v3, v2 }, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V
  .line 608
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    sub-int/2addr v3, v1
    div-int/lit8 v3, v3, 2
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    sub-int/2addr v4, v0
    div-int/lit8 v4, v4, 2
  .line 609
    iget-object v5, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->old:Landroid/graphics/Rect;
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v6
    invoke-virtual { v5, v6 }, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
  .line 610
    add-int/2addr v1, v3
    add-int/2addr v0, v4
    invoke-virtual { p1, v3, v4, v1, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 611
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->canvas:Landroid/graphics/Canvas;
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 612
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->old:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 613
    return-object v2
  :L2
  .line 598
    if-le v2, v3, :L1
  .line 599
    int-to-float v1, v0
    mul-float/2addr v1, v4
    float-to-int v1, v1
    goto :L1
  :L3
  .line 601
    if-ge v3, v1, :L1
    if-ge v2, v0, :L1
    move v0, v2
    move v1, v3
  .line 603
    goto :L1
.end method

.method createIconDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
  .registers 9
  .prologue
    const/4 v6, 1
    const/4 v5, 0
  .line 581
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->createIconBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 582
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v1 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 583
    new-array v2, v6, [I
    const v3, 16842908
    aput v3, v2, v5
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0, v0, v5 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->selected(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-direct { v3, v4 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 584
    new-array v2, v6, [I
    const v3, 16842919
    aput v3, v2, v5
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0, v0, v6 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->selected(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-direct { v3, v4 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 585
    new-array v2, v5, [I
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;
    invoke-direct { v3, v0 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 586
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    invoke-virtual { v1, v5, v5, v0, v2 }, Landroid/graphics/drawable/StateListDrawable;->setBounds(IIII)V
  .line 587
    return-object v1
.end method

.method selected(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
  .registers 10
  .prologue
    const/4 v4, 0
    const/4 v6, 0
  .line 617
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->tex:I
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 618
    new-instance v2, Landroid/graphics/Canvas;
    invoke-direct { v2, v1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 619
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v2, v4, v0 }, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V
  .line 620
    const/4 v0, 2
    new-array v0, v0, [I
  .line 621
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->blur:Landroid/graphics/Paint;
    invoke-virtual { p1, v3, v0 }, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;
    move-result-object v3
  .line 622
    aget v4, v0, v4
    int-to-float v4, v4
    const/4 v5, 1
    aget v0, v0, v5
    int-to-float v5, v0
    if-eqz p2, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->pressedP:Landroid/graphics/Paint;
  :L0
    invoke-virtual { v2, v3, v4, v5, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 623
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->recycle()V
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->paint:Landroid/graphics/Paint;
    invoke-virtual { v2, p1, v6, v6, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 625
    return-object v1
  :L1
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$IconUtils;->focusedP:Landroid/graphics/Paint;
    goto :L0
.end method
