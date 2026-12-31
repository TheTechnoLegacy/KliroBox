.class public final Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;
.super Landroid/widget/FrameLayout;


# instance fields
.field final p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;->p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;->setFocusableInTouchMode(Z)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$V;->p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    invoke-virtual {v2}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    :cond_0
    return v1

    :cond_1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method
