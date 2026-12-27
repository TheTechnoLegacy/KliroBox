.class public Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;
.super Ljava/lang/Object;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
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
  .line 141
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
  .registers 8
  .prologue
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    if-eqz v0, :L0
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 146
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$200(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Z
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$400(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/CompoundButton;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v3
  .line 145
    invoke-interface { v0, v1, v2, v3, p2 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;->onChanged(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;ZZI)V
  :L0
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    if-eqz v0, :L1
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setValue(I)V
  :L1
  .line 152
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 8
  .prologue
    const/4 v5, 1
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$202(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;Z)Z
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    if-eqz v0, :L0
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 160
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$200(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Z
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$400(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/CompoundButton;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v4 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/widget/SeekBar;->getProgress()I
    move-result v4
  .line 159
    invoke-interface { v0, v1, v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;->onChanged(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;ZZI)V
  :L0
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$400(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/CompoundButton;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/CompoundButton;->setChecked(Z)V
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    if-eqz v0, :L1
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/widget/SeekBar;->setPressed(Z)V
  :L1
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$500(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
    move-result-object v0
    if-eqz v0, :L2
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$500(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;->showMirror()V
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$500(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
    move-result-object v1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;->setLocation(Landroid/view/View;)V
  :L2
  .line 173
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 8
  .prologue
    const/4 v5, 0
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$202(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;Z)Z
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    if-eqz v0, :L0
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$100(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
  .line 181
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$200(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Z
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$400(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/CompoundButton;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v4 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/widget/SeekBar;->getProgress()I
    move-result v4
  .line 180
    invoke-interface { v0, v1, v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;->onChanged(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;ZZI)V
  :L0
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    if-eqz v0, :L1
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$300(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$000(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Landroid/widget/SeekBar;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/widget/SeekBar;->setPressed(Z)V
  :L1
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$500(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
    move-result-object v0
    if-eqz v0, :L2
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->access$500(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BrightnessMirrorController;->hideMirror()V
  :L2
  .line 191
    return-void
.end method
