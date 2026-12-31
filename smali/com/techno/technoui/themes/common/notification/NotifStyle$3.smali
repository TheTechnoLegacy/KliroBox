.class public Lcom/techno/technoui/themes/common/notification/NotifStyle$3;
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

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$sbn:Landroid/service/notification/StatusBarNotification;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Landroid/app/Dialog;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 148
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$pkg:Ljava/lang/String;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$sbn:Landroid/service/notification/StatusBarNotification;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$base:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 152
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.CHANNEL_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 153
    const-string v1, "android.provider.extra.APP_PACKAGE"

    iget-object v2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 154
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v1

    .line 155
    const-string v2, "android.provider.extra.CHANNEL_ID"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 157
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 158
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$3;->val$base:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    :goto_0
    return-void

    .line 159
    :catch_0
    move-exception v0

    goto :goto_0
.end method
