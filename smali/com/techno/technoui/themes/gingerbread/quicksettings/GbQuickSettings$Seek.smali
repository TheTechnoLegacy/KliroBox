.class public Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Seek;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private final qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;


# direct methods
.method public constructor <init>(Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Seek;->qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings$Seek;->qs:Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/gingerbread/quicksettings/GbQuickSettings;->setBrightness(I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
