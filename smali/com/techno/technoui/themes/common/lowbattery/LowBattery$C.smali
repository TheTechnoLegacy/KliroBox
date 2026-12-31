.class public final Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

.field final w:I


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/lowbattery/LowBattery;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;->p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    iput p2, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;->w:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;->p:Lcom/techno/technoui/themes/common/lowbattery/LowBattery;

    iget v1, p0, Lcom/techno/technoui/themes/common/lowbattery/LowBattery$C;->w:I

    const/4 p1, 0x1

    if-ne v1, p1, :cond_0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->usage()V

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/techno/technoui/themes/common/lowbattery/LowBattery;->dismiss()V

    return-void
.end method
