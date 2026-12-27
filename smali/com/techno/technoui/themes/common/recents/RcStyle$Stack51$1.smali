.class public Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$1;
.super Landroid/view/ViewOutlineProvider;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->makeCard(Landroid/content/Context;Lcom/techno/technoui/themes/common/recents/RcItem;)Lcom/techno/technoui/themes/common/recents/RcStyle$Card;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;

.field final synthetic val$r:I

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;I)V
  .registers 3
  .prologue
  .line 1019
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iput p2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$1;->val$r:I
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 9
  .prologue
    const/4 v1, 0
  .line 1022
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v4
    iget v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$1;->val$r:I
    int-to-float v5, v0
    move-object v0, p2
    move v2, v1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Outline;->setRoundRect(IIIIF)V
  .line 1023
    return-void
.end method
