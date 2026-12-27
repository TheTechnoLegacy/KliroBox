.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLayoutChangeListener;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
  .registers 2
  .prologue
  .line 160
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
  .registers 13
  .prologue
    const/4 v0, 1
  .line 164
    sub-int v1, p4, p2
    sub-int v2, p8, p6
    if-eq v1, v2, :L0
  .line 166
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;F)V
  :L0
  .line 168
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutDirection()I
    move-result v1
    if-ne v1, v0, :L3
  :L1
  .line 169
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
    move-result-object v1
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getWidth()I
    move-result v0
    int-to-float v0, v0
  :L2
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setPivotX(F)V
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/TextView;->getBaseline()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setPivotY(F)V
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
  .line 172
    return-void
  :L3
  .line 168
    const/4 v0, 0
    goto :L1
  :L4
  .line 169
    const/4 v0, 0
    goto :L2
.end method
