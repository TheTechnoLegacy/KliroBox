.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
.source "KeyguardSelectorView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)V
  .registers 2
  .prologue
  .line 109
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;-><init>()V
    return-void
.end method

.method getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    return-object v0
.end method

.method getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    return-object v0
.end method

.method showWidgetPicker(I)V
  .registers 2
  .prologue
  .line 128
    return-void
.end method
