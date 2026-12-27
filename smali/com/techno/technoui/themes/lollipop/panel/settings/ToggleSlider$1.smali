.class public Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;
.super Ljava/lang/Object;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.source "ToggleSlider.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  .registers 2
  .prologue
  .line 125
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  .registers 7
  .prologue
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
    move-result-object v1
    if-nez p2, :L3
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/SeekBar;->setEnabled(Z)V
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    if-eqz v0, :L1
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 132
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$200(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Z
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/SeekBar;->getProgress()I
    move-result v3
  .line 131
    invoke-interface { v0, v1, v2, p2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;->onChanged(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;ZZI)V
  :L1
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    if-eqz v0, :L2
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$400(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/CompoundButton;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/widget/CompoundButton;->setChecked(Z)V
  :L2
  .line 138
    return-void
  :L3
  .line 128
    const/4 v0, 0
    goto :L0
.end method
