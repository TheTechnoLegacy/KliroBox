.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$7;
.super Ljava/lang/Object;
.source "IcsNotificationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V
    .locals 0

    .prologue
    .line 695
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$7;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 697
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$7;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->setViewRemoval(Z)V

    .line 698
    invoke-static {}, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V

    .line 699
    return-void
.end method
