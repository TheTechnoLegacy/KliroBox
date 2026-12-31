.class public Lcom/techno/technoui/themes/common/notification/NotifStyle$5;
.super Ljava/lang/Object;
.source "NotifStyle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/notification/NotifStyle;->build(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$base:Landroid/content/Context;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$nl:Lcom/techno/technoui/UiNotificationListener;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/UiNotificationListener;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 200
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$base:Landroid/content/Context;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$sbn:Landroid/service/notification/StatusBarNotification;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$nl:Lcom/techno/technoui/UiNotificationListener;

    iput-object p4, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 204
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$base:Landroid/content/Context;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$sbn:Landroid/service/notification/StatusBarNotification;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->setImportance(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;I)V

    .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$nl:Lcom/techno/technoui/UiNotificationListener;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/UiNotificationListener;->cancelNotification(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 210
    return-void

    .line 206
    :catch_0
    move-exception v0

    goto :goto_0
.end method
