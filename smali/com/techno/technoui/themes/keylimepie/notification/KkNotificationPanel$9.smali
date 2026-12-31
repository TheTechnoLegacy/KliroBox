.class public Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$9;
.super Ljava/lang/Object;
.source "JbNotificationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V
    .locals 0

    .prologue
    .line 716
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$9;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 718
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$9;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapse()V

    .line 719
    return-void
.end method
