.class public Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$9;
.super Ljava/lang/Object;
.source "JbNotificationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->clearAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V
    .locals 0

    .prologue
    .line 716
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$9;->this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 718
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$9;->this$0:Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapse()V

    .line 719
    return-void
.end method
