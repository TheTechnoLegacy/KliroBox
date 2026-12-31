.class public Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Gp41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .registers 2
  .prologue
  .line 163
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
  .prologue
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->ping()V
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    const/4 v1, 0
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$100(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$200(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)F
    move-result v3
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$300(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;IFF)V
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$400(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .line 168
    return-void
.end method
