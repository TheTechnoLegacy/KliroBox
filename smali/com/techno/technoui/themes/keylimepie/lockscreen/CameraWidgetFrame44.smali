.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
.implements Landroid/view/View$OnClickListener;
.source "CameraWidgetFrame44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static RECOVERY_DELAY:I = 1000

.field private final static TAG:Ljava/lang/String;

.field private final static WIDGET_ANIMATION_DURATION:I = 250

.field private final static WIDGET_WAIT_DURATION:I = 650

.field private mActive:Z

.field private final mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;

.field private final mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private final mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;

.field private mDown:Z

.field private mFullscreenPreview:Landroid/view/View;

.field private final mHandler:Landroid/os/Handler;

.field private mLaunchCameraStart:J

.field private final mPostTransitionToCameraEndAction:Ljava/lang/Runnable;

.field private mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;

.field private final mRecoverRunnable:Ljava/lang/Runnable;

.field private final mRenderRunnable:Ljava/lang/Runnable;

.field private final mRenderedSize:Landroid/graphics/Point;

.field private final mSecureCameraActivityStartedRunnable:Ljava/lang/Runnable;

.field private final mTmpLoc:[I

.field private final mTmpRect:Landroid/graphics/Rect;

.field private final mTransitionToCameraEndAction:Ljava/lang/Runnable;

.field private final mTransitionToCameraRunnable:Ljava/lang/Runnable;

.field private mTransitioning:Z

.field private final mWidgetInfo:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;

.field private final mWindowManager:Landroid/view/WindowManager;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 40
    const-class v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
  .line 41
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    sput-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;Landroid/view/View;)V
  .registers 9
  .prologue
  .line 141
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;-><init>(Landroid/content/Context;)V
  .line 52
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
  .line 57
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRenderedSize:Landroid/graphics/Point;
  .line 58
    const/4 v0, 2
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpLoc:[I
  .line 59
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpRect:Landroid/graphics/Rect;
  .line 69
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitionToCameraRunnable:Ljava/lang/Runnable;
  .line 75
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitionToCameraEndAction:Ljava/lang/Runnable;
  .line 86
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPostTransitionToCameraEndAction:Ljava/lang/Runnable;
  .line 92
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRecoverRunnable:Ljava/lang/Runnable;
  .line 98
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRenderRunnable:Ljava/lang/Runnable;
  .line 104
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$6;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mSecureCameraActivityStartedRunnable:Ljava/lang/Runnable;
  .line 111
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$7;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$7;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 142
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
  .line 143
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
  .line 144
    iput-object p4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mWidgetInfo:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;
  .line 145
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mWindowManager:Landroid/view/WindowManager;
  .line 146
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 148
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v0, p5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->addView(Landroid/view/View;)V
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->addView(Landroid/view/View;)V
  .line 152
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 153
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 154
    invoke-virtual { v0, p0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 155
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->addView(Landroid/view/View;)V
  .line 157
    const-string v0, "keyguard_accessibility_camera"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 158
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "new CameraWidgetFrame44 instance "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->instanceId()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 159
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->transitionToCamera()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Z
  .registers 2
  .prologue
  .line 39
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
    return v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->render()V
    return-void
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->onSecureCameraActivityStarted()V
    return-void
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;Z)V
  .registers 2
  .prologue
  .line 39
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->onKeyguardVisibilityChanged(Z)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)J
  .registers 3
  .prologue
  .line 39
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mLaunchCameraStart:J
    return-wide v0
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;J)J
  .registers 4
  .prologue
  .line 39
    iput-wide p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mLaunchCameraStart:J
    return-wide p1
.end method

.method static synthetic access$400()Z
  .registers 1
  .prologue
  .line 39
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    return v0
.end method

.method static synthetic access$500()Ljava/lang/String;
  .registers 1
  .prologue
  .line 39
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mSecureCameraActivityStartedRunnable:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    return-object v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitionToCameraEndAction:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->recover()V
    return-void
.end method

.method private cancelTransitionToCamera()V
  .registers 5
  .prologue
  .line 382
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "cancelTransitionToCamera at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitionToCameraRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 384
    return-void
.end method

.method public static create(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
  .registers 9
  .prologue
    const/4 v0, 0
  .line 163
    if-eqz p0, :L0
    if-eqz p1, :L0
    if-nez p2, :L1
  :L0
  .line 173
    return-object v0
  :L1
  .line 166
    invoke-virtual { p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getCameraWidgetInfo()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;
    move-result-object v4
  .line 167
    if-eqz v4, :L0
  .line 169
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getPreviewWidget(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;)Landroid/view/View;
    move-result-object v5
  .line 170
    if-eqz v5, :L0
  .line 173
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;Landroid/view/View;)V
    goto :L0
.end method

.method private enableWindowExitAnimation(Z)V
  .registers 2
  .prologue
  .line 424
    return-void
.end method

.method private static getPreviewWidget(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;)Landroid/view/View;
  .registers 3
  .prologue
  .line 177
    iget v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;->layoutId:I
    if-lez v0, :L1
  .line 178
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->inflateWidgetView(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;)Landroid/view/View;
    move-result-object v0
  :L0
  .line 177
    return-object v0
  :L1
  .line 179
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->inflateGenericWidgetView(Landroid/content/Context;)Landroid/view/View;
    move-result-object v0
    goto :L0
.end method

.method private static inflateGenericWidgetView(Landroid/content/Context;)Landroid/view/View;
  .registers 4
  .prologue
    const/4 v2, 0
  .line 205
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v1, "inflateGenericWidgetView"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 206
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 207
    const-string v1, "ic_lockscreen_camera"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 208
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 209
    const/16 v1, 127
    invoke-static { v1, v2, v2, v2 }, Landroid/graphics/Color;->argb(IIII)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundColor(I)V
  .line 210
    return-object v0
.end method

.method private static inflateWidgetView(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;)Landroid/view/View;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L4
  .catch Ljava/lang/RuntimeException; { :L0 .. :L1 } :L5
  .registers 7
  .prologue
    const/4 v1, 0
  .line 183
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "inflateWidgetView: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;->contextPackage:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 187
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;->contextPackage:Ljava/lang/String;
    const/4 v2, 4
    invoke-virtual { p0, v0, v2 }, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 189
    const-string v0, "layout_inflater"
  .line 190
    invoke-virtual { v2, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/LayoutInflater;
  .line 191
    invoke-virtual { v0, v2 }, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 192
    iget v2, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;->layoutId:I
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v2, v3, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  :L1
    move-result-object v2
    move-object v0, v1
  :L2
  .line 198
    if-eqz v0, :L3
  .line 199
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v3, "Error creating camera widget view"
    invoke-static { v1, v3, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
  .line 201
    return-object v2
  :L4
  .line 193
    move-exception v0
    move-object v2, v1
  .line 197
    goto :L2
  :L5
  .line 195
    move-exception v0
    move-object v2, v1
  .line 196
    goto :L2
.end method

.method private instanceId()Ljava/lang/String;
  .registers 2
  .prologue
  .line 447
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private onCameraLaunched()V
  .registers 2
  .prologue
  .line 387
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;->onCameraLaunchedSuccessfully()V
  .line 388
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->reset()V
  .line 389
    return-void
.end method

.method private onKeyguardVisibilityChanged(Z)V
  .registers 10
  .prologue
    const-wide/16 v6, 0
    const/4 v5, 0
  .line 427
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "onKeyguardVisibilityChanged "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 428
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 427
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 429
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
    if-eqz v0, :L2
    if-nez p1, :L2
  .line 430
    iput-boolean v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRecoverRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 432
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mLaunchCameraStart:J
    cmp-long v0, v0, v6
    if-lez v0, :L2
  .line 433
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mLaunchCameraStart:J
    sub-long/2addr v0, v2
  .line 434
    sget-boolean v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v2, :L1
    sget-object v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v3, "Camera took %sms to launch"
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    aput-object v0, v4, v5
    invoke-static { v3, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 435
    iput-wide v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mLaunchCameraStart:J
  .line 436
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->onCameraLaunched()V
  :L2
  .line 439
    return-void
.end method

.method private onSecureCameraActivityStarted()V
  .registers 5
  .prologue
  .line 442
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "onSecureCameraActivityStarted at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 443
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRecoverRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 1000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 444
    return-void
.end method

.method private recover()V
  .registers 5
  .prologue
  .line 298
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "recovering at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;->onCameraLaunchedUnsuccessfully()V
  .line 300
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->reset()V
  .line 301
    return-void
.end method

.method private render()V
  .registers 12
  .prologue
    const/4 v10, 2
    const/4 v9, 1
    const/4 v8, 0
    const/4 v1, 0
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getRootView()Landroid/view/View;
    move-result-object v0
  .line 215
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v3
  .line 216
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v4
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRenderedSize:Landroid/graphics/Point;
    iget v0, v0, Landroid/graphics/Point;->x:I
    if-ne v0, v3, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRenderedSize:Landroid/graphics/Point;
    iget v0, v0, Landroid/graphics/Point;->y:I
    if-ne v0, v4, :L1
  .line 218
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v1, "Already rendered at size=%sx%s"
    new-array v2, v10, [Ljava/lang/Object;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v8
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v9
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 252
    return-void
  :L1
  .line 221
    if-eqz v3, :L0
    if-eqz v4, :L0
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    iput v3, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->width:I
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    iput v4, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->height:I
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->requestLayout()V
  .line 229
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v0, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getPaddingRight()I
    move-result v2
    sub-int/2addr v0, v2
  .line 230
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getPaddingTop()I
    move-result v5
    sub-int/2addr v2, v5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getPaddingBottom()I
    move-result v5
    sub-int v5, v2, v5
  .line 232
    int-to-float v2, v0
    int-to-float v6, v3
    div-float/2addr v2, v6
  .line 233
    int-to-float v6, v5
    int-to-float v7, v4
    div-float/2addr v6, v7
  .line 234
    invoke-static { v2, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v6
  .line 236
    int-to-float v2, v3
    mul-float/2addr v2, v6
    float-to-int v2, v2
  .line 237
    int-to-float v7, v4
    mul-float/2addr v7, v6
    float-to-int v7, v7
  .line 239
    if-ge v2, v0, :L4
    sub-int/2addr v0, v2
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    move v2, v0
  :L2
  .line 240
    if-ge v7, v5, :L5
    sub-int v0, v5, v7
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
  :L3
  .line 242
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v5, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setPivotX(F)V
  .line 243
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v5, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setPivotY(F)V
  .line 244
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v1, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setScaleX(F)V
  .line 245
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v1, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setScaleY(F)V
  .line 246
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setTranslationX(F)V
  .line 247
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setTranslationY(F)V
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRenderedSize:Landroid/graphics/Point;
    invoke-virtual { v0, v3, v4 }, Landroid/graphics/Point;->set(II)V
  .line 250
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v1, "Rendered camera widget size=%sx%s instance=%s"
    const/4 v2, 3
    new-array v2, v2, [Ljava/lang/Object;
  .line 251
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v8
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v9
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->instanceId()Ljava/lang/String;
    move-result-object v3
    aput-object v3, v2, v10
  .line 250
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto/16 :L0
  :L4
    move v2, v1
  .line 239
    goto :L2
  :L5
    move v0, v1
  .line 240
    goto :L3
.end method

.method private rescheduleTransitionToCamera()V
  .registers 5
  .prologue
  .line 376
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "rescheduleTransitionToCamera at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitionToCameraRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 378
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitionToCameraRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 650
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 379
    return-void
.end method

.method private reset()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 392
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "reset at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 393
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mLaunchCameraStart:J
  .line 394
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
  .line 395
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mDown:Z
  .line 396
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->cancelTransitionToCamera()V
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRecoverRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setVisibility(I)V
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    if-eqz v0, :L1
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
  .line 403
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->enableWindowExitAnimation(Z)V
  .line 404
    return-void
.end method

.method private transitionToCamera()V
  .registers 10
  .prologue
    const/4 v2, 1
    const/high16 v8, 0x40000000
    const/high16 v7, 0x3f800000
    const/4 v6, 0
    const/4 v5, 0
  .line 255
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mDown:Z
    if-eqz v0, :L1
  :L0
  .line 295
    return-void
  :L1
  .line 257
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
  .line 259
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->enableWindowExitAnimation(Z)V
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpLoc:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->getLocationInWindow([I)V
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->getScaleY()F
    move-result v1
    mul-float/2addr v1, v0
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpLoc:[I
    aget v0, v0, v2
    int-to-float v0, v0
    div-float v2, v1, v8
    add-float/2addr v2, v0
  .line 265
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getRootView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 266
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    if-nez v3, :L2
  .line 267
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getContext()Landroid/content/Context;
    move-result-object v3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mWidgetInfo:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;
    invoke-static { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getPreviewWidget(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;)Landroid/view/View;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
  .line 268
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v3, v5 }, Landroid/view/View;->setClickable(Z)V
  .line 269
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L2
  .line 272
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    int-to-float v0, v0
  .line 274
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    int-to-float v3, v3
    div-float v4, v0, v8
    add-float/2addr v3, v4
  .line 276
    div-float v0, v1, v0
  .line 277
    sub-float v1, v2, v3
  .line 278
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->getScaleX()F
    move-result v2
  .line 280
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPreview:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;
    const/16 v4, 8
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$FixedSizeFrameLayout;->setVisibility(I)V
  .line 281
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v3, v5 }, Landroid/view/View;->setVisibility(I)V
  .line 282
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v3, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 283
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v1, v2 }, Landroid/view/View;->setScaleX(F)V
  .line 284
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setScaleY(F)V
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mFullscreenPreview:Landroid/view/View;
  .line 286
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 287
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 288
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 289
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 290
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
  .line 291
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mPostTransitionToCameraEndAction:Ljava/lang/Runnable;
  .line 292
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 293
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;->onLaunchingCamera()V
    goto/16 :L0
.end method

.method public onActive(Z)V
  .registers 3
  .prologue
  .line 330
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mActive:Z
  .line 331
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mActive:Z
    if-eqz v0, :L1
  .line 332
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->rescheduleTransitionToCamera()V
  :L0
  .line 336
    return-void
  :L1
  .line 334
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->reset()V
    goto :L0
.end method

.method public onBouncerShowing(Z)V
  .registers 4
  .prologue
  .line 416
    if-eqz p1, :L0
  .line 417
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRecoverRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L0
  .line 420
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 310
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v1, "clicked"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 311
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
    if-eqz v0, :L2
  :L1
  .line 316
    return-void
  :L2
  .line 312
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mActive:Z
    if-eqz v0, :L1
  .line 313
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->cancelTransitionToCamera()V
  .line 314
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->transitionToCamera()V
    goto :L1
.end method

.method protected onDetachedFromWindow()V
  .registers 5
  .prologue
  .line 320
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "onDetachedFromWindow: instance "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->instanceId()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 321
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 320
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 322
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onDetachedFromWindow()V
  .line 323
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 324
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->cancelTransitionToCamera()V
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRecoverRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 326
    return-void
.end method

.method public onScreenTurnedOff()V
  .registers 3
  .prologue
  .line 371
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v1, "onScreenTurnedOff"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 372
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->reset()V
  .line 373
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 11
  .prologue
  .line 408
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v1, "onSizeChanged new=%sx%s old=%sx%s at %s"
    const/4 v2, 5
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0
  .line 409
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    const/4 v3, 1
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    const/4 v3, 2
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    const/4 v3, 3
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    const/4 v3, 4
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    aput-object v4, v2, v3
  .line 408
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 410
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mRenderRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 411
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onSizeChanged(IIII)V
  .line 412
    return-void
.end method

.method public onUserInteraction(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 340
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTransitioning:Z
    if-eqz v2, :L1
  .line 341
    sget-boolean v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v1, :L0
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v2, "onUserInteraction eaten: mTransitioning"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 358
    return v0
  :L1
  .line 345
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpLoc:[I
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getLocationOnScreen([I)V
  .line 346
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mTmpLoc:[I
    aget v2, v2, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->getHeight()I
    move-result v3
    add-int/2addr v2, v3
  .line 347
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    int-to-float v2, v2
    cmpl-float v2, v3, v2
    if-lez v2, :L2
  .line 348
    sget-boolean v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v1, :L0
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v2, "onUserInteraction eaten: below widget"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
  :L2
  .line 352
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
  .line 353
    if-eqz v2, :L3
    const/4 v3, 2
    if-ne v2, v3, :L6
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mDown:Z
  .line 354
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->mActive:Z
    if-eqz v0, :L4
  .line 355
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->rescheduleTransitionToCamera()V
  :L4
  .line 357
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L5
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    const-string v2, "onUserInteraction observed, not eaten"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L5
    move v0, v1
  .line 358
    goto :L0
  :L6
    move v0, v1
  .line 353
    goto :L3
.end method

.method public onWindowFocusChanged(Z)V
  .registers 6
  .prologue
  .line 363
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->onWindowFocusChanged(Z)V
  .line 364
    if-nez p1, :L1
  .line 365
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->DEBUG:Z
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "onFocusLost at "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 366
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->cancelTransitionToCamera()V
  :L1
  .line 368
    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .prologue
  .line 306
    return-void
.end method
