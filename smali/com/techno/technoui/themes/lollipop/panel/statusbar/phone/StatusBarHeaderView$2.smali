.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$2;
.super Landroid/view/ViewOutlineProvider;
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
  .line 174
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 4
  .prologue
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/graphics/Outline;->setRect(Landroid/graphics/Rect;)V
  .line 178
    return-void
.end method
