.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->runPeekAnimation()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 145
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 150
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->mCancelled:Z
  .line 151
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$202(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->mCancelled:Z
    if-nez v0, :L0
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->postOnAnimation(Ljava/lang/Runnable;)V
  :L0
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$302(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)Z
  .line 165
    return-void
.end method
