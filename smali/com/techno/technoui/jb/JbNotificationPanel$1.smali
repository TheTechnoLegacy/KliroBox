.class Lcom/techno/technoui/jb/JbNotificationPanel$1;
.super Ljava/lang/Object;
.source "JbNotificationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/jb/JbNotificationPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/jb/JbNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/jb/JbNotificationPanel;)V
    .locals 0

    .prologue
    .line 99
    iput-object p1, p0, Lcom/techno/technoui/jb/JbNotificationPanel$1;->this$0:Lcom/techno/technoui/jb/JbNotificationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/techno/technoui/jb/JbNotificationPanel$1;->this$0:Lcom/techno/technoui/jb/JbNotificationPanel;

    invoke-static {v0}, Lcom/techno/technoui/jb/JbNotificationPanel;->access$000(Lcom/techno/technoui/jb/JbNotificationPanel;)V

    return-void
.end method
