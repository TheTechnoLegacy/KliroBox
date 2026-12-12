.class Lcom/techno/technoui/kk/KkNotificationRow$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/kk/KkNotificationRow;

.field final synthetic val$pi:Landroid/app/PendingIntent;


# direct methods
.method constructor <init>(Lcom/techno/technoui/kk/KkNotificationRow;Landroid/app/PendingIntent;)V
    .locals 0

    iput-object p1, p0, Lcom/techno/technoui/kk/KkNotificationRow$2;->this$0:Lcom/techno/technoui/kk/KkNotificationRow;

    iput-object p2, p0, Lcom/techno/technoui/kk/KkNotificationRow$2;->val$pi:Landroid/app/PendingIntent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow$2;->this$0:Lcom/techno/technoui/kk/KkNotificationRow;

    invoke-static {v0}, Lcom/techno/technoui/kk/KkNotificationRow;->access$100(Lcom/techno/technoui/kk/KkNotificationRow;)Lcom/techno/technoui/kk/KkNotificationRow$Host;

    move-result-object v1

    invoke-static {v0}, Lcom/techno/technoui/kk/KkNotificationRow;->access$000(Lcom/techno/technoui/kk/KkNotificationRow;)Landroid/service/notification/StatusBarNotification;

    move-result-object v2

    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationRow$2;->val$pi:Landroid/app/PendingIntent;

    invoke-interface {v1, v2, v0}, Lcom/techno/technoui/kk/KkNotificationRow$Host;->onActionClicked(Landroid/service/notification/StatusBarNotification;Landroid/app/PendingIntent;)V

    return-void
.end method
