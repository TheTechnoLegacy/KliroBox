.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationStackScrollLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateDismissView(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .registers 2
  .prologue
  .line 2318
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 2321
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setVisibility(I)V
  .line 2322
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setWillBeGone(Z)V
  .line 2323
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .line 2324
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .line 2325
    return-void
.end method
