.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "WidgetPicker44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->showPicker()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator",
    "<",
    "Landroid/appwidget/AppWidgetProviderInfo;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;

.field final synthetic val$col:Ljava/text/Collator;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;Ljava/text/Collator;Landroid/content/pm/PackageManager;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 69
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->val$col:Ljava/text/Collator;
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->val$pm:Landroid/content/pm/PackageManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Landroid/appwidget/AppWidgetProviderInfo;Landroid/appwidget/AppWidgetProviderInfo;)I
  .registers 7
  .prologue
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->val$col:Ljava/text/Collator;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v1, p1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->lab(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/PackageManager;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->val$pm:Landroid/content/pm/PackageManager;
    invoke-virtual { v2, p2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44;->lab(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/PackageManager;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 69
    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;
    check-cast p2, Landroid/appwidget/AppWidgetProviderInfo;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/WidgetPicker44$1;->compare(Landroid/appwidget/AppWidgetProviderInfo;Landroid/appwidget/AppWidgetProviderInfo;)I
    move-result v0
    return v0
.end method
