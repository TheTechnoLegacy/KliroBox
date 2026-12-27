.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardPatternView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
  .registers 2
  .prologue
  .line 70
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  .line 73
    return-void
.end method
