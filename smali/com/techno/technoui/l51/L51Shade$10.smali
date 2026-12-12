.class Lcom/techno/technoui/l51/L51Shade$10;
.super Landroid/animation/AnimatorListenerAdapter;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Shade;->animateTo(F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field cancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.field final synthetic val$to:F

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;F)V
  .registers 3
  .prologue
  .line 638
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$10;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iput p2, p0, Lcom/techno/technoui/l51/L51Shade$10;->val$to:F
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 643
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade$10;->cancelled:Z
  .line 644
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 648
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade$10;->cancelled:Z
    if-eqz v0, :L1
  :L0
  .line 655
    return-void
  :L1
  .line 651
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$10;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade$10;->val$to:F
    const/high16 v2, 0x3f800000
    cmpl-float v0, v0, v2
    if-ltz v0, :L3
    const/4 v0, 1
  :L2
    iput-boolean v0, v1, Lcom/techno/technoui/l51/L51Shade;->open:Z
  .line 652
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade$10;->val$to:F
    const/4 v1, 0
    cmpg-float v0, v0, v1
    if-gtz v0, :L0
  .line 653
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$10;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->detach()V
    goto :L0
  :L3
  .line 651
    const/4 v0, 0
    goto :L2
.end method
