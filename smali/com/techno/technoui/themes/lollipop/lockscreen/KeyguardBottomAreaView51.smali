.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
.super Landroid/widget/FrameLayout;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardBottomAreaView51.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;,
    Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;
  }
.end annotation

.field private final static INSECURE_CAMERA_INTENT:Landroid/content/Intent;

.field private final static PHONE_INTENT:Landroid/content/Intent;

.field private final static SECURE_CAMERA_INTENT:Landroid/content/Intent;

.field private mActivityStarter:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;

.field private mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field private mCameraPreview:Landroid/view/View;

.field private mIndicationController:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;

.field private mIndicationText:Landroid/widget/TextView;

.field private mLastUnlockIconRes:I

.field private final mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mLockIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field private mPhoneImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field private mPhonePreview:Landroid/view/View;

.field private mPreviewContainer:Landroid/view/ViewGroup;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 50
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA_SECURE"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v1, 0x800000
  .line 52
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->SECURE_CAMERA_INTENT:Landroid/content/Intent;
  .line 53
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->INSECURE_CAMERA_INTENT:Landroid/content/Intent;
  .line 55
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.DIAL"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->PHONE_INTENT:Landroid/content/Intent;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 73
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 74
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 77
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 78
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 81
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 70
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLastUnlockIconRes:I
  .line 82
    const v0, 17563662
  .line 83
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 84
    return-void
.end method

.method private getCameraIntent()Landroid/content/Intent;
  .registers 2
  .prologue
  .line 124
    sget-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->INSECURE_CAMERA_INTENT:Landroid/content/Intent;
    return-object v0
.end method

.method private isPhoneVisible()Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 145
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 146
    const-string v2, "android.hardware.telephony"
    invoke-virtual { v1, v2 }, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L0
    sget-object v2, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->PHONE_INTENT:Landroid/content/Intent;
  .line 147
    invoke-virtual { v1, v2, v0 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v1
    if-eqz v1, :L0
    const/4 v0, 1
  :L0
  .line 146
    return v0
.end method

.method private updateCameraVisibility()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    if-nez v0, :L1
  :L0
  .line 137
    return-void
  :L1
  .line 132
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getCameraIntent()Landroid/content/Intent;
    move-result-object v2
    const/high16 v3, 0x10000
    invoke-virtual { v0, v2, v3 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v0
  .line 134
    if-eqz v0, :L4
  .line 135
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "config_keyguardShowCameraAffordance"
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->bool(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L4
    const/4 v0, 1
  :L2
  .line 136
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    if-eqz v0, :L5
  :L3
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setVisibility(I)V
    goto :L0
  :L4
    move v0, v1
  .line 135
    goto :L2
  :L5
  .line 136
    const/16 v1, 8
    goto :L3
.end method

.method private updateLockIcon()V
  .registers 6
  .prologue
  .line 187
    const-string v0, "ic_lock_open_24dp"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->drawable(Ljava/lang/String;)I
    move-result v2
  .line 188
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLastUnlockIconRes:I
    if-eq v0, v2, :L2
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 190
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v3, "keyguard_affordance_icon_height"
  .line 191
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v3
  .line 190
    invoke-virtual { v1, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v3
  .line 192
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v4, "keyguard_affordance_icon_width"
  .line 193
    invoke-static { v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v4
  .line 192
    invoke-virtual { v1, v4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 194
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    if-ne v1, v3, :L0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    if-eq v1, v4, :L1
  :L0
  .line 195
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;
    invoke-direct { v1, v0, v4, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$IntrinsicSizeDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V
    move-object v0, v1
  :L1
  .line 197
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLockIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 198
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLastUnlockIconRes:I
  :L2
  .line 200
    return-void
.end method

.method private updatePhoneVisibility()V
  .registers 3
  .prologue
  .line 140
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->isPhoneVisible()Z
    move-result v0
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPhoneImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    if-eqz v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setVisibility(I)V
  .line 142
    return-void
  :L1
  .line 141
    const/16 v0, 8
    goto :L0
.end method

.method public getCameraPreview()Landroid/view/View;
  .registers 2
  .prologue
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraPreview:Landroid/view/View;
    return-object v0
.end method

.method public getCameraView()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .registers 2
  .prologue
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    return-object v0
.end method

.method public getIndicationView()Landroid/view/View;
  .registers 2
  .prologue
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mIndicationText:Landroid/widget/TextView;
    return-object v0
.end method

.method public getLockIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .registers 2
  .prologue
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLockIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    return-object v0
.end method

.method public getPhonePreview()Landroid/view/View;
  .registers 2
  .prologue
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPhonePreview:Landroid/view/View;
    return-object v0
.end method

.method public getPhoneView()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .registers 2
  .prologue
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPhoneImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    return-object v0
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 228
    const/4 v0, 0
    return v0
.end method

.method public launchCamera()V
  .registers 4
  .prologue
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mActivityStarter:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getCameraIntent()Landroid/content/Intent;
    move-result-object v1
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;->startActivity(Landroid/content/Intent;Z)V
  .line 161
    return-void
.end method

.method public launchPhone()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  .prologue
    const/4 v2, 0
  :L0
  .line 165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "telecom"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telecom/TelecomManager;
  .line 166
    invoke-virtual { v0 }, Landroid/telecom/TelecomManager;->isInCall()Z
    move-result v1
    if-eqz v1, :L3
  .line 167
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/telecom/TelecomManager;->showInCallScreen(Z)V
  :L1
  .line 174
    return-void
  :L2
  .line 170
    move-exception v0
  :L3
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mActivityStarter:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->PHONE_INTENT:Landroid/content/Intent;
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;->startActivity(Landroid/content/Intent;Z)V
    goto :L1
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    if-ne p1, v0, :L1
  .line 153
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->launchCamera()V
  :L0
  .line 157
    return-void
  :L1
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPhoneImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    if-ne p1, v0, :L0
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->launchPhone()V
    goto :L0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 5
  .prologue
  .line 106
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 107
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "keyguard_indication_margin_bottom"
  .line 108
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
  .line 107
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mIndicationText:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 110
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    if-eq v2, v1, :L0
  .line 111
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 112
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mIndicationText:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mIndicationText:Landroid/widget/TextView;
    const/4 v1, 2
    const/high16 v2, 0x41600000
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 117
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 88
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 89
    const-string v0, "preview_container"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPreviewContainer:Landroid/view/ViewGroup;
  .line 90
    const-string v0, "camera_button"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .line 91
    const-string v0, "phone_button"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPhoneImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .line 92
    const-string v0, "lock_icon"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLockIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .line 93
    const-string v0, "keyguard_indication_text"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mIndicationText:Landroid/widget/TextView;
  .line 94
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->updateCameraVisibility()V
  .line 95
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->updatePhoneVisibility()V
  .line 96
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->updateLockIcon()V
  .line 97
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->setClipChildren(Z)V
  .line 98
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->setClipToPadding(Z)V
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mLockIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mCameraImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mPhoneImageView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 102
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 178
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V
  .line 179
    if-ne p1, p0, :L0
    if-nez p2, :L0
  .line 180
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->updateLockIcon()V
  .line 181
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->updateCameraVisibility()V
  :L0
  .line 183
    return-void
.end method

.method public setActivityStarter(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;)V
  .registers 2
  .prologue
  .line 120
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mActivityStarter:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51$ActivityStarter51;
  .line 121
    return-void
.end method

.method public setKeyguardIndicationController(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;)V
  .registers 2
  .prologue
  .line 233
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->mIndicationController:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationController51;
  .line 234
    return-void
.end method
