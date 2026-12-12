.class Lcom/techno/technoui/l51/L51Shade$4;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/l51/L51Card$Host;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Shade;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;)V
  .registers 2
  .prologue
  .line 324
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public close()V
  .registers 2
  .prologue
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->close()V
  .line 341
    return-void
.end method

.method public onDismissed(Lcom/techno/technoui/l51/L51Card;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 4
  :L0
  .prologue
  .line 328
    iget-object v0, p1, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L1
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L3
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Shade;->dismissAll:Landroid/view/View;
    if-ne v0, v1, :L3
  :L2
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->rebuild()V
  :L3
  .line 336
    return-void
  :L4
  .line 329
    move-exception v0
    goto :L1
.end method

.method public onHeightChanged(Lcom/techno/technoui/l51/L51Card;)V
  .registers 3
  .prologue
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->measureAndPlace()V
  .line 346
    return-void
.end method

.method public onSwipeState(Z)V
  .registers 3
  .prologue
  .line 350
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$4;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0, p1 }, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V
  .line 351
    return-void
.end method
