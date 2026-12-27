.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.field final synthetic val$row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 352
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->val$sbn:Landroid/service/notification/StatusBarNotification;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->val$row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$1000(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/lang/String;)V
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$1100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->val$row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeView(Landroid/view/View;)V
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$1200(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/util/HashMap;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/util/HashMap;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 359
    return-void
.end method
