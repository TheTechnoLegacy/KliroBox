.class public Lcom/techno/technoui/themes/common/quicksettings/QsUser$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsUser.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsUser;->refreshAll(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$app:Landroid/content/Context;

.method constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 106
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$5;->val$app:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L5 } :L4
  .catchall { :L6 .. :L7 } :L4
  .registers 5
  .prologue
  .line 108
    sget-object v2, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    monitor-enter v2
  :L0
  .line 109
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L1
    if-ltz v1, :L6
  .line 110
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 111
    if-nez v0, :L3
  .line 112
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->TILES:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L2
  .line 109
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L1
  :L3
  .line 114
    iget-object v3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$5;->val$app:Landroid/content/Context;
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->show(Landroid/content/Context;Landroid/view/View;)V
    goto :L2
  :L4
  .line 117
    move-exception v0
    monitor-exit v2
  :L5
    throw v0
  :L6
    monitor-exit v2
  :L7
  .line 118
    return-void
.end method
