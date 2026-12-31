.class public Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$Close;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final p:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;


# direct methods
.method public constructor <init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$Close;->p:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$Close;->p:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V

    return-void
.end method
