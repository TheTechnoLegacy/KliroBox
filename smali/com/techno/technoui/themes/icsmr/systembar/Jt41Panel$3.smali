.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->expand()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 2
  .prologue
  .line 242
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getHeight()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->getHeight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual { v0, v3, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->scrollTo(II)V
  .line 246
    return-void
.end method
