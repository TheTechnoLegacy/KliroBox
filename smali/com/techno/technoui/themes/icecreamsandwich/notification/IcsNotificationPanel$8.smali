.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;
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

.field final synthetic val$_v:Landroid/view/View;

.field final synthetic val$velocity:I


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 707
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;->val$_v:Landroid/view/View;

    iput p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;->val$velocity:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 709
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;->val$_v:Landroid/view/View;

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;->val$velocity:I

    invoke-virtual {v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->dismissRowAnimated(Landroid/view/View;I)V

    .line 710
    return-void
.end method
