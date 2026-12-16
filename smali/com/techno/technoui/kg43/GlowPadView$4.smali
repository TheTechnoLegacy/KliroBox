.class Lcom/techno/technoui/kg43/GlowPadView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "GlowPadView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/kg43/GlowPadView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/kg43/GlowPadView;

.method constructor <init>(Lcom/techno/technoui/kg43/GlowPadView;)V
  .registers 2
  .prologue
  .line 182
    iput-object p1, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-static { v0 }, Lcom/techno/technoui/kg43/GlowPadView;->access$500(Lcom/techno/technoui/kg43/GlowPadView;)I
    move-result v0
    if-eqz v0, :L0
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    iget-object v1, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-static { v1 }, Lcom/techno/technoui/kg43/GlowPadView;->access$500(Lcom/techno/technoui/kg43/GlowPadView;)I
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/kg43/GlowPadView;->access$600(Lcom/techno/technoui/kg43/GlowPadView;I)V
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-static { v0, v2 }, Lcom/techno/technoui/kg43/GlowPadView;->access$502(Lcom/techno/technoui/kg43/GlowPadView;I)I
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-static { v0, v2, v2 }, Lcom/techno/technoui/kg43/GlowPadView;->access$700(Lcom/techno/technoui/kg43/GlowPadView;ZZ)V
  :L0
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/kg43/GlowPadView$4;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-static { v0, v2 }, Lcom/techno/technoui/kg43/GlowPadView;->access$802(Lcom/techno/technoui/kg43/GlowPadView;Z)Z
  .line 190
    return-void
.end method
