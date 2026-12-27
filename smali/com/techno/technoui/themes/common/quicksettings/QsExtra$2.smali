.class public Lcom/techno/technoui/themes/common/quicksettings/QsExtra$2;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->initTorch(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 88
    invoke-direct { p0 }, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V
    return-void
.end method

.method public onTorchModeChanged(Ljava/lang/String;Z)V
  .registers 4
  .prologue
  .line 91
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torchId:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 92
    sput-boolean p2, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->torch:Z
  :L0
  .line 94
    return-void
.end method
