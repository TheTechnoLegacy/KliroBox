.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "NotificationContentView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)V
  .registers 2
  .prologue
  .line 65
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPreDraw()Z
  .registers 3
  .prologue
    const/4 v1, 1
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;Z)Z
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 70
    return v1
.end method
