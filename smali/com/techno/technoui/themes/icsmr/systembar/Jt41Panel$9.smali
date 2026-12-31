.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;
.super Ljava/lang/Object;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->buildSettings()Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.field final synthetic val$bar:Landroid/widget/SeekBar;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Landroid/widget/SeekBar;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 521
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;->val$bar:Landroid/widget/SeekBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 524
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    const-string v4, "screen_brightness_mode"
    if-eqz p2, :L3
    move v0, v1
  :L0
    invoke-static { v3, v4, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;I)Z
    move-result v0
    if-nez v0, :L1
  .line 525
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    const-string v3, "android.settings.DISPLAY_SETTINGS"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
  :L1
  .line 527
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;->val$bar:Landroid/widget/SeekBar;
    if-nez p2, :L4
  :L2
    invoke-virtual { v0, v1 }, Landroid/widget/SeekBar;->setEnabled(Z)V
  .line 528
    return-void
  :L3
    move v0, v2
  .line 524
    goto :L0
  :L4
    move v1, v2
  .line 527
    goto :L2
.end method
