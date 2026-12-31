.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
  .registers 2
  .prologue
  .line 88
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$4;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$4;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stopBeep()V
  .line 92
    return-void
.end method
