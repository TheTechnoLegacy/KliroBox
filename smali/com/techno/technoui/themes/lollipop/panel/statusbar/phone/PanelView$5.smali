.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->instantExpand()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 787
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 3
  .prologue
  .line 790
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getStatusBarWindow()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    iget-object v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 791
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getStatusBarHeight()I
    move-result v1
    if-eq v0, v1, :L0
  .line 792
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 793
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedFraction(F)V
  .line 794
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$602(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)Z
  :L0
  .line 796
    return-void
.end method
