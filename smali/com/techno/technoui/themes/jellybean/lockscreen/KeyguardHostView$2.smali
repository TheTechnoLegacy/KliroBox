.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$Callbacks;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 2
  .prologue
  .line 285
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAddView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$300(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
    move-result v0
    if-nez v0, :L0
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setAddWidgetEnabled(Z)V
  :L0
  .line 301
    return-void
.end method

.method public onRemoveView(Landroid/view/View;Z)V
  .registers 5
  .prologue
  .line 305
    if-eqz p2, :L0
  .line 306
    check-cast p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->getContentAppWidgetId()I
    move-result v0
  .line 307
    if-eqz v0, :L0
    const/4 v1, -2
    if-eq v0, v1, :L0
  .line 309
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Landroid/appwidget/AppWidgetHost;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  :L0
  .line 312
    return-void
.end method

.method public onRemoveViewAnimationCompleted()V
  .registers 3
  .prologue
  .line 316
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$300(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
    move-result v0
    if-eqz v0, :L0
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setAddWidgetEnabled(Z)V
  :L0
  .line 319
    return-void
.end method

.method public onUserActivityTimeoutChanged()V
  .registers 2
  .prologue
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->onUserActivityTimeoutChanged()V
  .line 294
    return-void
.end method

.method public userActivity()V
  .registers 2
  .prologue
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->userActivity()V
  .line 289
    return-void
.end method
