.class Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "IconMerger.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;)V
  .registers 2
  .prologue
  .line 13
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->moreIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->update(I)V
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->moreIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->invalidate()V
  .line 18
    return-void
.end method
