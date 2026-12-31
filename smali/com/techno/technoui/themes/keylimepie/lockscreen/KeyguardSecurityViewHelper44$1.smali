.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardSecurityViewHelper44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44;->showBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCanceled:Z

.field final synthetic val$ecaView:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 39
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;->val$ecaView:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 44
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;->mCanceled:Z
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;->val$ecaView:Landroid/view/View;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 46
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 49
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;->val$ecaView:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;->mCanceled:Z
    if-eqz v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 50
    return-void
  :L1
  .line 49
    const/4 v0, 4
    goto :L0
.end method
