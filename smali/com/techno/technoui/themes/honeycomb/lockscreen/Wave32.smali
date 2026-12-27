.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
.super Landroid/view/View;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "Wave32.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
  }
.end annotation

.field private final static DBG:Z = false

.field private final static DELAY_INCREMENT:J = 15L

.field private final static DELAY_INCREMENT2:J = 12L

.field private final static DURATION:J = 300L

.field private final static FINAL_DELAY:J = 200L

.field private final static FINAL_DURATION:J = 200L

.field private final static RESET_TIMEOUT:J = 3000L

.field private final static RING_DELAY:J = 1300L

.field private final static SHORT_DELAY:J = 100L

.field private final static STATE_ATTEMPTING:I = 3

.field private final static STATE_READY:I = 1

.field private final static STATE_RESET_LOCK:I = 0

.field private final static STATE_START_ATTEMPT:I = 2

.field private final static STATE_UNLOCK_ATTEMPT:I = 4

.field private final static STATE_UNLOCK_SUCCESS:I = 5

.field private final static TAG:Ljava/lang/String; = "Wave32"

.field private final static VIBRATE_LONG:J = 20L

.field private final static VIBRATE_SHORT:J = 20L

.field private final static WAVE_COUNT:I = 20

.field private final static WAVE_DELAY:J = 100L

.field private final static WAVE_DURATION:J = 2000L

.field private final mAddWaveAction:Ljava/lang/Runnable;

.field private mCurrentWave:I

.field private mDens:F

.field private mDrawables:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;",
      ">;"
    }
  .end annotation
.end field

.field private mFingerDown:Z

.field private mFinishWaves:Z

.field private mGrabbedState:I

.field private mLightWaves:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;",
      ">;"
    }
  .end annotation
.end field

.field private mLockCenterX:F

.field private mLockCenterY:F

.field private mLockState:I

.field private final mLockTimerActions:Ljava/lang/Runnable;

.field private mMouseX:F

.field private mMouseY:F

.field private mOnTriggerListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;

.field private mRingRadius:F

.field private mSnapRadius:I

.field private mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;

.field private mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;

.field private mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;

.field private mVibrator:Landroid/os/Vibrator;

.field private mWaveCount:I

.field private mWaveTimerDelay:J

.field private mWavesRunning:Z

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 94
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 95
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
  .prologue
    const/16 v4, 20
    const/high16 v3, 0x43360000
    const/4 v2, 0
  .line 98
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 68
    new-instance v0, Ljava/util/ArrayList;
    const/4 v1, 3
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDrawables:Ljava/util/ArrayList;
  .line 69
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, v4 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
  .line 70
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFingerDown:Z
  .line 71
    iput v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mRingRadius:F
  .line 72
    const/16 v0, 136
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mSnapRadius:I
  .line 73
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveCount:I
  .line 74
    const-wide/16 v0, 100
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
  .line 75
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mCurrentWave:I
  .line 83
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
  .line 84
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mGrabbedState:I
  .line 91
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDens:F
  .line 408
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockTimerActions:Ljava/lang/Runnable;
  .line 425
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mAddWaveAction:Ljava/lang/Runnable;
  .line 99
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDens:F
  .line 100
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDens:F
    mul-float/2addr v0, v3
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mRingRadius:F
  .line 101
    const/high16 v0, 0x43080000
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDens:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mSnapRadius:I
  .line 107
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->initDrawables()V
  .line 108
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    return v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;I)I
  .registers 2
  .prologue
  .line 39
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseX:F
    return v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)Z
  .registers 2
  .prologue
  .line 39
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFinishWaves:Z
    return v0
.end method

.method static synthetic access$1102(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;Z)Z
  .registers 2
  .prologue
  .line 39
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWavesRunning:Z
    return p1
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mAddWaveAction:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseY:F
    return v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    return v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mSnapRadius:I
    return v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)J
  .registers 3
  .prologue
  .line 39
    iget-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
    return-wide v0
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;J)J
  .registers 4
  .prologue
  .line 39
    iput-wide p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
    return-wide p1
.end method

.method static synthetic access$614(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;J)J
  .registers 6
  .prologue
  .line 39
    iget-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
    add-long/2addr v0, p1
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
    return-wide v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mCurrentWave:I
    return v0
.end method

.method static synthetic access$702(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;I)I
  .registers 2
  .prologue
  .line 39
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mCurrentWave:I
    return p1
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)Ljava/util/ArrayList;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveCount:I
    return v0
.end method

.method private dens()F
  .registers 2
  .prologue
  .line 89
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDens:F
    return v0
.end method

.method private dispatchTriggerEvent(I)V
  .registers 4
  .prologue
  .line 540
    const-wide/16 v0, 20
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->vibrate(J)V
  .line 541
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mOnTriggerListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
    if-eqz v0, :L0
  .line 542
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mOnTriggerListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;->onTrigger(Landroid/view/View;I)V
  :L0
  .line 544
    return-void
.end method

.method private initDrawables()V
  .registers 6
  .prologue
    const/4 v4, 0
    const v2, 1036831949
  .line 158
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v1, "l32_unlock_ring"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->createDrawable(I)Landroid/graphics/drawable/BitmapDrawable;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;-><init>(Landroid/graphics/drawable/BitmapDrawable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDrawables:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 166
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v1, "l32_unlock_default"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->createDrawable(I)Landroid/graphics/drawable/BitmapDrawable;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;-><init>(Landroid/graphics/drawable/BitmapDrawable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 168
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDrawables:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 174
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v1, "l32_unlock_halo"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->createDrawable(I)Landroid/graphics/drawable/BitmapDrawable;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;-><init>(Landroid/graphics/drawable/BitmapDrawable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDrawables:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 182
    const-string v0, "l32_unlock_wave"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->createDrawable(I)Landroid/graphics/drawable/BitmapDrawable;
    move-result-object v1
  .line 183
    const/4 v0, 0
  :L0
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveCount:I
    if-ge v0, v2, :L1
  .line 184
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-direct { v2, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;-><init>(Landroid/graphics/drawable/BitmapDrawable;)V
  .line 185
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 186
    invoke-virtual { v2, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 183
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 188
    return-void
.end method

.method private rid(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 388
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private setGrabbedState(I)V
  .registers 4
  .prologue
  .line 551
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mGrabbedState:I
    if-eq p1, v0, :L0
  .line 552
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mGrabbedState:I
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mOnTriggerListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
    if-eqz v0, :L0
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mOnTriggerListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mGrabbedState:I
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L0
  .line 557
    return-void
.end method

.method private declared-synchronized vibrate(J)V
  .catchall { :L0 .. :L2 } :L3
  .registers 6
  .prologue
  .line 519
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 521
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mVibrator:Landroid/os/Vibrator;
  :L1
  .line 523
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mVibrator:Landroid/os/Vibrator;
    invoke-virtual { v0, p1, p2 }, Landroid/os/Vibrator;->vibrate(J)V
  :L2
  .line 524
    monitor-exit p0
    return-void
  :L3
  .line 519
    move-exception v0
    monitor-exit p0
    throw v0
.end method

.method private waveUpdateFrame(FFZ)V
  .registers 31
  .prologue
  .line 191
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    sub-float v2, p1, v2
    float-to-double v2, v2
  .line 192
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    sub-float v4, p2, v4
    float-to-double v4, v4
  .line 193
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v6
    invoke-static { v6, v7 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v6
    double-to-int v6, v6
  .line 194
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v2
  .line 195
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    float-to-double v4, v4
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mRingRadius:F
    float-to-double v8, v7
    invoke-static { v2, v3 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v10
    mul-double/2addr v8, v10
    add-double/2addr v4, v8
    double-to-float v9, v4
  .line 196
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    float-to-double v4, v4
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mRingRadius:F
    float-to-double v10, v7
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    mul-double/2addr v2, v10
    add-double/2addr v2, v4
    double-to-float v0, v2
    move/from16 v17, v0
  .line 198
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    packed-switch v2, :L19
  :L0
  .line 382
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 383
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 384
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 385
    return-void
  :L1
  .line 201
    const-wide/16 v2, 100
    move-object/from16 v0, p0
    iput-wide v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
  .line 202
    const/4 v2, 0
  :L2
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v2, v3, :L3
  .line 203
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 204
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "alpha"
    const/4 v9, 0
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 202
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 206
    const/4 v2, 0
    move v3, v2
  :L4
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v3, v2, :L5
  .line 207
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 206
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L4
  :L5
  .line 210
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "x"
    move-object/from16 v0, p0
    iget v9, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 211
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "y"
    move-object/from16 v0, p0
    iget v9, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 212
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "scaleX"
    const v9, 1036831949
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 213
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "scaleY"
    const v9, 1036831949
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 214
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "alpha"
    const/4 v9, 0
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 216
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "x"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 217
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "y"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 218
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleX"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 219
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleY"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 220
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "alpha"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 221
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 222
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 223
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 224
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 225
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 226
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "scaleX"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 227
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "scaleY"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 228
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "alpha"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 230
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "x"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 231
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "y"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 232
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleX"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 233
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleY"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 234
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "alpha"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 235
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 236
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 237
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 238
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 239
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 240
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "x"
    move-object/from16 v0, p0
    iget v9, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 241
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "y"
    move-object/from16 v0, p0
    iget v9, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 242
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "scaleX"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 243
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "scaleY"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 244
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "alpha"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 246
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockTimerActions:Ljava/lang/Runnable;
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 248
    const/4 v2, 1
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    goto/16 :L0
  :L6
  .line 253
    const-wide/16 v2, 100
    move-object/from16 v0, p0
    iput-wide v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
    goto/16 :L0
  :L7
  .line 258
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "x"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 259
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "y"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 260
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleX"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 261
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleY"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 262
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "alpha"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 263
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
    const/high16 v4, 0x43360000
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->dens()F
    move-result v5
    mul-float/2addr v4, v5
    add-float/2addr v3, v4
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 264
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 265
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 266
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 267
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 269
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "scaleX"
    const/high16 v9, 0x3f800000
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 270
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "scaleY"
    const/high16 v9, 0x3f800000
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 271
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 100
    const-string v8, "alpha"
    const/high16 v9, 0x3f800000
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 273
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "scaleX"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 274
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "scaleY"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 275
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 300
    const-wide/16 v6, 0
    const-string v8, "alpha"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 277
    const/4 v2, 3
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    goto/16 :L0
  :L8
  .line 282
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mSnapRadius:I
    if-le v6, v2, :L10
  .line 283
    const/4 v2, 1
    move-object/from16 v0, p0
    iput-boolean v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFinishWaves:Z
  .line 284
    if-eqz p3, :L9
  .line 285
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "x"
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 286
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "y"
    const/4 v10, 1
    move/from16 v9, v17
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 287
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "scaleX"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 288
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "scaleY"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 289
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "alpha"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
    goto/16 :L0
  :L9
  .line 292
    const/4 v2, 4
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    goto/16 :L0
  :L10
  .line 296
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWavesRunning:Z
    if-nez v2, :L11
  .line 297
    const/4 v2, 1
    move-object/from16 v0, p0
    iput-boolean v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWavesRunning:Z
  .line 298
    const/4 v2, 0
    move-object/from16 v0, p0
    iput-boolean v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFinishWaves:Z
  .line 300
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mAddWaveAction:Ljava/lang/Runnable;
    move-object/from16 v0, p0
    iget-wide v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mWaveTimerDelay:J
    move-object/from16 v0, p0
    invoke-virtual { v0, v2, v4, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->postDelayed(Ljava/lang/Runnable;J)Z
  :L11
  .line 302
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "x"
    const/4 v10, 1
    move/from16 v9, p1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 303
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "y"
    const/4 v10, 1
    move/from16 v9, p2
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 304
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "scaleX"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 305
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "scaleY"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 306
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 0
    const-wide/16 v6, 0
    const-string v8, "alpha"
    const/high16 v9, 0x3f800000
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
    goto/16 :L0
  :L12
  .line 312
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mSnapRadius:I
    if-le v6, v2, :L17
  .line 313
    const/4 v2, 0
  :L13
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v2, v3, :L14
  .line 314
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 315
    const-wide/16 v4, 1000
    add-int/lit8 v6, v2, 6
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mCurrentWave:I
    sub-int/2addr v6, v7
    int-to-long v6, v6
    mul-long/2addr v4, v6
    const-wide/16 v6, 10
    div-long v6, v4, v6
  .line 316
    const-wide/16 v4, 200
    const-string v8, "x"
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 317
    const-wide/16 v12, 200
    const-string v16, "y"
    const/16 v18, 1
    move-object v11, v3
    move-wide v14, v6
    invoke-virtual/range { v11 .. v18 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 318
    const-wide/16 v20, 200
    const-string v24, "scaleX"
    const v25, 1036831949
    const/16 v26, 1
    move-object/from16 v19, v3
    move-wide/from16 v22, v6
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 319
    const-wide/16 v20, 200
    const-string v24, "scaleY"
    const v25, 1036831949
    const/16 v26, 1
    move-object/from16 v19, v3
    move-wide/from16 v22, v6
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 320
    const-wide/16 v20, 200
    const-string v24, "alpha"
    const/16 v25, 0
    const/16 v26, 1
    move-object/from16 v19, v3
    move-wide/from16 v22, v6
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 313
    add-int/lit8 v2, v2, 1
    goto :L13
  :L14
  .line 322
    const/4 v2, 0
    move v3, v2
  :L15
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v3, v2, :L16
  .line 323
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v0, p0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 322
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L15
  :L16
  .line 326
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 200
    const-wide/16 v6, 0
    const-string v8, "x"
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 327
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v12, 200
    const-wide/16 v14, 0
    const-string v16, "y"
    const/16 v18, 0
    invoke-virtual/range { v11 .. v18 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 328
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 0
    const-string v24, "scaleX"
    const v25, 1036831949
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 329
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 0
    const-string v24, "scaleY"
    const v25, 1036831949
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 330
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 0
    const-string v24, "alpha"
    const/16 v25, 0
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 332
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 200
    const-string v24, "alpha"
    const/16 v25, 0
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 334
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "x"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 335
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "y"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 336
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleX"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 337
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "scaleY"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 338
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-string v3, "alpha"
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->removeAnimationFor(Ljava/lang/String;)V
  .line 339
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v2, v9 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 340
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move/from16 v0, v17
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 341
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 342
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const v3, 1036831949
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 343
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 345
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 200
    const-wide/16 v6, 0
    const-string v8, "x"
    const/4 v10, 1
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 346
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v12, 200
    const-wide/16 v14, 0
    const-string v16, "y"
    const/16 v18, 1
    invoke-virtual/range { v11 .. v18 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 347
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 0
    const-string v24, "scaleX"
    const/high16 v25, 0x3f800000
    const/16 v26, 1
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 348
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 0
    const-string v24, "scaleY"
    const/high16 v25, 0x3f800000
    const/16 v26, 1
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 349
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 0
    const-string v24, "alpha"
    const/high16 v25, 0x3f800000
    const/16 v26, 1
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 351
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 200
    const-string v24, "scaleX"
    const/high16 v25, 0x40400000
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 352
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 200
    const-string v24, "scaleY"
    const/high16 v25, 0x40400000
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 353
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockDefault:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    move-object/from16 v19, v0
    const-wide/16 v20, 200
    const-wide/16 v22, 200
    const-string v24, "alpha"
    const/16 v25, 0
    const/16 v26, 0
    invoke-virtual/range { v19 .. v26 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 355
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 200
    const-wide/16 v6, 0
    const-string v8, "x"
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 356
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v12, 200
    const-wide/16 v14, 0
    const-string v16, "y"
    const/16 v18, 0
    invoke-virtual/range { v11 .. v18 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 358
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 200
    const-wide/16 v6, 200
    const-string v8, "scaleX"
    const/high16 v9, 0x40400000
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 359
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 200
    const-wide/16 v6, 200
    const-string v8, "scaleY"
    const/high16 v9, 0x40400000
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 360
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    const-wide/16 v4, 200
    const-wide/16 v6, 200
    const-string v8, "alpha"
    const/4 v9, 0
    const/4 v10, 0
    invoke-virtual/range { v3 .. v10 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 362
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockTimerActions:Ljava/lang/Runnable;
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 364
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockTimerActions:Ljava/lang/Runnable;
    const-wide/16 v4, 3000
    move-object/from16 v0, p0
    invoke-virtual { v0, v2, v4, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 366
    const/16 v2, 10
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->dispatchTriggerEvent(I)V
  .line 367
    const/4 v2, 5
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    goto/16 :L0
  :L17
  .line 369
    const/4 v2, 0
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    goto/16 :L0
  :L18
  .line 375
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mAddWaveAction:Ljava/lang/Runnable;
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->removeCallbacks(Ljava/lang/Runnable;)Z
    goto/16 :L0
  .line 198
  :L19
  .packed-switch 0
    :L1
    :L6
    :L7
    :L8
    :L12
    :L18
  .end packed-switch
.end method

.method createDrawable(I)Landroid/graphics/drawable/BitmapDrawable;
  .registers 5
  .prologue
  .line 392
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 393
    invoke-static { v0, p1 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 394
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;
    invoke-direct { v2, v0, v1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    return-object v2
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 3
  .prologue
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getHeight()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getHeight()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 3
  .prologue
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockRing:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getWidth()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 2
  .prologue
  .line 586
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->invalidate()V
  .line 587
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 399
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseX:F
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseY:F
    iget-boolean v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFingerDown:Z
    invoke-direct { p0, v0, v1, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->waveUpdateFrame(FFZ)V
    move v1, v2
  :L0
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->draw(Landroid/graphics/Canvas;)V
  .line 400
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v2, v0, :L2
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLightWaves:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->draw(Landroid/graphics/Canvas;)V
  .line 403
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
  .line 406
    return-void
.end method

.method protected onMeasure(II)V
  .registers 9
  .prologue
    const/high16 v5, 0x40000000
    const/high16 v4, 0x80000000
  .line 131
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v2
  .line 132
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v3
  .line 133
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 134
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 138
    if-ne v2, v4, :L2
  .line 139
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getSuggestedMinimumWidth()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
  :L0
  .line 146
    if-ne v3, v4, :L3
  .line 147
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getSuggestedMinimumWidth()I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L1
  .line 154
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->setMeasuredDimension(II)V
  .line 155
    return-void
  :L2
  .line 140
    if-eq v2, v5, :L0
  .line 143
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getSuggestedMinimumWidth()I
    move-result v1
    goto :L0
  :L3
  .line 148
    if-eq v3, v5, :L1
  .line 151
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->getSuggestedMinimumHeight()I
    move-result v0
    goto :L1
.end method

.method protected onSizeChanged(IIII)V
  .registers 7
  .prologue
    const/high16 v1, 0x3f000000
  .line 112
    int-to-float v0, p1
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterX:F
  .line 113
    int-to-float v0, p2
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockCenterY:F
  .line 114
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/View;->onSizeChanged(IIII)V
  .line 115
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v0, 0
    const/4 v1, 1
  .line 466
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
  .line 467
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseX:F
  .line 468
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseY:F
  .line 470
    packed-switch v2, :L8
  :L0
  .line 511
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->invalidate()V
  .line 512
    if-eqz v0, :L7
  :L1
    return v1
  :L2
  .line 472
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockTimerActions:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 473
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFingerDown:Z
  .line 474
    const/16 v0, 10
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->setGrabbedState(I)V
  .line 476
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseX:F
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getX()F
    move-result v2
    sub-float/2addr v0, v2
  .line 477
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseY:F
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getY()F
    move-result v3
    sub-float/2addr v2, v3
  .line 478
    float-to-double v4, v0
    float-to-double v2, v2
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v2
    double-to-float v0, v2
  .line 479
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mUnlockHalo:Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->getWidth()I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 0x3f000000
    mul-float/2addr v2, v3
    cmpg-float v0, v0, v2
    if-gez v0, :L3
  .line 480
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
    if-ne v0, v1, :L3
  .line 481
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
  :L3
    move v0, v1
  .line 486
    goto :L0
  :L4
    move v0, v1
  .line 490
    goto :L0
  :L5
  .line 494
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFingerDown:Z
  .line 495
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockTimerActions:Ljava/lang/Runnable;
    const-wide/16 v4, 3000
    invoke-virtual { p0, v2, v4, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 496
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->setGrabbedState(I)V
  .line 502
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseX:F
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mMouseY:F
    iget-boolean v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFingerDown:Z
    invoke-direct { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->waveUpdateFrame(FFZ)V
    move v0, v1
  .line 504
    goto :L0
  :L6
  .line 507
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mFingerDown:Z
    move v0, v1
  .line 508
    goto :L0
  :L7
  .line 512
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    goto :L1
  .line 470
  :L8
  .packed-switch 0
    :L2
    :L5
    :L4
    :L6
  .end packed-switch
.end method

.method public reset()V
  .registers 2
  .prologue
  .line 591
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mLockState:I
  .line 592
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->invalidate()V
  .line 593
    return-void
.end method

.method public setOnTriggerListener(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;)V
  .registers 2
  .prologue
  .line 532
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->mOnTriggerListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
  .line 533
    return-void
.end method
