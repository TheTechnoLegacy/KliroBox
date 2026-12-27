.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 2
  .prologue
  .line 452
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;-><init>()V
    return-void
.end method

.method getCallback()Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
  .registers 2
  .prologue
  .line 465
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$600(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    move-result-object v0
    return-object v0
.end method

.method getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 470
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$700(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    return-object v0
.end method

.method showWidgetPicker(I)V
  .registers 3
  .prologue
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mPickerHost:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mPickerHost:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;->showWidgetPicker(I)V
  :L0
  .line 456
    return-void
.end method
