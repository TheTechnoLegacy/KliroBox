.class public Lcom/techno/technoui/themes/common/recents/RcPanel$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;->launch(Lcom/techno/technoui/themes/common/recents/RcItem;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$s:Landroid/accessibilityservice/AccessibilityService;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/String;Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 575
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$s:Landroid/accessibilityservice/AccessibilityService;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$pkg:Ljava/lang/String;
    iput-object p3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$a:Landroid/app/Activity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$s:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$pkg:Ljava/lang/String;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->startApp(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/String;)V
  .line 579
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$a:Landroid/app/Activity;
    invoke-virtual { v0 }, Landroid/app/Activity;->finish()V
  .line 580
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$8;->val$a:Landroid/app/Activity;
    invoke-virtual { v0, v2, v2 }, Landroid/app/Activity;->overridePendingTransition(II)V
  .line 581
    return-void
.end method
