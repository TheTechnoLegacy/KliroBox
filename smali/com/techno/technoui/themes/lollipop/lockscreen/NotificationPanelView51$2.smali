.class public Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationPanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->startHighlightIconAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;

.field final synthetic val$icon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 338
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;->val$icon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 9
  .prologue
  .line 341
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;->val$icon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/high16 v2, 0x3f000000
    const/4 v3, 1
    const-wide/16 v4, 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
  .line 343
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;)Landroid/view/animation/Interpolator;
    move-result-object v6
    const/4 v7, 0
  .line 341
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 344
    return-void
.end method
