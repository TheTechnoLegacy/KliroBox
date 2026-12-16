.class Lcom/techno/technoui/kg43/LockScreen$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/kg43/LockScreen;->show()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/kg43/LockScreen;

.field final synthetic val$flp:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$rv:Landroid/view/View;

.field final synthetic val$want:I

.method constructor <init>(Lcom/techno/technoui/kg43/LockScreen;Landroid/view/View;ILandroid/view/WindowManager$LayoutParams;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 155
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen$2;->this$0:Lcom/techno/technoui/kg43/LockScreen;
    iput-object p2, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$rv:Landroid/view/View;
    iput p3, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$want:I
    iput-object p4, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$flp:Landroid/view/WindowManager$LayoutParams;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 6
  .prologue
  .line 160
    const/4 v0, 2
  :L0
    new-array v0, v0, [I
  .line 161
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$rv:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 162
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$rv:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    if-eqz v1, :L1
    const/4 v1, 1
    aget v1, v0, v1
    iget v2, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$want:I
    if-eq v1, v2, :L1
  .line 163
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$flp:Landroid/view/WindowManager$LayoutParams;
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I
    iget v3, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$want:I
    const/4 v4, 1
    aget v0, v0, v4
    sub-int v0, v3, v0
    add-int/2addr v0, v2
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$flp:Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$rv:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v2, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$want:I
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$2;->this$0:Lcom/techno/technoui/kg43/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$rv:Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/kg43/LockScreen$2;->val$flp:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 170
    return-void
  :L2
  .line 167
    move-exception v0
    goto :L1
.end method
