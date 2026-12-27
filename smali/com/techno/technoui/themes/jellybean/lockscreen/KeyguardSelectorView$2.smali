.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$2;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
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
  .line 96
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method public onDevicePolicyManagerStateChanged()V
  .registers 2
  .prologue
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;->access$600(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;)V
  .line 101
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 3
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;->access$600(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;)V
  .line 106
    return-void
.end method
