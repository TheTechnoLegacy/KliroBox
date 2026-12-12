.class Lcom/techno/technoui/qs/QsExtra$2;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "QsExtra.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/qs/QsExtra;->initTorch(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 81
    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTorchModeChanged(Ljava/lang/String;Z)V
    .locals 1

    .prologue
    .line 84
    sget-object v0, Lcom/techno/technoui/qs/QsExtra;->torchId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    sput-boolean p2, Lcom/techno/technoui/qs/QsExtra;->torch:Z

    .line 87
    :cond_0
    return-void
.end method
