.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationContentView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->runSwitchAnimation(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;

.field final synthetic val$showContractedChild:Z

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 226
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->val$showContractedChild:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v2, 4
    const/4 v3, 0
    const/4 v1, 0
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1, v3 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1, v3 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, v1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setLayerType(ILandroid/graphics/Paint;)V
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)Landroid/view/View;
    move-result-object v3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->val$showContractedChild:Z
    if-eqz v0, :L2
    move v0, v1
  :L0
    invoke-virtual { v3, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)Landroid/view/View;
    move-result-object v0
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView$2;->val$showContractedChild:Z
    if-eqz v3, :L3
  :L1
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 238
    return-void
  :L2
    move v0, v2
  .line 234
    goto :L0
  :L3
    move v2, v1
  .line 237
    goto :L1
.end method
