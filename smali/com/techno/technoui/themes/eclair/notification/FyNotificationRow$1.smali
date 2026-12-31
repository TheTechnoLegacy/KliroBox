.class public Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$1;
.super Ljava/lang/Object;
.source "JbNotificationRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)V
    .locals 0

    .prologue
    .line 142
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$1;->this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$1;->this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;

    invoke-static {v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->access$100(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$1;->this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;

    invoke-static {v1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->access$000(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;->onRowClicked(Landroid/service/notification/StatusBarNotification;)V

    .line 145
    return-void
.end method
