.class public Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "L51Ripple.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)V
  .registers 2
  .prologue
  .line 162
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->access$000(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)Ljava/util/HashSet;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->access$000(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)Ljava/util/HashSet;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/HashSet;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->access$100(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)Z
    move-result v0
    if-nez v0, :L0
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;->this$0:Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->invalidateSelf()V
  :L0
  .line 169
    return-void
.end method
