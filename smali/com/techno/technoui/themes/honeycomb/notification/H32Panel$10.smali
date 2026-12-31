.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->rowFor(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.field final synthetic val$ci:Landroid/app/PendingIntent;

.field final synthetic val$n:Landroid/app/Notification;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;Landroid/app/PendingIntent;Landroid/app/Notification;Landroid/service/notification/StatusBarNotification;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 421
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$ci:Landroid/app/PendingIntent;
    iput-object p3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$n:Landroid/app/Notification;
    iput-object p4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  :L0
  .prologue
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$ci:Landroid/app/PendingIntent;
    if-eqz v0, :L1
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$ci:Landroid/app/PendingIntent;
    invoke-virtual { v0 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$n:Landroid/app/Notification;
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L3
  :L2
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L3
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  .line 439
    return-void
  :L4
  .line 434
    move-exception v0
    goto :L3
  :L5
  .line 428
    move-exception v0
    goto :L1
.end method
