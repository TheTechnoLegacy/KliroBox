.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$8;
.super Landroid/graphics/drawable/ColorDrawable;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->newRow(IZ)Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;I)V
  .registers 3
  .prologue
  .line 327
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$8;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-direct { p0, p2 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    return-void
.end method

.method public getIntrinsicHeight()I
  .registers 3
  .prologue
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$8;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    const/high16 v1, 0x41400000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 3
  .prologue
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$8;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    const/high16 v1, 0x41400000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
    return v0
.end method
