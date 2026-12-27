.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$1;
.super Landroid/util/FloatProperty;
.source "SlidingChallengeLayout44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/util/FloatProperty",
    "<",
    "Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;",
    ">;"
  }
.end annotation

.method constructor <init>(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 135
    invoke-direct { p0, p1 }, Landroid/util/FloatProperty;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public get(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)Ljava/lang/Float;
  .registers 3
  .prologue
  .line 144
    iget v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAlpha:F
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .prologue
  .line 135
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$1;->get(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)Ljava/lang/Float;
    move-result-object v0
    return-object v0
.end method

.method public setValue(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;F)V
  .registers 3
  .prologue
  .line 138
    iput p2, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAlpha:F
  .line 139
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->invalidate()V
  .line 140
    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
  .registers 3
  .prologue
  .line 135
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$1;->setValue(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;F)V
    return-void
.end method
