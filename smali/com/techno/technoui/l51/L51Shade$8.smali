.class Lcom/techno/technoui/l51/L51Shade$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Shade;->dragStart()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;)V
  .registers 2
  .prologue
  .line 572
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 575
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->maxPanelHeight()I
    move-result v0
  .line 576
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v2 }, Lcom/techno/technoui/l51/L51Shade;->getWidth()I
    move-result v2
    const/high16 v3, 0x40000000
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    const/high16 v3, 0x80000000
    invoke-static { v0, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->measure(II)V
  .line 577
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v2, v2, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v2
    iput v2, v1, Lcom/techno/technoui/l51/L51Shade;->panelH:I
  .line 578
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget v1, v1, Lcom/techno/technoui/l51/L51Shade;->panelH:I
    sub-int v0, v1, v0
  .line 579
    if-lez v0, :L0
  .line 580
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v1 }, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v2, v2, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v2 }, Landroid/widget/ScrollView;->getMeasuredHeight()I
    move-result v2
    sub-int v0, v2, v0
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 581
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->requestLayout()V
  :L0
  .line 583
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$8;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->apply()V
  .line 584
    return-void
.end method
