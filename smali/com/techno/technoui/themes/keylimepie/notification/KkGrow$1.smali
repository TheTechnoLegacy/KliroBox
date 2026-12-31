.class public Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KkGrow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->animateTo(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;

.field final synthetic val$a:Landroid/animation/ObjectAnimator;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Landroid/animation/ObjectAnimator;)V
  .registers 3
  .prologue
  .line 145
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;->val$a:Landroid/animation/ObjectAnimator;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->access$000(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;->val$a:Landroid/animation/ObjectAnimator;
    if-ne v0, v1, :L0
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->access$002(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->requestLayout()V
  :L0
  .line 152
    return-void
.end method
