.class public Lcom/techno/technoui/themes/common/recents/RcPanel$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;->remove(Lcom/techno/technoui/themes/common/recents/RcItem;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$it:Lcom/techno/technoui/themes/common/recents/RcItem;

.field final synthetic val$rt:Z

.field final synthetic val$sv:Landroid/accessibilityservice/AccessibilityService;

.method constructor <init>(ZLcom/techno/technoui/themes/common/recents/RcItem;Landroid/accessibilityservice/AccessibilityService;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 607
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$rt:Z
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iput-object p3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$sv:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 3
  :L0
  .prologue
  .line 611
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$rt:Z
    if-eqz v0, :L3
  .line 612
    const-string v0, ""
  .line 613
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    if-lez v1, :L1
  .line 614
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "am task remove "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " 2>/dev/null; cmd activity task remove "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " 2>/dev/null; am stack remove "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " 2>/dev/null; "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 617
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "am force-stop "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "; am kill "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStore;->su(Ljava/lang/String;)Ljava/lang/String;
  :L2
  .line 625
    return-void
  :L3
  .line 619
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$sv:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "activity"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$9;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
  .line 620
    invoke-virtual { v0, v1 }, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
  :L4
    goto :L2
  :L5
  .line 622
    move-exception v0
    goto :L2
.end method
