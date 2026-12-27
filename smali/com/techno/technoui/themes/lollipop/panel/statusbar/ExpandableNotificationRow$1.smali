.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewStub$OnInflateListener;
.source "ExpandableNotificationRow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)V
  .registers 2
  .prologue
  .line 184
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onInflate(Landroid/view/ViewStub;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    check-cast p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getClipTopAmount()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;->setClipTopAmount(I)V
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getActualHeight()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;->setActualHeight(I)V
  .line 190
    return-void
.end method
