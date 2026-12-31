.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
  .registers 2
  .prologue
  .line 373
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$9;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 376
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$9;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    const/16 v1, 130
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->fullScroll(I)Z
  .line 377
    return-void
.end method
