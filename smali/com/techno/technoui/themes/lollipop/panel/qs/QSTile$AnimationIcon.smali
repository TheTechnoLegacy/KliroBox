.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$AnimationIcon;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4
  name = "AnimationIcon"
.end annotation

.field private mAllowAnimation:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;I)V
  .registers 4
  .prologue
  .line 343
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$AnimationIcon;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
  .line 344
    const/4 v0, 0
    invoke-direct { p0, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;-><init>(ILcom/techno/technoui/themes/lollipop/panel/qs/QSTile$1;)V
  .line 345
    return-void
.end method

.method public getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  .registers 4
  .prologue
  .line 354
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$ResourceIcon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 355
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/AnimatedVectorDrawable;
  .line 356
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->start()V
  .line 357
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$AnimationIcon;->mAllowAnimation:Z
    if-eqz v1, :L1
  .line 358
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$AnimationIcon;->mAllowAnimation:Z
  :L0
  .line 362
    return-object v0
  :L1
  .line 360
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->stop()V
    goto :L0
.end method

.method public setAllowAnimation(Z)V
  .registers 2
  .prologue
  .line 348
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$AnimationIcon;->mAllowAnimation:Z
  .line 349
    return-void
.end method
