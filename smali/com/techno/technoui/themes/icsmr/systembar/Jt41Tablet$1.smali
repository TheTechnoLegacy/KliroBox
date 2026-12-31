.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;
.super Ljava/lang/Object;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.source "Jt41Tablet.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
  .registers 2
  .prologue
  .line 37
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 40
    if-eqz p2, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    if-nez v0, :L1
  :L0
  .line 51
    return-void
  :L1
  .line 43
    invoke-static { p2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarKey(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "status_bar_enabled"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "system_bar_transparent"
  .line 44
    invoke-virtual { p2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  :L2
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->onConfigurationChanged()V
    goto :L0
  :L3
  .line 46
    invoke-static { p2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isFullscreenKey(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L4
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->access$100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
    goto :L0
  :L4
  .line 48
    const-string v0, "notifications_mode"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
    goto :L0
.end method
