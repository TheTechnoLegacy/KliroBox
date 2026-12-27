.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->onToggleStateChanged(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;

.field final synthetic val$state:Z

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 699
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;->val$state:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 702
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;->val$state:Z
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->access$600(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Z)V
  .line 703
    return-void
.end method
