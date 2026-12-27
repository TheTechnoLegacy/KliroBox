.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$2;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V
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

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
  .registers 2
  .prologue
  .line 706
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$2;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/StatusBarNotification;)I
  .registers 8
  .prologue
  .line 709
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v0, v0, Landroid/app/Notification;->when:J
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
    iget-wide v2, v2, Landroid/app/Notification;->when:J
  .line 710
    cmp-long v4, v0, v2
    if-gez v4, :L1
    const/4 v0, -1
  :L0
    return v0
  :L1
    cmp-long v0, v0, v2
    if-lez v0, :L2
    const/4 v0, 1
    goto :L0
  :L2
    const/4 v0, 0
    goto :L0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 706
    check-cast p1, Landroid/service/notification/StatusBarNotification;
    check-cast p2, Landroid/service/notification/StatusBarNotification;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$2;->compare(Landroid/service/notification/StatusBarNotification;Landroid/service/notification/StatusBarNotification;)I
    move-result v0
    return v0
.end method
