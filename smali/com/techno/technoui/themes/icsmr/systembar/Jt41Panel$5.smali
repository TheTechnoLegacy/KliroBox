.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$5;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator",
    "<",
    "Landroid/service/notification/StatusBarNotification;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 2
  .prologue
  .line 322
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$5;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/StatusBarNotification;)I
  .registers 7
  .prologue
  .line 325
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->priority:I
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
    iget v1, v1, Landroid/app/Notification;->priority:I
    sub-int/2addr v0, v1
  .line 326
    if-eqz v0, :L1
  :L0
    return v0
  :L1
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPostTime()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPostTime()J
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I
    move-result v0
    goto :L0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 322
    check-cast p1, Landroid/service/notification/StatusBarNotification;
    check-cast p2, Landroid/service/notification/StatusBarNotification;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$5;->compare(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/StatusBarNotification;)I
    move-result v0
    return v0
.end method
