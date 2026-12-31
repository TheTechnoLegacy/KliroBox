.class public Lcom/techno/technoui/themes/lollipop/L51Heads$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/L51Heads;->bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;

.field final synthetic val$pi:Landroid/app/PendingIntent;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 295
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->val$pi:Landroid/app/PendingIntent;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
  :L0
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->val$pi:Landroid/app/PendingIntent;
    invoke-virtual { v0 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L2
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$5;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->access$000(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/service/notification/StatusBarNotification;)V
  :L2
  .line 307
    return-void
  :L3
  .line 301
    move-exception v0
    goto :L1
.end method
