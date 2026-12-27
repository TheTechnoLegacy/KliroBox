.class public Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$1;
.super Ljava/lang/Object;
.source "JbNotificationRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;)V
    .locals 0

    .prologue
    .line 142
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$1;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$1;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->access$100(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;)Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$1;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;

    invoke-static {v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;->access$000(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow;)Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRow$Host;->onRowClicked(Landroid/service/notification/StatusBarNotification;)V

    .line 145
    return-void
.end method
