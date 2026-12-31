.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
.super Landroid/widget/LinearLayout;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
.source "KeyguardSelectorView44.java"

.field private final static ASSIST_ICON_METADATA_NAME:Ljava/lang/String; = "com.android.systemui.action_assist_icon"

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "SecuritySelectorView"

.field private final mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;

.field private mAnim:Landroid/animation/ObjectAnimator;

.field private mBouncerFrame:Landroid/graphics/drawable/Drawable;

.field private mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;

.field private mCameraDisabled:Z

.field private mFadeView:Landroid/view/View;

.field private mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;

.field mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mIsBouncing:Z

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;

.field private mSearchDisabled:Z

.field private mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 37
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    sput-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->DEBUG:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 147
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 148
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
  .line 151
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 53
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
  .line 96
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 109
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
  .line 152
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 153
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Landroid/content/Intent;
  .registers 2
  .prologue
  .line 36
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->assistIntent()Landroid/content/Intent;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Z
  .registers 2
  .prologue
  .line 36
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mIsBouncing:Z
    return v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Landroid/view/View;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mFadeView:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->updateTargets()V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    return-object v0
.end method

.method private assistIntent()Landroid/content/Intent;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 133
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.ASSIST"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v0, v2 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v1
  .line 135
    if-eqz v1, :L3
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-eqz v2, :L3
  .line 136
    new-instance v2, Landroid/content/ComponentName;
    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct { v2, v3, v1 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
  :L1
  .line 142
    return-object v0
  :L2
  .line 139
    move-exception v0
  :L3
  .line 142
    const/4 v0, 0
    goto :L1
.end method

.method private updateTargets()V
  .registers 8
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 182
  .line 183
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
  .line 184
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isSimLocked()Z
    move-result v4
  .line 185
    const-string v0, "ic_lockscreen_camera"
  .line 186
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->isTargetPresent(I)Z
    move-result v0
  .line 187
    const-string v3, "ic_action_assist_generic"
  .line 188
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->isTargetPresent(I)Z
    move-result v5
  .line 190
    if-eqz v4, :L0
  .line 191
    const-string v3, "SecuritySelectorView"
    const-string v6, "Camera disabled by Sim State"
    invoke-static { v3, v6 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 194
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->assistIntent()Landroid/content/Intent;
    move-result-object v3
    if-eqz v3, :L4
    move v3, v2
  :L1
  .line 195
    if-nez v4, :L5
    if-eqz v0, :L5
    move v0, v1
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mCameraDisabled:Z
  .line 197
    if-nez v4, :L6
    if-eqz v3, :L6
    if-eqz v5, :L6
  :L3
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mSearchDisabled:Z
  .line 199
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->updateResources()V
  .line 200
    return-void
  :L4
    move v3, v1
  .line 194
    goto :L1
  :L5
    move v0, v2
  .line 195
    goto :L2
  :L6
    move v1, v2
  .line 197
    goto :L3
.end method

.method doTransition(Landroid/view/View;F)V
  .registers 6
  .prologue
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mAnim:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L0
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mAnim:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 231
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput p2, v1, v2
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mAnim:Landroid/animation/ObjectAnimator;
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mAnim:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 233
    return-void
.end method

.method public getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    return-object v0
.end method

.method public hideBouncer(I)V
  .registers 5
  .prologue
  .line 277
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mIsBouncing:Z
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mFadeView:Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mBouncerFrame:Landroid/graphics/drawable/Drawable;
  .line 279
    invoke-static { v0, v1, v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44;->hideBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .line 280
    return-void
.end method

.method public isTargetPresent(I)Z
  .registers 4
  .prologue
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getTargetPosition(I)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 250
    const/4 v0, 0
    return v0
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 157
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onFinishInflate()V
  .line 158
    const-string v0, "glow_pad_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setOnTriggerListener(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;)V
  .line 160
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->updateTargets()V
  .line 162
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
  .line 163
    const-string v0, "keyguard_selector_view_frame"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 164
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mBouncerFrame:Landroid/graphics/drawable/Drawable;
  .line 165
    return-void
.end method

.method public onPause()V
  .registers 3
  .prologue
  .line 255
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 256
    return-void
.end method

.method public onResume(I)V
  .registers 4
  .prologue
  .line 260
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 261
    return-void
.end method

.method public reset()V
  .registers 3
  .prologue
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->reset(Z)V
  .line 246
    return-void
.end method

.method public setCarrierArea(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 168
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mFadeView:Landroid/view/View;
  .line 169
    return-void
.end method

.method public setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  .registers 2
  .prologue
  .line 236
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .line 237
    return-void
.end method

.method public setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .registers 2
  .prologue
  .line 240
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 241
    return-void
.end method

.method public showBouncer(I)V
  .registers 5
  .prologue
  .line 270
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mIsBouncing:Z
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mFadeView:Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mBouncerFrame:Landroid/graphics/drawable/Drawable;
  .line 272
    invoke-static { v0, v1, v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44;->showBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .line 273
    return-void
.end method

.method public showUsabilityHint()V
  .registers 2
  .prologue
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->ping()V
  .line 178
    return-void
.end method

.method public updateResources()V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 204
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mSearchDisabled:Z
    if-nez v0, :L0
  .line 205
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->assistIntent()Landroid/content/Intent;
    move-result-object v0
  .line 206
    if-eqz v0, :L0
  .line 210
    invoke-virtual { v0 }, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v0
  .line 211
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    const-string v4, "com.android.systemui.action_assist_icon_google"
    const-string v5, "ic_action_assist_generic"
  .line 213
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v5
  .line 211
    invoke-virtual { v3, v0, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->replaceTargetDrawablesIfPresent(Landroid/content/ComponentName;Ljava/lang/String;I)Z
    move-result v3
  .line 215
    if-nez v3, :L0
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    const-string v4, "com.android.systemui.action_assist_icon"
    const-string v5, "ic_action_assist_generic"
  .line 217
    invoke-static { v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v5
  .line 215
    invoke-virtual { v3, v0, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->replaceTargetDrawablesIfPresent(Landroid/content/ComponentName;Ljava/lang/String;I)Z
    move-result v3
    if-nez v3, :L0
  .line 218
    const-string v3, "SecuritySelectorView"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Couldn't grab icon from package "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v3, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 223
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    const-string v0, "ic_lockscreen_camera"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mCameraDisabled:Z
    if-nez v0, :L3
    move v0, v1
  :L1
    invoke-virtual { v3, v4, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setEnableTarget(IZ)V
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mGlowPadView:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    const-string v3, "ic_action_assist_generic"
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v3
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->mSearchDisabled:Z
    if-nez v4, :L4
  :L2
    invoke-virtual { v0, v3, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setEnableTarget(IZ)V
  .line 225
    return-void
  :L3
    move v0, v2
  .line 223
    goto :L1
  :L4
    move v1, v2
  .line 224
    goto :L2
.end method
