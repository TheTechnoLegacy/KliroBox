.class Lcom/techno/technoui/l51/L51Heads$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Heads;->hide(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Heads;

.field final synthetic val$r:Landroid/view/View;

.field final synthetic val$sc:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/l51/L51Heads;Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 253
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads$3;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iput-object p2, p0, Lcom/techno/technoui/l51/L51Heads$3;->val$r:Landroid/view/View;
    iput-object p3, p0, Lcom/techno/technoui/l51/L51Heads$3;->val$sc:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$3;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads$3;->val$r:Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Heads$3;->val$sc:Landroid/view/View;
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/l51/L51Heads;->kill(Landroid/view/View;Landroid/view/View;)V
  .line 257
    return-void
.end method
