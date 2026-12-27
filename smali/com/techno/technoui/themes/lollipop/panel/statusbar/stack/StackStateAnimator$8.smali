.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "StackStateAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startScaleAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;

.field final synthetic val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 3
  .prologue
  .line 673
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 676
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->access$1500()I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 677
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->access$1600()I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 678
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$8;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->access$1700()I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 679
    return-void
.end method
