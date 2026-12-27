.class public Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;

.field private final slot:I


# direct methods
.method public constructor <init>(Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;->qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;

    iput p2, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;->slot:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;->qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;

    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;->slot:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->onTile(I)V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Click;->qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->refresh()V

    return-void
.end method
