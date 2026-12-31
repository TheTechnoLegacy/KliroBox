.class public Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings$Seek;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private final qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;


# direct methods
.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings$Seek;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings$Seek;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;->setBrightness(I)V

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
