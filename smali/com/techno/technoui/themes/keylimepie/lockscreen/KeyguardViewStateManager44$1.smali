.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardViewStateManager44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)V
  .registers 2
  .prologue
  .line 296
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v0
    if-eqz v0, :L0
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->hideOutlinesAndSidePages()V
  :L0
  .line 302
    return-void
.end method
