.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;
.super Ljava/lang/Thread;
.source "WidgetPicker44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->addWidget(Landroid/appwidget/AppWidgetProviderInfo;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;

.field final synthetic val$id:I

.field final synthetic val$info:Landroid/appwidget/AppWidgetProviderInfo;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;ILandroid/appwidget/AppWidgetProviderInfo;)V
  .registers 4
  .prologue
  .line 205
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->val$id:I
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->val$info:Landroid/appwidget/AppWidgetProviderInfo;
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/IcsRoot;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->c:Landroid/content/Context;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->val$id:I
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->val$info:Landroid/appwidget/AppWidgetProviderInfo;
    iget-object v2, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell;->bindWidget(Landroid/content/Context;ILandroid/content/ComponentName;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 209
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$4;Z)V
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->post(Ljava/lang/Runnable;)V
  .line 220
    return-void
  :L1
  .line 208
    const/4 v0, 0
    goto :L0
.end method
