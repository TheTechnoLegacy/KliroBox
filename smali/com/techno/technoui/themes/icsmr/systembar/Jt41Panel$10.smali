.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$10;
.super Ljava/lang/Object;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->buildSettings()Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 2
  .prologue
  .line 530
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$10;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
  .registers 7
  .prologue
  .line 533
    if-eqz p3, :L0
  .line 534
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$10;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    const-string v1, "screen_brightness"
    const/16 v2, 10
    invoke-static { v2, p2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;I)Z
  :L0
  .line 536
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 2
  .prologue
  .line 540
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 2
  .prologue
  .line 544
    return-void
.end method
