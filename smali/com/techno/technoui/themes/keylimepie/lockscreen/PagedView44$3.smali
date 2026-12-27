.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->hideScrollingIndicator(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private cancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
  .registers 3
  .prologue
  .line 1970
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
  .line 1971
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;->cancelled:Z
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 1974
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;->cancelled:Z
  .line 1975
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 1978
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;->cancelled:Z
    if-nez v0, :L0
  .line 1979
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 1981
    return-void
.end method
