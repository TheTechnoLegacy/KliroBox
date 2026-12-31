.class final Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
.super Landroid/widget/LinearLayout;
.source "IconMerger.java"

.field private final bugWorkaroundHandler:Landroid/os/Handler;

.field private bugWorkaroundNumber:I

.field private final bugWorkaroundRunnable:Ljava/lang/Runnable;

.field moreIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 22
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 12
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->bugWorkaroundHandler:Landroid/os/Handler;
  .line 13
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger$1;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->bugWorkaroundRunnable:Ljava/lang/Runnable;
  .line 23
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;)I
  .registers 2
  .prologue
  .line 9
    iget v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->bugWorkaroundNumber:I
    return v0
.end method

.method protected onLayout(ZIIII)V
  .registers 17
  .prologue
  .line 27
    invoke-super/range { p0 .. p5 }, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
  .line 29
    sub-int v6, p4, p2
  .line 30
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->getChildCount()I
    move-result v7
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->moreIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    if-eqz v0, :L0
    if-nez v7, :L1
  :L0
  .line 102
    return-void
  :L1
  .line 37
    const/4 v0, -1
  .line 38
    add-int/lit8 v1, v7, -1
  :L2
    if-ltz v1, :L3
  .line 39
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 40
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L6
  .line 41
    invoke-virtual { v2 }, Landroid/view/View;->getRight()I
    move-result v0
  :L3
  .line 47
    const/4 v3, 0
  .line 48
    const/4 v4, -1
  .line 49
    const/4 v1, -1
  .line 50
    const/4 v2, 0
    move v5, v2
  :L4
    if-ge v5, v7, :L8
  .line 51
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 52
    iget-object v8, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->moreIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v8, v8, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    if-ne v2, v8, :L7
  .line 54
    add-int/lit8 v1, v5, 1
  :L5
  .line 50
    add-int/lit8 v5, v5, 1
    move-object v3, v2
    goto :L4
  :L6
  .line 38
    add-int/lit8 v1, v1, -1
    goto :L2
  :L7
  .line 55
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v8
    const/16 v9, 8
    if-eq v8, v9, :L24
  .line 56
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v4
  :L8
  .line 60
    if-eqz v3, :L0
  .line 66
    const/4 v2, 0
  .line 67
    if-ltz v4, :L9
    sub-int v5, v0, v4
    if-gt v5, v6, :L11
  :L9
  .line 68
    if-gez v4, :L16
    const/4 v2, 0
  :L10
  .line 69
    sub-int/2addr v4, v2
  .line 70
    sub-int/2addr v0, v2
  .line 71
    const/4 v5, 0
    invoke-virtual { v3 }, Landroid/view/View;->getTop()I
    move-result v6
    const/4 v8, 0
    invoke-virtual { v3 }, Landroid/view/View;->getBottom()I
    move-result v9
    invoke-virtual { v3, v5, v6, v8, v9 }, Landroid/view/View;->layout(IIII)V
  :L11
    move v3, v4
  .line 73
    sub-int v4, v0, p4
  .line 74
    const/4 v0, -1
  .line 76
    add-int/2addr v4, v3
    add-int v6, v4, v2
  .line 77
    const/4 v4, 0
    move v2, v0
    move v5, v1
  :L12
  .line 78
    if-ge v5, v7, :L21
  .line 79
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 80
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/16 v8, 8
    if-eq v0, v8, :L23
  .line 81
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v8
  .line 82
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v9
  .line 83
    if-ge v8, v6, :L19
  .line 85
    const/4 v0, 0
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v8
    const/4 v9, 0
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v10
    invoke-virtual { v1, v0, v8, v9, v10 }, Landroid/view/View;->layout(IIII)V
  .line 86
    invoke-virtual { v1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
  .line 87
    instance-of v1, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    if-eqz v1, :L17
    check-cast v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->number:I
  :L13
  .line 88
    if-lez v0, :L18
  :L14
    add-int/2addr v0, v4
    move v1, v0
  :L15
  .line 78
    add-int/lit8 v0, v5, 1
    move v4, v1
    move v5, v0
    goto :L12
  :L16
  .line 68
    invoke-virtual { v3 }, Landroid/view/View;->getLeft()I
    move-result v2
    sub-int v2, v4, v2
    goto :L10
  :L17
  .line 87
    const/4 v0, 0
    goto :L13
  :L18
  .line 88
    const/4 v0, 1
    goto :L14
  :L19
  .line 91
    if-gez v2, :L22
  .line 92
    sub-int v0, v8, v3
  :L20
  .line 94
    sub-int v2, v8, v0
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v8
    sub-int/2addr v9, v0
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v10
    invoke-virtual { v1, v2, v8, v9, v10 }, Landroid/view/View;->layout(IIII)V
    move v1, v4
    move v2, v0
    goto :L15
  :L21
  .line 100
    iput v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->bugWorkaroundNumber:I
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->bugWorkaroundHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->bugWorkaroundRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    goto/16 :L0
  :L22
    move v0, v2
    goto :L20
  :L23
    move v1, v4
    goto :L15
  :L24
    move-object v2, v3
    goto/16 :L5
.end method
