.class public Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->dismiss(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;)V
  .registers 2
  .prologue
  .line 689
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$3;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 692
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    if-eqz v0, :L1
  .line 693
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$3;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  .line 694
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    if-eqz v0, :L1
  .line 695
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->none:Landroid/widget/TextView;
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-nez v0, :L2
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 698
    return-void
  :L2
  .line 695
    const/16 v0, 8
    goto :L0
.end method
