.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$13;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->build()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
  .registers 2
  .prologue
  .line 597
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$13;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 600
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v1, 4
    if-ne v0, v1, :L1
  .line 601
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$13;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeOut()V
  :L0
  .line 606
    const/4 v0, 0
    return v0
  :L1
  .line 603
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$13;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dropTransl()V
  .line 604
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$13;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->bump()V
    goto :L0
.end method
