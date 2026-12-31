.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardViewStateManager.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->showUsabilityHints()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)V
  .registers 2
  .prologue
  .line 301
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->showUsabilityHint()V
  .line 305
    return-void
.end method
