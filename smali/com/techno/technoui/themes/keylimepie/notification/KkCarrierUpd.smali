.class public final Lcom/techno/technoui/themes/keylimepie/notification/KkCarrierUpd;
.super Ljava/lang/Object;
.source "KkCarrierUpd.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final p:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkCarrierUpd;->p:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkCarrierUpd;->p:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkCarrierUpd;->p:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    return-void
.end method
