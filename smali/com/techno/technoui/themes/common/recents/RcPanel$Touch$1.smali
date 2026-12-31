.class public Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;)V
  .registers 2
  .prologue
  .line 640
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 643
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->longFired:Z
  .line 644
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->menu()V
  .line 646
    return-void
.end method
