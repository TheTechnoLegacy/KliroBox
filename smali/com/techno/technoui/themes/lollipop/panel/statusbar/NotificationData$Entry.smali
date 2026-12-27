.class public final Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;
.super Ljava/lang/Object;
.source "NotificationData.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Entry"
.end annotation

.field public icon:Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;

.field public key:Ljava/lang/String;

.field public notification:Landroid/service/notification/StatusBarNotification;

.field public row:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;)V
  .registers 4
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;->icon:Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;->key:Ljava/lang/String;
    return-void
.end method
