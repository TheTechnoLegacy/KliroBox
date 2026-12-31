.class Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$2;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "FyStatusBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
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

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)V
  .registers 2
  .prologue
  .line 415
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$2;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/StatusBarNotification;)I
  .registers 11
  .prologue
    const/4 v3, -1
    const/4 v2, 0
    const/4 v1, 1
  .line 418
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L3
    move v0, v1
  :L0
  .line 419
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v4
    iget v4, v4, Landroid/app/Notification;->flags:I
    and-int/lit8 v4, v4, 2
    if-eqz v4, :L4
    move v4, v1
  :L1
  .line 420
    if-eq v0, v4, :L5
  .line 421
    if-eqz v0, :L2
    move v1, v3
  :L2
  .line 425
    return v1
  :L3
    move v0, v2
  .line 418
    goto :L0
  :L4
    move v4, v2
  .line 419
    goto :L1
  :L5
  .line 423
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v4, v0, Landroid/app/Notification;->when:J
  .line 424
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v6, v0, Landroid/app/Notification;->when:J
  .line 425
    cmp-long v0, v4, v6
    if-gez v0, :L7
  :L6
    move v1, v3
    goto :L2
  :L7
    cmp-long v0, v4, v6
    if-lez v0, :L8
    move v3, v1
    goto :L6
  :L8
    move v3, v2
    goto :L6
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 415
    check-cast p1, Landroid/service/notification/StatusBarNotification;
    check-cast p2, Landroid/service/notification/StatusBarNotification;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$2;->compare(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/StatusBarNotification;)I
    move-result v0
    return v0
.end method
