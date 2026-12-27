.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/IconMerger;
.super Landroid/widget/LinearLayout;
.source "IconMerger.java"

.field private more:Landroid/view/View;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 12
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public setOverflowIndicator(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 13
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/IconMerger;->more:Landroid/view/View;
    return-void
.end method
