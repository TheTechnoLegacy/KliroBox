.class public final Lcom/techno/technoui/themes/common/navigationbar/NavFix;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "NavFix.java"

.field final nav:Landroid/view/View;

.field tries:I

.field final wm:Landroid/view/WindowManager;

.method constructor <init>(Landroid/view/View;Landroid/view/WindowManager;)V
  .registers 3
  .prologue
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 19
    iput-object p1, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
  .line 20
    iput-object p2, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->wm:Landroid/view/WindowManager;
  .line 21
    return-void
.end method

.method public static watch(Landroid/view/View;Landroid/view/WindowManager;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 25
    invoke-virtual { p0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/common/navigationbar/NavFix;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/common/navigationbar/NavFix;-><init>(Landroid/view/View;Landroid/view/WindowManager;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  :L1
  .line 29
    return-void
  :L2
  .line 26
    move-exception v0
    goto :L1
.end method

.method public onGlobalLayout()V
  .catch Ljava/lang/Throwable; { :L0 .. :L11 } :L6
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v7, 2
    const/4 v2, 0
  :L0
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    if-nez v0, :L2
  :L1
  .line 68
    return-void
  :L2
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 38
    instance-of v3, v0, Landroid/view/WindowManager$LayoutParams;
    if-eqz v3, :L1
  .line 41
    check-cast v0, Landroid/view/WindowManager$LayoutParams;
  .line 42
    new-instance v3, Landroid/util/DisplayMetrics;
    invoke-direct { v3 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 43
    iget-object v4, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->wm:Landroid/view/WindowManager;
    invoke-interface { v4 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v4
    invoke-virtual { v4, v3 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 44
    const/4 v4, 2
    new-array v4, v4, [I
  .line 45
    iget-object v5, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v5, v4 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 46
    iget v5, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
    and-int/lit8 v5, v5, 7
    const/4 v6, 5
    if-ne v5, v6, :L3
    iget v5, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
    and-int/lit8 v5, v5, 112
    const/16 v6, 80
    if-eq v5, v6, :L3
    move v2, v1
  :L3
  .line 47
    if-eqz v2, :L7
    iget v1, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    const/4 v5, 0
    aget v4, v4, v5
    iget-object v5, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getWidth()I
    move-result v5
    add-int/2addr v4, v5
    sub-int/2addr v1, v4
  :L4
  .line 48
    const/high16 v4, 0x42f00000
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
  .line 49
    if-le v1, v7, :L5
    if-le v1, v3, :L8
  :L5
  .line 50
    if-gt v1, v7, :L1
  .line 51
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->tries:I
    goto :L1
  :L6
  .line 65
    move-exception v0
    goto :L1
  :L7
  .line 47
    iget v1, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    const/4 v5, 1
    aget v4, v4, v5
    iget-object v5, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
    sub-int/2addr v1, v4
    goto :L4
  :L8
  .line 55
    iget v3, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->tries:I
    const/4 v4, 3
    if-ge v3, v4, :L1
  .line 58
    iget v3, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->tries:I
    add-int/lit8 v3, v3, 1
    iput v3, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->tries:I
  .line 59
    if-eqz v2, :L10
  .line 60
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    sub-int v1, v2, v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I
  :L9
  .line 64
    iget-object v1, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->wm:Landroid/view/WindowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/navigationbar/NavFix;->nav:Landroid/view/View;
    invoke-interface { v1, v2, v0 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L1
  :L10
  .line 62
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    sub-int v1, v2, v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  :L11
    goto :L9
.end method
