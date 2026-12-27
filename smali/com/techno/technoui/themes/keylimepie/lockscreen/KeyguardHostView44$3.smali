.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 2
  .prologue
  .line 424
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private setSliderHandleAlpha(F)V
  .registers 4
  .prologue
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    const-string v1, "sliding_layout"
  .line 446
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 447
    if-eqz v0, :L0
  .line 448
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setHandleAlpha(F)V
  :L0
  .line 450
    return-void
.end method

.method public onCameraLaunchedSuccessfully()V
  .registers 3
  .prologue
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getCurrentPage()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isCameraPage(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->scrollLeft()V
  :L0
  .line 435
    const/high16 v0, 0x3f800000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->setSliderHandleAlpha(F)V
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mShowSecurityWhenReturn:Z
  .line 437
    return-void
.end method

.method public onCameraLaunchedUnsuccessfully()V
  .registers 2
  .prologue
  .line 441
    const/high16 v0, 0x3f800000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->setSliderHandleAlpha(F)V
  .line 442
    return-void
.end method

.method public onLaunchingCamera()V
  .registers 2
  .prologue
  .line 427
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;->setSliderHandleAlpha(F)V
  .line 428
    return-void
.end method
