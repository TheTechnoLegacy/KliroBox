.class public Lcom/techno/technoui/themes/lollipop/L51Heads$7;
.super Landroid/animation/AnimatorListenerAdapter;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/L51Heads;->close()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;

.field final synthetic val$r:Landroid/view/View;

.field final synthetic val$s:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 374
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->val$r:Landroid/view/View;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->val$s:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->val$r:Landroid/view/View;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->access$100(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/view/View;)V
  .line 378
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$7;->val$s:Landroid/view/View;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->access$100(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/view/View;)V
  .line 379
    return-void
.end method
