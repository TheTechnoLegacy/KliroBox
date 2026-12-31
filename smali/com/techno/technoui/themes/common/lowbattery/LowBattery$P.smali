.class public final Lcom/techno/technoui/themes/common/lowbattery/LowBattery$P;
.super Landroid/telephony/PhoneStateListener;


# instance fields
.field final p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;)V
    .locals 0

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$P;->p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$P;->p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->callState(I)V

    return-void
.end method
