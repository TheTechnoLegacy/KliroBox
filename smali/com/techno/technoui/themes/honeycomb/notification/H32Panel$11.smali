.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$11;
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

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;Landroid/service/notification/StatusBarNotification;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 448
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$11;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$11;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 452
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$11;->val$sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L1
  .line 456
    return-void
  :L2
  .line 453
    move-exception v0
    goto :L1
.end method
