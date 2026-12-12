.class Lcom/techno/technoui/VolumePanel$6;
.super Landroid/graphics/drawable/ColorDrawable;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/VolumePanel;->newRow(IZ)Lcom/techno/technoui/VolumePanel$Row;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/VolumePanel;

.method constructor <init>(Lcom/techno/technoui/VolumePanel;I)V
  .registers 3
  .prologue
  .line 295
    iput-object p1, p0, Lcom/techno/technoui/VolumePanel$6;->this$0:Lcom/techno/technoui/VolumePanel;
    invoke-direct { p0, p2 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    return-void
.end method

.method public getIntrinsicHeight()I
  .registers 3
  .prologue
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$6;->this$0:Lcom/techno/technoui/VolumePanel;
    const/high16 v1, 0x41400000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 3
  .prologue
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel$6;->this$0:Lcom/techno/technoui/VolumePanel;
    const/high16 v1, 0x41400000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    return v0
.end method
