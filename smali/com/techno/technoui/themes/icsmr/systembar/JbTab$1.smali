.class public Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "JbTab.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->fit(Landroid/view/View;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field tries:I

.field final synthetic val$status:Z

.field final synthetic val$v:Landroid/view/View;

.method constructor <init>(Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 84
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$status:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .catch Ljava/lang/Throwable; { :L0 .. :L11 } :L6
  .registers 13
  .prologue
    const/4 v3, 1
    const/4 v2, 0
    const/high16 v11, 0x42f00000
    const/4 v10, 2
  :L0
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v5
  .line 91
    invoke-static { v5 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->on(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v0
    if-nez v0, :L2
  :L1
  .line 126
    return-void
  :L2
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 95
    instance-of v1, v0, Landroid/view/WindowManager$LayoutParams;
    if-eqz v1, :L1
  .line 98
    check-cast v0, Landroid/view/WindowManager$LayoutParams;
  .line 99
    const-string v1, "window"
    invoke-virtual { v5, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/WindowManager;
  .line 100
    invoke-static { v5 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->metrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    move-result-object v6
  .line 101
    iget-boolean v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$status:Z
    if-eqz v4, :L7
    invoke-static { v5 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->statusW(Landroid/content/Context;)I
    move-result v4
  :L3
  .line 102
    invoke-static { v5 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->barH(Landroid/content/Context;)I
    move-result v5
  .line 103
    const/4 v7, 2
    new-array v7, v7, [I
  .line 104
    iget-object v8, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-virtual { v8, v7 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 105
    iget v8, v6, Landroid/util/DisplayMetrics;->heightPixels:I
    const/4 v9, 1
    aget v7, v7, v9
    iget-object v9, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-virtual { v9 }, Landroid/view/View;->getHeight()I
    move-result v9
    add-int/2addr v7, v9
    sub-int v7, v8, v7
  .line 106
    iget v8, v0, Landroid/view/WindowManager$LayoutParams;->width:I
    if-ne v8, v4, :L4
    iget v8, v0, Landroid/view/WindowManager$LayoutParams;->height:I
    if-ne v8, v5, :L4
    iget-object v8, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-virtual { v8 }, Landroid/view/View;->getHeight()I
    move-result v8
    if-ne v8, v5, :L4
    if-le v7, v10, :L5
    int-to-float v8, v7
    iget v9, v6, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v9, v11
    cmpg-float v8, v8, v9
    if-gez v8, :L5
  :L4
    move v2, v3
  :L5
  .line 108
    if-nez v2, :L8
  .line 109
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->tries:I
    goto :L1
  :L6
  .line 123
    move-exception v0
    goto :L1
  :L7
  .line 101
    invoke-static { v5 }, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->navW(Landroid/content/Context;)I
    move-result v4
    goto :L3
  :L8
  .line 112
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->tries:I
    const/4 v3, 4
    if-ge v2, v3, :L1
  .line 115
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->tries:I
    add-int/lit8 v2, v2, 1
    iput v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->tries:I
  .line 116
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 117
    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 118
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$status:Z
    if-eqz v2, :L12
    const/16 v2, 85
  :L9
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 119
    if-le v7, v10, :L10
    int-to-float v2, v7
    iget v3, v6, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v3, v11
    cmpg-float v2, v2, v3
    if-gez v2, :L10
  .line 120
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    sub-int/2addr v2, v7
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  :L10
  .line 122
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/JbTab$1;->val$v:Landroid/view/View;
    invoke-interface { v1, v2, v0 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L11
    goto/16 :L1
  :L12
  .line 118
    const/16 v2, 83
    goto :L9
.end method
