.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardAffordanceHelper51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)V
  .registers 2
  .prologue
  .line 72
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->onAnimationToSideEnded()V
  .line 76
    return-void
.end method
