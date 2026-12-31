.class Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PatternHost.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;->keyguardDone(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;

.field final synthetic val$authenticated:Z

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 62
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;->val$authenticated:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternHost;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;->val$authenticated:Z
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->access$000(Lcom/techno/technoui/themes/common/lockscreen/PatternHost;Z)V
  .line 65
    return-void
.end method
