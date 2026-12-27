.class public Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42$3;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.source "WidgetPicker42.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;->showPicker()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;

.field final synthetic val$kg:Ljava/util/List;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 117
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    iput-object p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42$3;->val$kg:Ljava/util/List;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView",
      "<*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 119
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42$3;->val$kg:Ljava/util/List;
    invoke-interface { v0, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/WidgetPicker42;->addWidget(Landroid/appwidget/AppWidgetProviderInfo;)V
  .line 120
    return-void
.end method
