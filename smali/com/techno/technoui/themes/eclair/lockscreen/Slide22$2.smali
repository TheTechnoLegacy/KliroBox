.class public Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Animation$AnimationListener;
.source "Slide22.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->startAnimating(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;

.field final synthetic val$dx:I

.field final synthetic val$dy:I

.field final synthetic val$holdAfter:Z

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;ZII)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 687
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$holdAfter:Z
    iput p3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$dx:I
    iput p4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$dy:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
  .registers 7
  .prologue
  .line 690
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$holdAfter:Z
    if-eqz v0, :L1
  .line 691
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$dx:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$dx:I
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$dy:I
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->val$dy:I
    int-to-float v4, v4
    invoke-direct { v0, v1, v2, v3, v4 }, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V
  .line 692
    const-wide/16 v2, 1000
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 693
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    const/4 v2, 0
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->access$202(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;Z)Z
  :L0
  .line 699
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->access$400(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)Landroid/view/animation/Animation$AnimationListener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V
  .line 702
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->access$500(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    move-result-object v1
    invoke-virtual { v1, v0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->startAnimation(Landroid/view/animation/Animation;Landroid/view/animation/Animation;)V
  .line 703
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->access$600(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    move-result-object v1
    invoke-virtual { v1, v0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->startAnimation(Landroid/view/animation/Animation;Landroid/view/animation/Animation;)V
  .line 704
    return-void
  :L1
  .line 695
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/high16 v1, 0x3f000000
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 696
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 697
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->access$300(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)V
    goto :L0
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
  .registers 2
  .prologue
  .line 708
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
  .registers 2
  .prologue
  .line 712
    return-void
.end method
