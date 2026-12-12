.class final Lcom/techno/technoui/jb/JbCarrierUpd;
.super Ljava/lang/Object;
.source "JbCarrierUpd.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final p:Lcom/techno/technoui/jb/JbNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/jb/JbNotificationPanel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/jb/JbCarrierUpd;->p:Lcom/techno/technoui/jb/JbNotificationPanel;

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/jb/JbCarrierUpd;->p:Lcom/techno/technoui/jb/JbNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/jb/JbNotificationPanel;->updateCarrier()V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/jb/JbCarrierUpd;->p:Lcom/techno/technoui/jb/JbNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/jb/JbNotificationPanel;->updateCarrier()V

    return-void
.end method
