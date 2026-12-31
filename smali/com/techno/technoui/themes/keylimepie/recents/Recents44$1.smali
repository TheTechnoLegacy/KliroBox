.class public Lcom/techno/technoui/themes/keylimepie/recents/Recents44$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "Recents44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/Recents44;-><init>(Landroid/accessibilityservice/AccessibilityService;Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/Recents44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/Recents44;)V
  .registers 2
  .prologue
  .line 35
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/Recents44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
  .line 37
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 38
    const/4 v1, 4
    if-eq v0, v1, :L0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/Recents44;
  .line 40
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/Recents44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    move-result-object v0
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->isInContentArea(II)Z
    move-result v0
    if-nez v0, :L2
  :L0
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/Recents44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->dismissAndGoHome()V
  .line 42
    const/4 v0, 1
  :L1
  .line 44
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
