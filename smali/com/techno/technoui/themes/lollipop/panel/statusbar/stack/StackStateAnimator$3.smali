.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "StackStateAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startInsetAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;

.field final synthetic val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 426
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$3;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 429
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$3;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setClipTopAmount(I)V
  .line 430
    return-void
.end method
