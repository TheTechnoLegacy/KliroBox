.class public Lcom/techno/technoui/UiNotificationListener;
.super Landroid/service/notification/NotificationListenerService;
.source "UiNotificationListener.java"


# static fields
.field public static instance:Lcom/techno/technoui/UiNotificationListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method

.method public static cancel(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 42
    sget-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    .line 43
    if-eqz v0, :cond_0

    .line 44
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/techno/technoui/UiNotificationListener;->cancelNotification(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    :cond_0
    :goto_0
    return-void

    .line 44
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static cancelAll()V
    .locals 1

    .prologue
    .line 49
    sget-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    .line 50
    if-eqz v0, :cond_0

    .line 51
    :try_start_0
    invoke-virtual {v0}, Lcom/techno/technoui/UiNotificationListener;->cancelAllNotifications()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    :cond_0
    :goto_0
    return-void

    .line 51
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public onListenerConnected()V
    .locals 0

    .prologue
    .line 18
    sput-object p0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    .line 19
    invoke-virtual {p0}, Lcom/techno/technoui/UiNotificationListener;->push()V

    .line 20
    return-void
.end method

.method public onListenerDisconnected()V
    .locals 1

    .prologue
    .line 23
    sget-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/techno/technoui/UiNotificationListener;->instance:Lcom/techno/technoui/UiNotificationListener;

    .line 24
    :cond_0
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 28
    sget-object v0, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;

    .line 29
    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/techno/technoui/UiAccessibilityService;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V

    .line 30
    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/UiNotificationListener;->push()V

    .line 31
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;

    .line 36
    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/techno/technoui/UiAccessibilityService;->onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V

    .line 37
    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/UiNotificationListener;->push()V

    .line 38
    return-void
.end method

.method public push()V
    .locals 2

    .prologue
    .line 11
    sget-object v0, Lcom/techno/technoui/UiAccessibilityService;->instance:Lcom/techno/technoui/UiAccessibilityService;

    .line 12
    if-eqz v0, :cond_0

    .line 13
    invoke-virtual {p0}, Lcom/techno/technoui/UiNotificationListener;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/UiAccessibilityService;->onNotificationsChanged([Landroid/service/notification/StatusBarNotification;)V

    .line 15
    :cond_0
    return-void
.end method
