.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$Callbacks;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 2
  .prologue
  .line 423
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private setSliderHandleAlpha(F)V
  .registers 4
  .prologue
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    const-string v1, "sliding_layout"
  .line 445
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
  .line 446
    if-eqz v0, :L0
  .line 447
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->setHandleAlpha(F)V
  :L0
  .line 449
    return-void
.end method

.method public onCameraLaunchedSuccessfully()V
  .registers 3
  .prologue
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getCurrentPage()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->isCameraPage(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->scrollLeft()V
  :L0
  .line 434
    const/high16 v0, 0x3f800000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->setSliderHandleAlpha(F)V
  .line 435
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mShowSecurityWhenReturn:Z
  .line 436
    return-void
.end method

.method public onCameraLaunchedUnsuccessfully()V
  .registers 2
  .prologue
  .line 440
    const/high16 v0, 0x3f800000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->setSliderHandleAlpha(F)V
  .line 441
    return-void
.end method

.method public onLaunchingCamera()V
  .registers 2
  .prologue
  .line 426
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;->setSliderHandleAlpha(F)V
  .line 427
    return-void
.end method
