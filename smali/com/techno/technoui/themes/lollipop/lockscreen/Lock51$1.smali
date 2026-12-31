.class public Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "Lock51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
  .registers 2
  .prologue
  .line 48
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 3
  .prologue
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getHeight()I
    move-result v0
    if-lez v0, :L0
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;Z)Z
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->setExpandedFraction(F)V
  :L0
  .line 55
    return-void
.end method
