.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardMessageArea.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->hideMessage(IZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;)V
  .registers 2
  .prologue
  .line 246
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->update()V
  .line 250
    return-void
.end method
