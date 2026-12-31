.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WidgetPicker44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;

.field final synthetic val$r:Z

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 209
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->val$r:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 212
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->val$r:Z
    if-eqz v0, :L1
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    iget v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->val$id:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->added(I)V
  :L0
  .line 218
    return-void
  :L1
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->widgetHost:Landroid/appwidget/AppWidgetHost;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    iget v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->val$id:I
    invoke-virtual { v0, v1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    const-string v1, "Could not add the widget (needs root or permission)"
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    goto :L0
.end method
