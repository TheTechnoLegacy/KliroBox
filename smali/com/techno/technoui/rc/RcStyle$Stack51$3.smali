.class Lcom/techno/technoui/rc/RcStyle$Stack51$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/rc/RcStyle$Stack51;->removeCard(Lcom/techno/technoui/rc/RcStyle$Card;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/rc/RcStyle$Stack51;

.field final synthetic val$cd:Lcom/techno/technoui/rc/RcStyle$Card;

.method constructor <init>(Lcom/techno/technoui/rc/RcStyle$Stack51;Lcom/techno/technoui/rc/RcStyle$Card;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 1127
    iput-object p1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51$3;->this$0:Lcom/techno/technoui/rc/RcStyle$Stack51;
    iput-object p2, p0, Lcom/techno/technoui/rc/RcStyle$Stack51$3;->val$cd:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 1130
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$Stack51$3;->this$0:Lcom/techno/technoui/rc/RcStyle$Stack51;
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$Stack51$3;->val$cd:Lcom/techno/technoui/rc/RcStyle$Card;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/rc/RcStyle$Stack51;->removeView(Landroid/view/View;)V
  .line 1131
    return-void
.end method
