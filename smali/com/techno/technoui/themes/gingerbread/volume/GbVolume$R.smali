.class public final Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final p:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

.field final w:I


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;->p:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    iput p2, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;->w:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;->p:Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;

    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume$R;->w:I

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->remove()V

    return-void

    :cond_0
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->beep()V

    return-void

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->stopBeep()V

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->vibrate()V

    return-void
.end method
