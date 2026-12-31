.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .registers 2
  .prologue
  .line 78
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$000(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isFullyCollapsed()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isTracking()Z
    move-result v0
    if-nez v0, :L0
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->detach()V
  :L0
  .line 84
    return-void
.end method
