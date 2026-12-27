.class public Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CheckLongPressHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "CheckForLongPress"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)V
  .registers 2
  .prologue
  .line 16
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->access$000(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->access$000(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->hasWindowFocus()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
  .line 19
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->access$100(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Z
    move-result v0
    if-nez v0, :L0
  .line 20
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->access$000(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->performLongClick()Z
    move-result v0
    if-eqz v0, :L0
  .line 21
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->access$000(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
  .line 22
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper$CheckForLongPress;->this$0:Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;->access$102(Lcom/techno/technoui/themes/common/lockscreen/CheckLongPressHelper;Z)Z
  :L0
  .line 25
    return-void
.end method
