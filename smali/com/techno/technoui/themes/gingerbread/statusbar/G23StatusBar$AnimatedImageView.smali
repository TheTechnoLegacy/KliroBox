.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;
.super Landroid/widget/ImageView;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "AnimatedImageView"
.end annotation

.field anim:Landroid/graphics/drawable/AnimationDrawable;

.field attached:Z

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 315
    invoke-direct { p0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 316
    return-void
.end method

.method public onAttachedToWindow()V
  .registers 2
  .prologue
  .line 341
    invoke-super { p0 }, Landroid/widget/ImageView;->onAttachedToWindow()V
  .line 342
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->attached:Z
  .line 343
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->updateAnim()V
  .line 344
    return-void
.end method

.method public onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 348
    invoke-super { p0 }, Landroid/widget/ImageView;->onDetachedFromWindow()V
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    if-eqz v0, :L0
  .line 350
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->stop()V
  :L0
  .line 352
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->attached:Z
  .line 353
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 357
    invoke-super { p0, p1, p2 }, Landroid/widget/ImageView;->onVisibilityChanged(Landroid/view/View;I)V
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    if-eqz v0, :L0
  .line 359
    if-nez p2, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->attached:Z
    if-eqz v0, :L1
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  :L0
  .line 365
    return-void
  :L1
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->stop()V
    goto :L0
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .prologue
  .line 335
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 336
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->updateAnim()V
  .line 337
    return-void
.end method

.method updateAnim()V
  .registers 3
  .prologue
  .line 319
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 320
    iget-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->attached:Z
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    if-eqz v1, :L0
  .line 321
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/AnimationDrawable;->stop()V
  :L0
  .line 323
    instance-of v1, v0, Landroid/graphics/drawable/AnimationDrawable;
    if-eqz v1, :L2
  .line 324
    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
  .line 325
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->isShown()Z
    move-result v0
    if-eqz v0, :L1
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  :L1
  .line 331
    return-void
  :L2
  .line 329
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;->anim:Landroid/graphics/drawable/AnimationDrawable;
    goto :L1
.end method
