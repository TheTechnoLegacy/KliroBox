.class public Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$1;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Animation$AnimationListener;
.source "Slide22.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)V
  .registers 2
  .prologue
  .line 90
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$1;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
  .registers 3
  .prologue
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$1;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->access$000(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)V
  .line 101
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
  .registers 2
  .prologue
  .line 97
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
  .registers 2
  .prologue
  .line 93
    return-void
.end method
