.class public final Lcom/techno/technoui/themes/common/lockscreen/PatternHost;
.super Landroid/widget/FrameLayout;
.source "PatternHost.java"

.field private static totalFailed:I

.field private done:Z

.field private monitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.field private final result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;

.field private screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;)V
  .registers 12
  .prologue
    const/4 v7, -1
  .line 32
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 33
    iput-object p3, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
  .line 34
    new-instance v5, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;
    invoke-direct { v5, p0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternHost;)V
  .line 75
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->monitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 76
    new-instance v3, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-direct { v3, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;-><init>(Landroid/content/Context;)V
  .line 77
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
  .line 79
    const-string v0, "android_32"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 80
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->monitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    sget v6, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    move-object v1, p1
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;-><init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .line 81
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
  :L0
  .line 96
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 97
    return-void
  :L1
  .line 83
    const-string v0, "android_41"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 84
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/PatternUnlockScreen41;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->monitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    sget v6, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    move-object v1, p1
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/icsmr/lockscreen/PatternUnlockScreen41;-><init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .line 85
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
    goto :L0
  :L2
  .line 87
    const-string v0, "android_40"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 88
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->monitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    sget v6, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    move-object v1, p1
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;-><init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .line 89
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
    goto :L0
  :L3
  .line 92
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->monitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    sget v6, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    move-object v1, p1
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;-><init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .line 93
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
    goto :L0
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/lockscreen/PatternHost;Z)V
  .registers 2
  .prologue
  .line 17
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->finish(Z)V
    return-void
.end method

.method static synthetic access$102(I)I
  .registers 1
  .prologue
  .line 17
    sput p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    return p0
.end method

.method static synthetic access$108()I
  .registers 2
  .prologue
  .line 17
    sget v0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    add-int/lit8 v1, v0, 1
    sput v1, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->totalFailed:I
    return v0
.end method

.method private finish(Z)V
  .registers 3
  .prologue
  .line 100
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->done:Z
    if-eqz v0, :L1
  :L0
  .line 109
    return-void
  :L1
  .line 103
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->done:Z
  .line 104
    if-eqz p1, :L2
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;->onUnlocked()V
    goto :L0
  :L2
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->result:Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;->onCancelled()V
    goto :L0
.end method

.method static supports(Ljava/lang/String;)Z
  .registers 2
  .prologue
  .line 26
    const-string v0, "android_1x"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_20"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_22"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_23"
  .line 27
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_32"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_40"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "android_41"
  .line 28
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 26
    return v0
  :L2
  .line 28
    const/4 v0, 0
    goto :L1
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .prologue
  .line 113
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;->onResume()V
  .line 115
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  .prologue
  .line 119
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;->onPause()V
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->screen:Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;->cleanUp()V
  :L1
  .line 125
    return-void
  :L2
  .line 123
    move-exception v0
    goto :L1
.end method
