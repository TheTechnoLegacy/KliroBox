.class public Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "GlowPadView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;

.method constructor <init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
  .registers 2
  .prologue
  .line 167
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
  .prologue
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->ping()V
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    const/4 v1, 0
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->access$100(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->access$200(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)F
    move-result v3
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->access$300(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;IFF)V
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->access$400(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
  .line 172
    return-void
.end method
