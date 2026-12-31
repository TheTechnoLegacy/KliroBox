.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$7;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->newRow(IZ)Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.field final synthetic val$r:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 315
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$7;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$7;->val$r:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$7;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$7;->val$r:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->toggleRinger(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .line 319
    return-void
.end method
