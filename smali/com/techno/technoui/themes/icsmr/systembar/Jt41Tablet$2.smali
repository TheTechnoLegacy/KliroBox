.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;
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
  .line 54
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSystemBarsChanged(ZZ)V
  .registers 4
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->access$302(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;Z)Z
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->access$402(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;Z)Z
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;->access$100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Tablet;)V
  .line 60
    return-void
.end method
