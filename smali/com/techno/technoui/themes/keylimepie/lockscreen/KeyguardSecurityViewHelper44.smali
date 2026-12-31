.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44;
.super Ljava/lang/Object;
.source "KeyguardSecurityViewHelper44.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static hideBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .registers 9
  .prologue
    const/high16 v2, 0x3f800000
    const/4 v4, 0
  .line 71
    if-eqz p0, :L0
  .line 72
    invoke-interface { p0, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;->hideBouncer(I)V
  :L0
  .line 74
    if-eqz p1, :L1
  .line 75
    invoke-virtual { p1, v4 }, Landroid/view/View;->setVisibility(I)V
  .line 76
    if-lez p3, :L3
  .line 77
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    aput v2, v1, v4
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 78
    int-to-long v2, p3
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 79
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L1
  .line 84
    if-eqz p2, :L2
  .line 85
    if-lez p3, :L4
  .line 86
    const-string v0, "alpha"
    const/4 v1, 2
    new-array v1, v1, [I
    fill-array-data v1, :L5
    invoke-static { p2, v0, v1 }, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 87
    int-to-long v2, p3
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 88
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L2
  .line 93
    return-void
  :L3
  .line 81
    invoke-virtual { p1, v2 }, Landroid/view/View;->setAlpha(F)V
    goto :L1
  :L4
  .line 90
    invoke-virtual { p2, v4 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    goto :L2
  .line 86
  :L5
  .array-data 4
    0xff
    0x0
  .end array-data
.end method

.method public static showBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .registers 8
  .prologue
    const/4 v3, 0
  .line 32
    if-eqz p0, :L0
  .line 33
    invoke-interface { p0, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;->showBouncer(I)V
  :L0
  .line 35
    if-eqz p1, :L1
  .line 36
    if-lez p3, :L3
  .line 37
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput v3, v1, v2
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 38
    int-to-long v2, p3
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 39
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;
    invoke-direct { v1, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44$1;-><init>(Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 52
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L1
  .line 58
    if-eqz p2, :L2
  .line 59
    if-lez p3, :L4
  .line 60
    const-string v0, "alpha"
    const/4 v1, 2
    new-array v1, v1, [I
    fill-array-data v1, :L5
    invoke-static { p2, v0, v1 }, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 61
    int-to-long v2, p3
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 62
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L2
  .line 67
    return-void
  :L3
  .line 54
    invoke-virtual { p1, v3 }, Landroid/view/View;->setAlpha(F)V
  .line 55
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L1
  :L4
  .line 64
    const/16 v0, 255
    invoke-virtual { p2, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    goto :L2
  .line 60
  :L5
  .array-data 4
    0x0
    0xff
  .end array-data
.end method
