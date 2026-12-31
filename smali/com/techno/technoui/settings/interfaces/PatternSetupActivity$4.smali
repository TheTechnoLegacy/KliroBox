.class public Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PatternSetupActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->onPatternDetected(Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)V
  .registers 2
  .prologue
  .line 150
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$4;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity$4;->this$0:Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;
    invoke-static { v0 }, Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;->access$400(Lcom/techno/technoui/settings/interfaces/PatternSetupActivity;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  .line 153
    return-void
.end method
