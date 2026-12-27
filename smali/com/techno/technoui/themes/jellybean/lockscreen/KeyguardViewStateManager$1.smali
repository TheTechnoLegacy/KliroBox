.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardViewStateManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)V
  .registers 2
  .prologue
  .line 291
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v0
    if-eqz v0, :L0
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->hideOutlinesAndSidePages()V
  :L0
  .line 297
    return-void
.end method
