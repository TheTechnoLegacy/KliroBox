.class public Lcom/techno/technoui/themes/common/recents/RcPanel$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;->show(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$s:Landroid/accessibilityservice/AccessibilityService;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 153
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$2;->val$s:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 156
    sget-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->starting:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->act:Landroid/app/Activity;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$2;->val$s:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 157
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$2$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$2$1;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$2;)V
    invoke-direct { v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 163
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
  :L0
  .line 165
    return-void
.end method
