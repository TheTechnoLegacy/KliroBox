.class public Lcom/techno/technoui/themes/common/notification/NotifStyle$1;
.super Ljava/lang/Object;
.source "NotifStyle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/notification/NotifStyle;->show(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$base:Landroid/content/Context;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;


# direct methods
.method constructor <init>(Landroid/service/notification/StatusBarNotification;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 57
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$sbn:Landroid/service/notification/StatusBarNotification;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$base:Landroid/content/Context;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v4

    .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$base:Landroid/content/Context;

    const-string v1, "get"

    iget-object v2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getUid()I

    move-result v3

    if-nez v4, :cond_0

    const-string v4, ""

    :cond_0
    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$h:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;

    invoke-direct {v2, p0, v0}, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;-><init>(Lcom/techno/technoui/themes/common/notification/NotifStyle$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 74
    return-void
.end method
