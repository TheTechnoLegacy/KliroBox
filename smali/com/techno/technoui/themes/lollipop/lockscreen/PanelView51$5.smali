.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->instantExpand()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 776
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 3
  .prologue
  .line 779
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getStatusBarWindow()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iget-object v1, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
  .line 780
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getStatusBarHeight()I
    move-result v1
    if-eq v0, v1, :L0
  .line 781
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 782
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedFraction(F)V
  .line 783
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$602(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)Z
  :L0
  .line 785
    return-void
.end method
