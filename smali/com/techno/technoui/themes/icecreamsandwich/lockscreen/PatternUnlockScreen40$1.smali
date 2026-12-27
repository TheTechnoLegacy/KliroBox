.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PatternUnlockScreen40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)V
  .registers 2
  .prologue
  .line 80
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPattern()V
  .line 83
    return-void
.end method
