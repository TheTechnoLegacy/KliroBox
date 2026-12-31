.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
.super Landroid/widget/FrameLayout;
.source "KeyguardBottomAreaView.java"

.field private camera:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;

.field private lock:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;

.field private phone:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 13
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private none()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 4
  .prologue
  .line 14
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getContext()Landroid/content/Context;
    move-result-object v1
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method public getCameraPreview()Landroid/view/View;
  .registers 2
  .prologue
  .line 19
    const/4 v0, 0
    return-object v0
.end method

.method public getCameraView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 2
  .prologue
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->camera:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->none()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->camera:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->camera:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    return-object v0
.end method

.method public getIndicationView()Landroid/view/View;
  .registers 1
  .prologue
  .line 19
    return-object p0
.end method

.method public getLockIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->lock:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->none()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->lock:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->lock:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    return-object v0
.end method

.method public getPhonePreview()Landroid/view/View;
  .registers 2
  .prologue
  .line 19
    const/4 v0, 0
    return-object v0
.end method

.method public getPhoneView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 2
  .prologue
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->phone:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->none()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->phone:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->phone:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    return-object v0
.end method

.method public launchPhone()V
  .registers 1
  .prologue
  .line 20
    return-void
.end method

.method public startFinishDozeAnimation()V
  .registers 1
  .prologue
  .line 20
    return-void
.end method
