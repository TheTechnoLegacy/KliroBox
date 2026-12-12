.class Lcom/techno/technoui/fy/FyNotificationPanel$2;
.super Ljava/lang/Object;
.source "JbNotificationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/fy/FyNotificationPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/fy/FyNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/fy/FyNotificationPanel;)V
    .locals 0

    .prologue
    .line 102
    iput-object p1, p0, Lcom/techno/technoui/fy/FyNotificationPanel$2;->this$0:Lcom/techno/technoui/fy/FyNotificationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 103
    iget-object v0, p0, Lcom/techno/technoui/fy/FyNotificationPanel$2;->this$0:Lcom/techno/technoui/fy/FyNotificationPanel;

    invoke-static {v0}, Lcom/techno/technoui/fy/FyNotificationPanel;->access$100(Lcom/techno/technoui/fy/FyNotificationPanel;)V

    return-void
.end method
