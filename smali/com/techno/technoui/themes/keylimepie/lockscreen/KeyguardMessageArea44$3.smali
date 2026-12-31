.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardMessageArea44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->hideMessage(IZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;)V
  .registers 2
  .prologue
  .line 275
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->update()V
  .line 279
    return-void
.end method
