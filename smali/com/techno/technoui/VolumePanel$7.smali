.class Lcom/techno/technoui/VolumePanel$7;
.super Ljava/lang/Object;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/VolumePanel;->newRow(IZ)Lcom/techno/technoui/VolumePanel$Row;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/VolumePanel;

.field final synthetic val$r:Lcom/techno/technoui/VolumePanel$Row;

.method constructor <init>(Lcom/techno/technoui/VolumePanel;Lcom/techno/technoui/VolumePanel$Row;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 318
    iput-object p1, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    iput-object p2, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 7
  .prologue
  .line 321
    if-eqz p3, :L2
  :L0
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    iget v1, v1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    const/4 v2, 0
    invoke-virtual { v0, v1, p2, v2 }, Landroid/media/AudioManager;->setStreamVolume(III)V
  :L1
  .line 327
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/VolumePanel;->updateIcon(Lcom/techno/technoui/VolumePanel$Row;)V
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/VolumePanel;->bump()V
  :L2
  .line 330
    return-void
  :L3
  .line 324
    move-exception v0
    goto :L1
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 3
  .prologue
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/VolumePanel;->bump()V
  .line 335
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 4
  .prologue
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/VolumePanel;->bump()V
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    const/4 v1, 2
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    const/4 v1, 5
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    const/4 v1, 3
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    const/4 v1, 4
    if-ne v0, v1, :L1
  :L0
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$7;->this$0:Lcom/techno/technoui/VolumePanel;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel$7;->val$r:Lcom/techno/technoui/VolumePanel$Row;
    iget v1, v1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/VolumePanel;->sched(I)V
  :L1
  .line 343
    return-void
.end method
