.class public Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32PhonePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->makeRow(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;

.field final synthetic val$ci:Landroid/app/PendingIntent;

.field final synthetic val$n:Landroid/service/notification/StatusBarNotification;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 457
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->val$ci:Landroid/app/PendingIntent;
    iput-object p3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->val$n:Landroid/service/notification/StatusBarNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 3
  :L0
  .prologue
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->val$ci:Landroid/app/PendingIntent;
    if-eqz v0, :L1
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->val$ci:Landroid/app/PendingIntent;
    invoke-virtual { v0 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->val$n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L3
  :L2
  .line 469
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->val$n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L3
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateCollapse()V
  .line 475
    return-void
  :L4
  .line 470
    move-exception v0
    goto :L3
  :L5
  .line 464
    move-exception v0
    goto :L1
.end method
