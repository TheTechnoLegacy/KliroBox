.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 2
  .prologue
  .line 286
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAddView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
    move-result v0
    if-nez v0, :L0
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setAddWidgetEnabled(Z)V
  :L0
  .line 302
    return-void
.end method

.method public onRemoveView(Landroid/view/View;Z)V
  .registers 5
  .prologue
  .line 306
    if-eqz p2, :L0
  .line 307
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContentAppWidgetId()I
    move-result v0
  .line 308
    if-eqz v0, :L0
    const/4 v1, -2
    if-eq v0, v1, :L0
  .line 310
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Landroid/appwidget/AppWidgetHost;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  :L0
  .line 313
    return-void
.end method

.method public onRemoveViewAnimationCompleted()V
  .registers 3
  .prologue
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
    move-result v0
    if-eqz v0, :L0
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setAddWidgetEnabled(Z)V
  :L0
  .line 320
    return-void
.end method

.method public onUserActivityTimeoutChanged()V
  .registers 2
  .prologue
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->onUserActivityTimeoutChanged()V
  .line 295
    return-void
.end method

.method public userActivity()V
  .registers 2
  .prologue
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->userActivity()V
  .line 290
    return-void
.end method
