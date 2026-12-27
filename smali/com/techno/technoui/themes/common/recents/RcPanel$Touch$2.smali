.class public Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$2;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->menu()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;)V
  .registers 2
  .prologue
  .line 660
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 8
  .prologue
    const/4 v5, 1
  .line 663
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    if-ne v0, v5, :L1
  .line 664
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->dismiss(I)V
  :L0
  .line 676
    return v5
  :L1
  .line 667
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"
    const-string v2, "package"
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$2;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
    iget-object v3, v3, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    iget-object v3, v3, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    const/4 v4, 0
  .line 668
    invoke-static { v2, v3, v4 }, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 669
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 670
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
  .line 671
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L2
    goto :L0
  :L3
  .line 672
    move-exception v0
    goto :L0
.end method
