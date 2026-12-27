.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->onStatusBarTouch(Landroid/view/MotionEvent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.field final synthetic val$copy:Landroid/view/MotionEvent;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Landroid/view/MotionEvent;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 456
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;->val$copy:Landroid/view/MotionEvent;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-eqz v0, :L0
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;->val$copy:Landroid/view/MotionEvent;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L0
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;->val$copy:Landroid/view/MotionEvent;
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->recycle()V
  .line 463
    return-void
.end method
