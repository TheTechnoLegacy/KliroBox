.class public Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "LockWidgetsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->addItem(Landroid/appwidget/AppWidgetProviderInfo;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;

.field final synthetic val$info:Landroid/appwidget/AppWidgetProviderInfo;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;Landroid/appwidget/AppWidgetProviderInfo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 116
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iput-object p2, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;->val$info:Landroid/appwidget/AppWidgetProviderInfo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;->this$0:Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity$2;->val$info:Landroid/appwidget/AppWidgetProviderInfo;
    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/settings/interfaces/LockWidgetsActivity;->start(Landroid/content/ComponentName;)V
  .line 120
    return-void
.end method
