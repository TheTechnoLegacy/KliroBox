.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
.source "EmptyShadeView.java"

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 32
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 33
    return-void
.end method

.method protected findContentView()Landroid/view/View;
  .registers 2
  .prologue
  .line 43
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->no_notifications:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 37
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 38
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->no_notifications:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->empty_shade_text:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(I)V
  .line 39
    return-void
.end method
