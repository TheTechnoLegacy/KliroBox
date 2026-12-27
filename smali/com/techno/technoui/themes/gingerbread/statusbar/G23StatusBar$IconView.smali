.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
.super Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "IconView"
.end annotation

.field numBg:Landroid/graphics/drawable/Drawable;

.field numPaint:Landroid/graphics/Paint;

.field numText:Ljava/lang/String;

.field numX:I

.field numY:I

.field number:I

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 223
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
  .line 224
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;-><init>(Landroid/content/Context;)V
  .line 219
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numPaint:Landroid/graphics/Paint;
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numPaint:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 228
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 6
  .prologue
  .line 254
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->onDraw(Landroid/graphics/Canvas;)V
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numText:Ljava/lang/String;
    if-eqz v0, :L0
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numText:Ljava/lang/String;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numX:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numY:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  :L0
  .line 259
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 6
  .prologue
  .line 246
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->onSizeChanged(IIII)V
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 248
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->placeNumber()V
  :L0
  .line 250
    return-void
.end method

.method placeNumber()V
  .registers 9
  .prologue
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L1
  :L0
  .line 282
    return-void
  :L1
  .line 265
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->number:I
    invoke-static { v0 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numText:Ljava/lang/String;
  .line 266
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getHeight()I
    move-result v3
  .line 267
    new-instance v4, Landroid/graphics/Rect;
    invoke-direct { v4 }, Landroid/graphics/Rect;-><init>()V
  .line 268
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numPaint:Landroid/graphics/Paint;
    const/4 v5, 0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v6
    invoke-virtual { v1, v0, v5, v6, v4 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 269
    iget v0, v4, Landroid/graphics/Rect;->right:I
    iget v1, v4, Landroid/graphics/Rect;->left:I
    sub-int/2addr v0, v1
    iget v1, v4, Landroid/graphics/Rect;->bottom:I
    iget v5, v4, Landroid/graphics/Rect;->top:I
    sub-int v5, v1, v5
  .line 270
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v4 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  .line 271
    iget v1, v4, Landroid/graphics/Rect;->left:I
    add-int/2addr v0, v1
    iget v1, v4, Landroid/graphics/Rect;->right:I
    add-int/2addr v0, v1
  .line 272
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I
    move-result v1
    if-ge v0, v1, :L2
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I
    move-result v0
  :L2
  .line 275
    iget v1, v4, Landroid/graphics/Rect;->right:I
    sub-int v1, v2, v1
    iget v6, v4, Landroid/graphics/Rect;->right:I
    sub-int v6, v0, v6
    iget v7, v4, Landroid/graphics/Rect;->left:I
    sub-int/2addr v6, v7
    div-int/lit8 v6, v6, 2
    sub-int/2addr v1, v6
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numX:I
  .line 276
    iget v1, v4, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v5
    iget v6, v4, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v1, v6
  .line 277
    iget-object v6, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v6 }, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I
    move-result v6
    if-ge v1, v6, :L3
  .line 278
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I
    move-result v1
  :L3
  .line 280
    iget v6, v4, Landroid/graphics/Rect;->bottom:I
    sub-int v6, v3, v6
    iget v7, v4, Landroid/graphics/Rect;->top:I
    sub-int v7, v1, v7
    sub-int v5, v7, v5
    iget v4, v4, Landroid/graphics/Rect;->bottom:I
    sub-int v4, v5, v4
    div-int/lit8 v4, v4, 2
    sub-int v4, v6, v4
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numY:I
  .line 281
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    sub-int v0, v2, v0
    sub-int v1, v3, v1
    invoke-virtual { v4, v0, v1, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto/16 :L0
.end method

.method setNumber(I)V
  .registers 4
  .prologue
    const/4 v0, 0
  .line 231
    iput p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->number:I
  .line 232
    if-lez p1, :L2
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    const-string v1, "ic_notification_overlay"
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
  :L0
  .line 236
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->placeNumber()V
  :L1
  .line 241
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->invalidate()V
  .line 242
    return-void
  :L2
  .line 238
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numBg:Landroid/graphics/drawable/Drawable;
  .line 239
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->numText:Ljava/lang/String;
    goto :L1
.end method
