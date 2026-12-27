.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$12;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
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
  .line 535
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$12;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 538
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$12;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dropTransl()V
  .line 539
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$12;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->toggleMore()V
  .line 540
    return-void
.end method
