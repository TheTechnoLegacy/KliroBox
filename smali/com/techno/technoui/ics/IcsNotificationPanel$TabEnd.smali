.class Lcom/techno/technoui/ics/IcsNotificationPanel$TabEnd;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final p:Lcom/techno/technoui/ics/IcsNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/ics/IcsNotificationPanel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/ics/IcsNotificationPanel$TabEnd;->p:Lcom/techno/technoui/ics/IcsNotificationPanel;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/ics/IcsNotificationPanel$TabEnd;->p:Lcom/techno/technoui/ics/IcsNotificationPanel;

    invoke-virtual {v0}, Lcom/techno/technoui/ics/IcsNotificationPanel;->tabFinish()V

    return-void
.end method
