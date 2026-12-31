.class Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CapacitiveKeys.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;

.method constructor <init>(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)V
  .registers 2
  .prologue
  .line 180
    iput-object p1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->access$000(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)I
    move-result v0
    if-ltz v0, :L0
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->access$102(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;Z)Z
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->performHapticFeedback(I)Z
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->access$200(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)[I
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$1;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->access$000(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;)I
    move-result v2
    aget v1, v1, v2
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->access$300(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;I)V
  :L0
  .line 188
    return-void
.end method
