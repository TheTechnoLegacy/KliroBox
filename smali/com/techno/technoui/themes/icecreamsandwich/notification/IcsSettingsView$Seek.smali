.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Seek;
.super Ljava/lang/Object;
.source "IcsSettingsView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field final v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Seek;->v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView$Seek;->v:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;->setBright(I)V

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
