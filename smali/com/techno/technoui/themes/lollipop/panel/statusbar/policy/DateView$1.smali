.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView$1;
.super Landroid/content/BroadcastReceiver;
.source "DateView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;)V
  .registers 2
  .prologue
  .line 43
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 46
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 47
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.TIME_SET"
  .line 48
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
  .line 49
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.LOCALE_CHANGED"
  .line 50
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  :L0
  .line 51
    const-string v1, "android.intent.action.LOCALE_CHANGED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
  .line 52
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;Ljava/text/SimpleDateFormat;)Ljava/text/SimpleDateFormat;
  :L2
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->updateClock()V
  :L3
  .line 58
    return-void
.end method
