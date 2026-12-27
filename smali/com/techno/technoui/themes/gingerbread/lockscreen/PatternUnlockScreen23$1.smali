.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PatternUnlockScreen23.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .registers 2
  .prologue
  .line 110
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPattern()V
  .line 113
    return-void
.end method
