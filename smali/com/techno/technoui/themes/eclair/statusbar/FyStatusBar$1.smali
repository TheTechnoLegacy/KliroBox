.class Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$1;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Animation$AnimationListener;
.source "FyStatusBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickingDone(Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)V
  .registers 2
  .prologue
  .line 313
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
  .registers 4
  .prologue
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$002(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Z)Z
  .line 321
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
  .registers 2
  .prologue
  .line 325
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
  .registers 2
  .prologue
  .line 316
    return-void
.end method
