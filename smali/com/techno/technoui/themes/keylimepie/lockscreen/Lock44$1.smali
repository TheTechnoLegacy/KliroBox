.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "Lock44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;)V
  .registers 2
  .prologue
  .line 35
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 6
  .prologue
    const/4 v3, 1
    const/4 v0, 0
  :L0
  .line 38
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 39
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    iget v2, v2, Landroid/content/res/Configuration;->orientation:I
    if-eq v2, v3, :L2
  :L1
  .line 56
    return-void
  :L2
  .line 42
    const-string v2, "navigation_bar_height"
    const-string v3, "dimen"
    const-string v4, "android"
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 43
    if-eqz v2, :L6
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    move v1, v0
  :L3
  .line 44
    const/4 v0, 2
    new-array v2, v0, [I
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getLocationOnScreen([I)V
  .line 46
    new-instance v3, Landroid/util/DisplayMetrics;
    invoke-direct { v3 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "window"
    invoke-virtual { v0, v4 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    invoke-interface { v0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 48
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    const/4 v3, 1
    aget v2, v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getHeight()I
    move-result v3
    add-int/2addr v2, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getPaddingBottom()I
    move-result v3
    add-int/2addr v2, v3
    sub-int/2addr v0, v2
  .line 49
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    sub-int v0, v1, v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 50
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getPaddingBottom()I
    move-result v1
    if-eq v0, v1, :L1
  .line 51
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v1, v2, v3, v4, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->setPadding(IIII)V
  :L4
    goto :L1
  :L5
  .line 53
    move-exception v0
    goto :L1
  :L6
    move v1, v0
  .line 43
    goto :L3
.end method
