.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->expand()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .registers 2
  .prologue
  .line 474
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 477
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-nez v0, :L1
  :L0
  .line 487
    return-void
  :L1
  .line 480
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getHeight()I
    move-result v0
    if-nez v0, :L2
  .line 481
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->post(Ljava/lang/Runnable;)Z
    goto :L0
  :L2
  .line 484
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->expand()V
  .line 485
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
    move-result-object v1
    const-wide/16 v2, 700
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method
