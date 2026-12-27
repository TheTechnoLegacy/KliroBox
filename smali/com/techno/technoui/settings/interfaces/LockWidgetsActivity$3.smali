.class public Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;
.super Ljava/lang/Thread;
.source "LockWidgetsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->start(Landroid/content/ComponentName;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;

.field final synthetic val$id:I

.field final synthetic val$prov:Landroid/content/ComponentName;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;ILandroid/content/ComponentName;)V
  .registers 4
  .prologue
  .line 136
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iput p2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->val$id:I
    iput-object p3, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->val$prov:Landroid/content/ComponentName;
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/IcsRoot;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->val$id:I
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->val$prov:Landroid/content/ComponentName;
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell;->bindWidget(Landroid/content/Context;ILandroid/content/ComponentName;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 140
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    new-instance v2, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;-><init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;Z)V
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->runOnUiThread(Ljava/lang/Runnable;)V
  .line 150
    return-void
  :L1
  .line 139
    const/4 v0, 0
    goto :L0
.end method
