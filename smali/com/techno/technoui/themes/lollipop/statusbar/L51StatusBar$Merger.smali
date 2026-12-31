.class public final Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
.super Landroid/widget/LinearLayout;
.source "L51StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "Merger"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 46
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
  .line 47
    invoke-direct { p0, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 48
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->setOrientation(I)V
  .line 49
    const/16 v0, 16
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->setGravity(I)V
  .line 50
    return-void
.end method

.method protected onMeasure(II)V
  .registers 13
  .prologue
    const/16 v4, 8
    const/4 v5, 1
    const/4 v3, 0
  .line 54
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  .line 55
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconSize:I
    div-int/2addr v0, v1
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 56
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->getChildCount()I
    move-result v1
  .line 57
    if-le v1, v0, :L5
    move v8, v5
  :L0
  .line 58
    if-eqz v8, :L6
    add-int/lit8 v0, v0, -1
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L1
    move v7, v3
    move v6, v3
  :L2
  .line 60
    if-ge v7, v1, :L8
  .line 61
    if-ge v7, v0, :L7
    move v2, v3
  :L3
  .line 62
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    invoke-virtual { v9 }, Landroid/view/View;->getVisibility()I
    move-result v9
    if-eq v9, v2, :L14
  .line 63
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6, v2 }, Landroid/view/View;->setVisibility(I)V
    move v2, v5
  :L4
  .line 60
    add-int/lit8 v7, v7, 1
    move v6, v2
    goto :L2
  :L5
    move v8, v3
  .line 57
    goto :L0
  :L6
    move v0, v1
  .line 58
    goto :L1
  :L7
    move v2, v4
  .line 61
    goto :L3
  :L8
  .line 67
    if-eqz v8, :L12
  :L9
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getVisibility()I
    move-result v0
    if-eq v0, v3, :L13
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L10
  .line 72
    if-eqz v5, :L11
  .line 73
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  :L11
  .line 75
    return-void
  :L12
    move v3, v4
  .line 67
    goto :L9
  :L13
    move v5, v6
    goto :L10
  :L14
    move v2, v6
    goto :L4
.end method
