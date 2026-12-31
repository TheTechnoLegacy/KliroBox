.class public Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field final i:I

.field final p:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;->p:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    iput p2, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;->i:I

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;->p:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings$Long;->i:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->onTileLong(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0
.end method
