.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$11;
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
  .line 550
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$11;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  .registers 6
  .prologue
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$11;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$900(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "jt41_dnd"
    if-nez p2, :L1
    const/4 v0, 1
  :L0
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$11;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;->onDoNotDisturbChanged()V
  .line 555
    return-void
  :L1
  .line 553
    const/4 v0, 0
    goto :L0
.end method
