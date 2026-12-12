.class Lcom/techno/technoui/l51/L51Shade$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Shade;->measureAndPlace()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;)V
  .registers 2
  .prologue
  .line 511
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$7;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 514
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$7;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$7;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/l51/L51Shade;->panelH:I
  .line 515
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$7;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->apply()V
  .line 516
    return-void
.end method
