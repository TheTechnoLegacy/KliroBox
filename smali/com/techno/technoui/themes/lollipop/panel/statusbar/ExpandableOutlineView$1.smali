.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;
.super Landroid/view/ViewOutlineProvider;
.source "ExpandableOutlineView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;)V
  .registers 2
  .prologue
  .line 37
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 8
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;)Z
    move-result v0
    if-nez v0, :L1
  .line 41
    const/4 v0, 0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mClipTopAmount:I
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
  .line 43
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
  .line 44
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->getActualHeight()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
    iget v4, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mClipTopAmount:I
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 41
    invoke-virtual { p2, v0, v1, v2, v3 }, Landroid/graphics/Outline;->setRect(IIII)V
  :L0
  .line 48
    return-void
  :L1
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;)Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/graphics/Outline;->setRect(Landroid/graphics/Rect;)V
    goto :L0
.end method
