.class public Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "LockWidgetsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->fill()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;

.field final synthetic val$id:Ljava/lang/Integer;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;Ljava/lang/Integer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 73
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iput-object p2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->val$id:Ljava/lang/Integer;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->host:Landroid/appwidget/AppWidgetHost;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->val$id:Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->ids(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 78
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->val$id:Ljava/lang/Integer;
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 79
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->save(Landroid/content/Context;Ljava/util/List;)V
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$1;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->fill()V
  .line 81
    return-void
.end method
