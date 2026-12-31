.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardWidgetPager44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->onRemoveView(Landroid/view/View;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;

.field final synthetic val$appWidgetId:I

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 257
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;->val$appWidgetId:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$1;->val$appWidgetId:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->removeAppWidget(I)Z
  .line 261
    return-void
.end method
