.class public Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockWidgetsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;

.field final synthetic val$r:Z

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 140
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;->this$1:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;
    iput-boolean p2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;->val$r:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 143
    iget-boolean v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;->val$r:Z
    if-eqz v0, :L1
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;->this$1:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->afterBind()V
  :L0
  .line 148
    return-void
  :L1
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;->this$1:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3$1;->this$1:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;
    iget-object v1, v1, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$3;->val$prov:Landroid/content/ComponentName;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->askBind(Landroid/content/ComponentName;)V
    goto :L0
.end method
