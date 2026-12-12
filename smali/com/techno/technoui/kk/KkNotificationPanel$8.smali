.class Lcom/techno/technoui/kk/KkNotificationPanel$8;
.super Ljava/lang/Object;
.source "JbNotificationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/kk/KkNotificationPanel;->clearAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/kk/KkNotificationPanel;

.field final synthetic val$_v:Landroid/view/View;

.field final synthetic val$velocity:I


# direct methods
.method constructor <init>(Lcom/techno/technoui/kk/KkNotificationPanel;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 707
    iput-object p1, p0, Lcom/techno/technoui/kk/KkNotificationPanel$8;->this$0:Lcom/techno/technoui/kk/KkNotificationPanel;

    iput-object p2, p0, Lcom/techno/technoui/kk/KkNotificationPanel$8;->val$_v:Landroid/view/View;

    iput p3, p0, Lcom/techno/technoui/kk/KkNotificationPanel$8;->val$velocity:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 709
    iget-object v0, p0, Lcom/techno/technoui/kk/KkNotificationPanel$8;->this$0:Lcom/techno/technoui/kk/KkNotificationPanel;

    invoke-static {v0}, Lcom/techno/technoui/kk/KkNotificationPanel;->access$400(Lcom/techno/technoui/kk/KkNotificationPanel;)Lcom/techno/technoui/kk/KkNotificationRowLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/kk/KkNotificationPanel$8;->val$_v:Landroid/view/View;

    iget v2, p0, Lcom/techno/technoui/kk/KkNotificationPanel$8;->val$velocity:I

    invoke-virtual {v0, v1, v2}, Lcom/techno/technoui/kk/KkNotificationRowLayout;->dismissRowAnimated(Landroid/view/View;I)V

    .line 710
    return-void
.end method
