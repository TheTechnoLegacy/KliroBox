.class public Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;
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
  .line 178
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$500(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)I
    move-result v0
    if-eqz v0, :L0
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$500(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)I
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$600(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;I)V
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$502(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;I)I
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v0, v2, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$700(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;ZZ)V
  :L0
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->access$802(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;Z)Z
  .line 186
    return-void
.end method
