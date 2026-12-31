.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$8;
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

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 2
  .prologue
  .line 499
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$8;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  .registers 6
  .prologue
  .line 502
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$8;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    const-string v2, "accelerometer_rotation"
    if-eqz p2, :L2
    const/4 v0, 1
  :L0
    invoke-static { v1, v2, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;I)Z
    move-result v0
    if-nez v0, :L1
  .line 503
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$8;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    const-string v1, "android.settings.DISPLAY_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
  :L1
  .line 505
    return-void
  :L2
  .line 502
    const/4 v0, 0
    goto :L0
.end method
