.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$3;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
.source "KeyguardSelectorView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;)V
  .registers 2
  .prologue
  .line 109
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;-><init>()V
    return-void
.end method

.method getCallback()Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
  .registers 2
  .prologue
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;->access$300(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    move-result-object v0
    return-object v0
.end method

.method getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;->access$700(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    return-object v0
.end method

.method showWidgetPicker(I)V
  .registers 2
  .prologue
  .line 128
    return-void
.end method
