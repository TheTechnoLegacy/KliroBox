.class Lcom/techno/technoui/l51/L51Heads$4;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/l51/L51Card$Host;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Heads;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Heads;

.method constructor <init>(Lcom/techno/technoui/l51/L51Heads;)V
  .registers 2
  .prologue
  .line 288
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public close()V
  .registers 3
  .prologue
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  .line 305
    return-void
.end method

.method public onDismissed(Lcom/techno/technoui/l51/L51Card;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 293
    iget-object v0, p1, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v0
    if-eqz v0, :L1
  .line 294
    iget-object v0, p1, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L1
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
  .line 300
    return-void
  :L2
  .line 296
    move-exception v0
    goto :L1
.end method

.method public onHeightChanged(Lcom/techno/technoui/l51/L51Card;)V
  .registers 3
  .prologue
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    if-eqz v0, :L0
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Heads$Root;->requestLayout()V
  :L0
  .line 312
    return-void
.end method

.method public onSwipeState(Z)V
  .registers 3
  .prologue
  .line 316
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    if-eqz v0, :L0
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$4;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Heads;->root:Lcom/techno/technoui/l51/L51Heads$Root;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/l51/L51Heads$Root;->requestDisallowInterceptTouchEvent(Z)V
  :L0
  .line 319
    return-void
.end method
