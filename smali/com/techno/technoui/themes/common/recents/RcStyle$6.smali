.class public Lcom/techno/technoui/themes/common/recents/RcStyle$6;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle;->menu(Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$dismiss:Ljava/lang/Runnable;

.field final synthetic val$it:Lcom/techno/technoui/themes/common/recents/RcItem;

.method constructor <init>(Ljava/lang/Runnable;Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 377
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$6;->val$dismiss:Ljava/lang/Runnable;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$6;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .registers 4
  .prologue
    const/4 v1, 1
  .line 380
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    if-ne v0, v1, :L1
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$6;->val$dismiss:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 385
    return v1
  :L1
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$6;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->appInfo(Lcom/techno/technoui/themes/common/recents/RcItem;)V
    goto :L0
.end method
