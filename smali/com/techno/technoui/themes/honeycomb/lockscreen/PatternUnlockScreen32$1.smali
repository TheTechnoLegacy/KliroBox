.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PatternUnlockScreen32.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)V
  .registers 2
  .prologue
  .line 86
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPattern()V
  .line 89
    return-void
.end method
