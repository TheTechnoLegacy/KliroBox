.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$17;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeOut()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.field final synthetic val$g:I

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 778
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iput p2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;->val$g:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 781
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;->val$g:I
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget v1, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeGen:I
    if-ne v0, v1, :L0
  .line 782
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->remove()V
  :L0
  .line 784
    return-void
.end method
