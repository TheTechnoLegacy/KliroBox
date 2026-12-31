.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardViewStateManager44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->showUsabilityHints()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)V
  .registers 2
  .prologue
  .line 306
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->showUsabilityHint()V
  .line 310
    return-void
.end method
