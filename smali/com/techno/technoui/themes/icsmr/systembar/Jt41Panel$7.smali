.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;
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
  .line 475
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  .registers 5
  .prologue
  .line 478
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$900(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
  .line 479
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7$1;
    invoke-direct { v1, p0, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;Z)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 489
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
  :L0
  .line 493
    return-void
  :L1
  .line 491
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    const-string v1, "android.settings.AIRPLANE_MODE_SETTINGS"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
    goto :L0
.end method
