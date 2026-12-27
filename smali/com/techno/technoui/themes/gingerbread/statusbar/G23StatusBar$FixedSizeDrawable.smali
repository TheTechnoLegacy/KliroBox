.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "FixedSizeDrawable"
.end annotation

.field b:I

.field final d:Landroid/graphics/drawable/Drawable;

.field l:I

.field r:I

.field t:I

.method constructor <init>(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .prologue
  .line 372
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 373
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
  .line 374
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 3
  .prologue
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 402
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getOpacity()I
    move-result v0
  :L0
    return v0
  :L1
    const/4 v0, -3
    goto :L0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L0
  .line 414
    return-void
.end method

.method public setBounds(IIII)V
  .registers 10
  .prologue
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->l:I
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->t:I
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->r:I
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->b:I
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 395
    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
  .registers 7
  .prologue
  .line 385
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 386
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->l:I
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->t:I
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->r:I
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->b:I
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 388
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .prologue
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->d:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
  :L0
  .line 421
    return-void
.end method

.method setFixedBounds(IIII)V
  .registers 5
  .prologue
  .line 377
    iput p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->l:I
  .line 378
    iput p2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->t:I
  .line 379
    iput p3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->r:I
  .line 380
    iput p4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->b:I
  .line 381
    return-void
.end method
