.class public Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "JbExpander.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/notification/JbExpander;->setGlow(F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;

.field final synthetic val$b:Landroid/view/View;

.field final synthetic val$show:Z

.field final synthetic val$t:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/notification/JbExpander;ZLandroid/view/View;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 189
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->this$0:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->val$show:Z
    iput-object p3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->val$t:Landroid/view/View;
    iput-object p4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->val$b:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 4
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->this$0:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbExpander;->access$002(Lcom/techno/technoui/themes/jellybean/notification/JbExpander;Z)Z
  .line 191
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->val$show:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->val$t:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander$1;->val$b:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 192
    return-void
.end method
