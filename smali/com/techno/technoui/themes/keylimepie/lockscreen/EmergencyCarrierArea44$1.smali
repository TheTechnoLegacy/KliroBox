.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "EmergencyCarrierArea44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;)V
  .registers 2
  .prologue
  .line 47
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 50
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L3
  :L0
  .line 58
    const/4 v0, 0
    return v0
  :L1
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    goto :L0
  :L2
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyCarrierArea44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    goto :L0
  .line 50
  :L3
  .packed-switch 0
    :L1
    :L2
  .end packed-switch
.end method
