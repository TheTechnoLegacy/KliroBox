.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->transition(Landroid/view/View;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;

.field final synthetic val$in:Z

.field final synthetic val$v:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;ZLandroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 785
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;->val$in:Z
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;->val$v:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 788
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;->val$in:Z
    if-nez v0, :L0
  .line 789
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;->val$v:Landroid/view/View;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 791
    return-void
.end method
