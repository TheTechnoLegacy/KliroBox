.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 2
  .prologue
  .line 453
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;-><init>()V
    return-void
.end method

.method getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 466
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    return-object v0
.end method

.method getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 471
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    return-object v0
.end method

.method showWidgetPicker(I)V
  .registers 3
  .prologue
  .line 456
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mPickerHost:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mPickerHost:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;->showWidgetPicker(I)V
  :L0
  .line 457
    return-void
.end method
