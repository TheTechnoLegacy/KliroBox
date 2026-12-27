.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView$1;
.super Landroid/content/BroadcastReceiver;
.source "SplitClockView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;)V
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 44
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 45
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
  .line 46
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.LOCALE_CHANGED"
  .line 47
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"
  .line 48
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.USER_SWITCHED"
  .line 49
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;)V
  :L1
  .line 52
    return-void
.end method
