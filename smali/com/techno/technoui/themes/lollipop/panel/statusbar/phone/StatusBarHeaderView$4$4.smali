.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->handleShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;

.field final synthetic val$detail:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 763
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;->val$detail:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 766
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;->val$detail:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/Switch;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Switch;->isChecked()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;->setToggleState(Z)V
  .line 767
    return-void
  :L1
  .line 766
    const/4 v0, 0
    goto :L0
.end method
