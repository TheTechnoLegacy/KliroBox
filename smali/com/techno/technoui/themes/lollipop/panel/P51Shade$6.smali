.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;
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

.field final synthetic val$pi:Landroid/app/PendingIntent;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 336
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->val$pi:Landroid/app/PendingIntent;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->val$pi:Landroid/app/PendingIntent;
    invoke-virtual { v0 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L2
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$1000(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/lang/String;)V
  :L2
  .line 347
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
  .line 348
    return-void
  :L3
  .line 341
    move-exception v0
    goto :L1
.end method
