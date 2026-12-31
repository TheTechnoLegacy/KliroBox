.class public final Lcom/techno/technoui/themes/jellybean/statusbar/JbBarAnim;
.super Ljava/lang/Object;
.source "JbBarAnim.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static set(Landroid/view/View;Landroid/view/WindowManager;Z)V
  .catch Ljava/lang/Throwable; { :L0 .. :L14 } :L8
  .registers 8
  :L0
  .prologue
  .line 19
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v0, v0, Landroid/view/WindowManager$LayoutParams;
    if-nez v0, :L2
  :L1
  .line 63
    return-void
  :L2
  .line 22
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager$LayoutParams;
  .line 23
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v2
  .line 24
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 25
    and-int/lit8 v3, v1, 7
  .line 26
    and-int/lit8 v1, v1, 112
  .line 28
    const/16 v4, 80
    if-ne v1, v4, :L9
  .line 29
    const-string v1, "bottom"
  :L3
  .line 39
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "jb_dock_"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v3, "style"
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v1, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 40
    invoke-virtual { p0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 41
    invoke-virtual { p0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
  .line 42
    instance-of v3, v1, Ljava/lang/Runnable;
    if-eqz v3, :L4
  .line 43
    check-cast v1, Ljava/lang/Runnable;
    invoke-virtual { p0, v1 }, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 44
    const/4 v1, 0
    invoke-virtual { p0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L4
  .line 46
    const/4 v1, 0
    invoke-virtual { p0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 47
    const/4 v1, 0
    invoke-virtual { p0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 48
    const/high16 v1, 0x3f800000
    invoke-virtual { p0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 49
    const/high16 v1, 0x3f800000
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F
  .line 50
    if-eqz v2, :L5
  .line 51
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
  :L5
  .line 53
    if-eqz p2, :L13
  .line 54
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/lit8 v1, v1, 16
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L6
  .line 58
    invoke-interface { p1, p0, v0 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 59
    if-eqz p2, :L15
    const/16 v0, 8
  :L7
    invoke-virtual { p0, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L1
  :L8
  .line 60
    move-exception v0
    goto :L1
  :L9
  .line 30
    const/16 v4, 48
    if-ne v1, v4, :L10
  .line 31
    const-string v1, "top"
    goto :L3
  :L10
  .line 32
    const/4 v1, 5
    if-ne v3, v1, :L11
  .line 33
    const-string v1, "right"
    goto :L3
  :L11
  .line 34
    const/4 v1, 3
    if-ne v3, v1, :L12
  .line 35
    const-string v1, "left"
    goto :L3
  :L12
  .line 37
    const-string v1, "top"
    goto :L3
  :L13
  .line 56
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    and-int/lit8 v1, v1, -17
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L14
    goto :L6
  :L15
  .line 59
    const/4 v0, 0
    goto :L7
.end method
