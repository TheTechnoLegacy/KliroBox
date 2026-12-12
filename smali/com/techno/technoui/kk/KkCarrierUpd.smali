.class final Lcom/techno/technoui/kk/KkCarrierUpd;
.super Ljava/lang/Object;
.source "KkCarrierUpd.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final p:Lcom/techno/technoui/kk/KkNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/kk/KkNotificationPanel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/kk/KkCarrierUpd;->p:Lcom/techno/technoui/kk/KkNotificationPanel;

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/kk/KkCarrierUpd;->p:Lcom/techno/technoui/kk/KkNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/kk/KkNotificationPanel;->updateCarrier()V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/kk/KkCarrierUpd;->p:Lcom/techno/technoui/kk/KkNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/kk/KkNotificationPanel;->updateCarrier()V

    return-void
.end method
