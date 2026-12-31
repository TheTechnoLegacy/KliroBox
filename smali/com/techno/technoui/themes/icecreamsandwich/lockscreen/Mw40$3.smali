.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "Mw40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
  .registers 2
  .prologue
  .line 122
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->invalidateGlobalRegion(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;)V
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->invalidate()V
  .line 126
    return-void
.end method
