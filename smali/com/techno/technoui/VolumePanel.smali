.class public Lcom/techno/technoui/VolumePanel;
.super Ljava/lang/Object;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/VolumePanel$Row;,
    Lcom/techno/technoui/VolumePanel$Chevron;
  }
.end annotation

.field final static EXTRA:[I

.field static chordH:Landroid/os/Handler;

.field static chordR:Ljava/lang/Runnable;

.field static dnDown:Z

.field static inst:Lcom/techno/technoui/VolumePanel;

.field static upDown:Z

.field final am:Landroid/media/AudioManager;

.field attached:Z

.field final beepR:Ljava/lang/Runnable;

.field beepStream:I

.field final d:F

.field expAnim:Landroid/animation/ValueAnimator;

.field expanded:Z

.field extra:Landroid/widget/LinearLayout;

.field final extras:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/VolumePanel$Row;",
      ">;"
    }
  .end annotation
.end field

.field fadeGen:I

.field final h:Landroid/os/Handler;

.field final hideR:Ljava/lang/Runnable;

.field main:Lcom/techno/technoui/VolumePanel$Row;

.field moreBtn:Landroid/widget/ImageView;

.field final remR:Ljava/lang/Runnable;

.field ring:Landroid/media/Ringtone;

.field root:Landroid/widget/FrameLayout;

.field final stopR:Ljava/lang/Runnable;

.field stream:I

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field tone:Landroid/media/ToneGenerator;

.field final wm:Landroid/view/WindowManager;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 42
    const/4 v0, 5
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/VolumePanel;->EXTRA:[I
    return-void
  :L0
  .array-data 4
    0x2
    0x5
    0x3
    0x4
    0x0
  .end array-data
.end method

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 4
  .prologue
  .line 92
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 56
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->extras:Ljava/util/ArrayList;
  .line 61
    new-instance v0, Lcom/techno/technoui/VolumePanel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/VolumePanel$1;-><init>(Lcom/techno/technoui/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->hideR:Ljava/lang/Runnable;
  .line 67
    new-instance v0, Lcom/techno/technoui/VolumePanel$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/VolumePanel$2;-><init>(Lcom/techno/technoui/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->remR:Ljava/lang/Runnable;
  .line 73
    new-instance v0, Lcom/techno/technoui/VolumePanel$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/VolumePanel$3;-><init>(Lcom/techno/technoui/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->beepR:Ljava/lang/Runnable;
  .line 79
    new-instance v0, Lcom/techno/technoui/VolumePanel$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/VolumePanel$4;-><init>(Lcom/techno/technoui/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->stopR:Ljava/lang/Runnable;
  .line 93
    iput-object p1, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 94
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->wm:Landroid/view/WindowManager;
  .line 95
    const-string v0, "audio"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
  .line 96
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
  .line 97
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/VolumePanel;->d:F
  .line 98
    return-void
.end method

.method static chord(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)V
  .registers 6
  .prologue
  .line 105
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
  .line 106
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L4
    const/4 v0, 1
  :L0
  .line 107
    const/16 v2, 24
    if-ne v1, v2, :L5
  .line 108
    sput-boolean v0, Lcom/techno/technoui/VolumePanel;->upDown:Z
  :L1
  .line 114
    sget-boolean v0, Lcom/techno/technoui/VolumePanel;->upDown:Z
    if-eqz v0, :L6
    sget-boolean v0, Lcom/techno/technoui/VolumePanel;->dnDown:Z
    if-eqz v0, :L6
  .line 115
    sget-object v0, Lcom/techno/technoui/VolumePanel;->chordR:Ljava/lang/Runnable;
    if-nez v0, :L3
  .line 116
    sget-object v0, Lcom/techno/technoui/VolumePanel;->chordH:Landroid/os/Handler;
    if-nez v0, :L2
  .line 117
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/techno/technoui/VolumePanel;->chordH:Landroid/os/Handler;
  :L2
  .line 120
    new-instance v0, Lcom/techno/technoui/VolumePanel$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/VolumePanel$5;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    sput-object v0, Lcom/techno/technoui/VolumePanel;->chordR:Ljava/lang/Runnable;
  .line 131
    sget-object v0, Lcom/techno/technoui/VolumePanel;->chordH:Landroid/os/Handler;
    sget-object v1, Lcom/techno/technoui/VolumePanel;->chordR:Ljava/lang/Runnable;
    const-wide/16 v2, 3000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L3
  .line 137
    return-void
  :L4
  .line 106
    const/4 v0, 0
    goto :L0
  :L5
  .line 109
    const/16 v2, 25
    if-ne v1, v2, :L3
  .line 110
    sput-boolean v0, Lcom/techno/technoui/VolumePanel;->dnDown:Z
    goto :L1
  :L6
  .line 133
    sget-object v0, Lcom/techno/technoui/VolumePanel;->chordR:Ljava/lang/Runnable;
    if-eqz v0, :L3
  .line 134
    sget-object v0, Lcom/techno/technoui/VolumePanel;->chordH:Landroid/os/Handler;
    sget-object v1, Lcom/techno/technoui/VolumePanel;->chordR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 135
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/VolumePanel;->chordR:Ljava/lang/Runnable;
    goto :L3
.end method

.method static onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)Z
  .registers 7
  .prologue
    const/4 v2, 1
    const/4 v0, 0
  .line 140
    invoke-static { p0 }, Lcom/techno/technoui/ics/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 141
    const-string v3, "use_volume_panel"
    invoke-interface { v1, v3, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-nez v3, :L1
    move v2, v0
  :L0
  .line 163
    return v2
  :L1
  .line 144
    invoke-static { p0, p1 }, Lcom/techno/technoui/VolumePanel;->chord(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)V
  .line 145
    const-string v3, "theme"
    const-string v4, "android_40"
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 146
    const-string v3, "android_23"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
  .line 147
    invoke-static { p0, p1, v0 }, Lcom/techno/technoui/gb/GbVolume;->onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;Z)Z
    move-result v2
    goto :L0
  :L2
  .line 149
    const-string v3, "android_10_22"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
  .line 150
    invoke-static { p0, p1, v2 }, Lcom/techno/technoui/gb/GbVolume;->onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;Z)Z
    move-result v2
    goto :L0
  :L3
  .line 152
    const-string v3, "android_40"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    invoke-static { v1 }, Lcom/techno/technoui/SysBar;->jb(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L4
    const-string v3, "android_44"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L9
  :L4
  .line 153
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
  .line 154
    sget-object v0, Lcom/techno/technoui/VolumePanel;->inst:Lcom/techno/technoui/VolumePanel;
  .line 155
    if-eqz v0, :L5
    iget-object v1, v0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eq v1, p0, :L6
  :L5
  .line 156
    new-instance v0, Lcom/techno/technoui/VolumePanel;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/VolumePanel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
  .line 157
    sput-object v0, Lcom/techno/technoui/VolumePanel;->inst:Lcom/techno/technoui/VolumePanel;
  :L6
  .line 159
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/16 v3, 24
    if-ne v1, v3, :L8
    move v1, v2
  :L7
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/VolumePanel;->adjust(I)V
    goto :L0
  :L8
    const/4 v1, -1
    goto :L7
  :L9
    move v2, v0
  .line 163
    goto :L0
.end method

.method activeStream()I
  .catch Ljava/lang/NumberFormatException; { :L3 .. :L4 } :L5
  .registers 6
  .prologue
    const/4 v0, 3
    const/4 v1, 2
  .line 167
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->getMode()I
    move-result v2
  .line 168
    if-eq v2, v1, :L0
    if-ne v2, v0, :L2
  :L0
  .line 169
    const/4 v0, 0
  :L1
  .line 179
    return v0
  :L2
  .line 171
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "volume_default_stream"
    const-string v4, "auto"
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 172
    const-string v3, "auto"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L6
  :L3
  .line 174
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
  :L4
    move-result v0
    goto :L1
  :L5
  .line 175
    move-exception v2
  :L6
  .line 179
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->isMusicActive()Z
    move-result v2
    if-nez v2, :L1
    move v0, v1
    goto :L1
.end method

.method adjust(I)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  .prologue
    const/4 v3, 2
  .line 183
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->activeStream()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/VolumePanel;->stream:I
  :L0
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    iget v1, p0, Lcom/techno/technoui/VolumePanel;->stream:I
    const/4 v2, 0
    invoke-virtual { v0, v1, p1, v2 }, Landroid/media/AudioManager;->adjustStreamVolume(III)V
  :L1
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->show()V
  .line 190
    iget v0, p0, Lcom/techno/technoui/VolumePanel;->stream:I
    if-ne v0, v3, :L2
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
    if-ne v0, v3, :L2
  .line 191
    iget v0, p0, Lcom/techno/technoui/VolumePanel;->stream:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->sched(I)V
  :L2
  .line 193
    return-void
  :L3
  .line 186
    move-exception v0
    goto :L1
.end method

.method animateExtra(Z)V
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L16
  .registers 9
  .prologue
    const/4 v1, 0
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-nez v0, :L2
  :L0
  .line 448
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->applyExpanded()V
  :L1
  .line 509
    return-void
  :L2
  .line 451
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L3
  .line 452
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
  .line 454
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L4
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setActivated(Z)V
  :L4
  .line 457
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->applyExpandedDup()V
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 460
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v0
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 461
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L11
    const/high16 v0, 0x42000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
  :L5
    sub-int v0, v2, v0
    const/high16 v2, 0x40000000
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 462
    invoke-static { v1, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 461
    invoke-virtual { v3, v0, v2 }, Landroid/widget/LinearLayout;->measure(II)V
  .line 463
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v2
  .line 464
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v0
    if-lez v0, :L12
    iget v0, v4, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-ltz v0, :L12
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v0
  :L6
  .line 465
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v3 }, Landroid/widget/FrameLayout;->getHeight()I
    move-result v5
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->getVisibility()I
    move-result v3
    if-nez v3, :L14
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v3
  :L7
    sub-int v3, v5, v3
  :L8
  .line 467
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v5
  .line 468
    iget-object v6, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v6 }, Landroid/widget/FrameLayout;->getHeight()I
    move-result v6
    add-int/2addr v3, v2
    invoke-static { v6, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    const/high16 v6, 0x41000000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v6
    add-int/2addr v3, v6
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 469
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v6, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-interface { v3, v6, v5 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L9
  .line 473
    iput v0, v4, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 474
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 475
    const/4 v3, 2
    new-array v3, v3, [I
    aput v0, v3, v1
    const/4 v0, 1
    if-eqz p1, :L15
  :L10
    aput v2, v3, v0
    invoke-static { v3 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 220
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 477
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 478
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/VolumePanel$10;
    invoke-direct { v1, p0, v4 }, Lcom/techno/technoui/VolumePanel$10;-><init>(Lcom/techno/technoui/VolumePanel;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 485
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/VolumePanel$11;
    invoke-direct { v1, p0, v4, p1 }, Lcom/techno/technoui/VolumePanel$11;-><init>(Lcom/techno/technoui/VolumePanel;Landroid/view/ViewGroup$LayoutParams;Z)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 508
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto/16 :L1
  :L11
    move v0, v1
  .line 461
    goto/16 :L5
  :L12
  .line 464
    if-eqz p1, :L13
    move v0, v1
    goto :L6
  :L13
    move v0, v2
    goto :L6
  :L14
    move v3, v1
  .line 465
    goto :L7
  :L15
    move v2, v1
  .line 475
    goto :L10
  :L16
  .line 470
    move-exception v3
    goto :L9
.end method

.method applyExpanded()V
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L10
  .registers 7
  .prologue
    const/16 v3, 8
    const/4 v2, 0
  .line 512
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    if-nez v0, :L1
  :L0
  .line 531
    return-void
  :L1
  .line 515
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
    if-eqz v0, :L6
    move v0, v2
  :L2
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 516
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L3
  .line 517
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    iget-boolean v1, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setActivated(Z)V
  :L3
  .line 520
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/VolumePanel$Row;
  .line 521
    iget-object v1, v0, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v1 }, Lcom/techno/technoui/VpSeek;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 522
    iget v0, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    iget-object v5, p0, Lcom/techno/technoui/VolumePanel;->main:Lcom/techno/technoui/VolumePanel$Row;
    iget v5, v5, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    if-ne v0, v5, :L7
    move v0, v3
  :L5
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L4
  :L6
    move v0, v3
  .line 515
    goto :L2
  :L7
    move v0, v2
  .line 522
    goto :L5
  :L8
  .line 525
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-eqz v0, :L0
  .line 526
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L9
    goto :L0
  :L10
  .line 528
    move-exception v0
    goto :L0
.end method

.method applyExpandedDup()V
  .registers 5
  .prologue
  .line 620
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/VolumePanel$Row;
  .line 621
    iget-object v1, v0, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v1 }, Lcom/techno/technoui/VpSeek;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 622
    iget v0, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->main:Lcom/techno/technoui/VolumePanel$Row;
    iget v3, v3, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    if-ne v0, v3, :L2
    const/16 v0, 8
  :L1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
  :L2
    const/4 v0, 0
    goto :L1
  :L3
  .line 624
    return-void
.end method

.method beep()V
  .catch Ljava/lang/Throwable; { :L1 .. :L3 } :L6
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L9
  .catch Ljava/lang/Throwable; { :L5 .. :L8 } :L6
  .registers 5
  .prologue
  .line 226
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->stopBeep()V
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->beepOn()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 255
    return-void
  :L1
  .line 231
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "volume_sound"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 232
    if-eqz v0, :L2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :L0
  :L2
  .line 235
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->isDefaultSound(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L7
  .line 236
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;
  :L3
    move-result-object v0
  .line 237
    if-eqz v0, :L7
  :L4
  .line 239
    iget v1, p0, Lcom/techno/technoui/VolumePanel;->beepStream:I
    invoke-virtual { v0, v1 }, Landroid/media/Ringtone;->setStreamType(I)V
  :L5
  .line 243
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->ring:Landroid/media/Ringtone;
  .line 244
    invoke-virtual { v0 }, Landroid/media/Ringtone;->play()V
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->stopR:Ljava/lang/Runnable;
    const-wide/16 v2, 1200
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L6
  .line 252
    move-exception v0
    goto :L0
  :L7
  .line 249
    new-instance v0, Landroid/media/ToneGenerator;
    iget v1, p0, Lcom/techno/technoui/VolumePanel;->beepStream:I
    const/16 v2, 100
    invoke-direct { v0, v1, v2 }, Landroid/media/ToneGenerator;-><init>(II)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->tone:Landroid/media/ToneGenerator;
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->tone:Landroid/media/ToneGenerator;
    const/16 v1, 28
    invoke-virtual { v0, v1 }, Landroid/media/ToneGenerator;->startTone(I)Z
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->stopR:Ljava/lang/Runnable;
    const-wide/16 v2, 150
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L8
    goto :L0
  :L9
  .line 240
    move-exception v1
    goto :L5
.end method

.method beepOn()Z
  .registers 4
  .prologue
  .line 196
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_volume_beep"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method build()V
  .registers 13
  .prologue
    const/4 v11, 1
    const/4 v10, -1
    const/4 v9, -2
    const/4 v1, 0
    const/high16 v8, 0x41000000
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v0, :L1
  :L0
  .line 435
    return-void
  :L1
  .line 363
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
  .line 364
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 365
    invoke-virtual { v2, v11 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 366
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L7
  .line 367
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 368
    const v3, -13090232
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 369
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 370
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v3
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v4
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v5
    invoke-virtual { v2, v0, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 371
    const/high16 v0, 0x40400000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setElevation(F)V
  :L2
  .line 375
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->moreOn()Z
    move-result v3
  .line 376
    iget v0, p0, Lcom/techno/technoui/VolumePanel;->stream:I
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/VolumePanel;->newRow(IZ)Lcom/techno/technoui/VolumePanel$Row;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->main:Lcom/techno/technoui/VolumePanel$Row;
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->main:Lcom/techno/technoui/VolumePanel$Row;
    invoke-virtual { p0, v0, v3 }, Lcom/techno/technoui/VolumePanel;->rowView(Lcom/techno/technoui/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 378
    if-eqz v3, :L5
  .line 379
    const/high16 v0, 0x41800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
  .line 380
    new-instance v5, Landroid/widget/ImageView;
    iget-object v6, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v6 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v5, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
  .line 381
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v5
    if-eqz v5, :L8
  .line 382
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const/high16 v5, 0x42400000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v5
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setMinimumWidth(I)V
  .line 384
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const/high16 v5, 0x42400000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v5
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setMinimumHeight(I)V
  :L3
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const v5, 2130838333
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    new-instance v5, Lcom/techno/technoui/VolumePanel$8;
    invoke-direct { v5, p0 }, Lcom/techno/technoui/VolumePanel$8;-><init>(Lcom/techno/technoui/VolumePanel;)V
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 396
    new-instance v5, Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 397
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L9
    const v0, 536870911
  :L4
    invoke-virtual { v5, v0 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 398
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v6, 0x3f800000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v6
    invoke-static { v11, v6 }, Ljava/lang/Math;->max(II)I
    move-result v6
    invoke-direct { v0, v6, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 399
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v6
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v7
    invoke-virtual { v0, v1, v6, v1, v7 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 400
    invoke-virtual { v4, v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v5, v9, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L5
  .line 403
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v10, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 404
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v4, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v11 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    const/16 v4, 8
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 408
    if-eqz v3, :L10
  .line 409
    sget-object v3, Lcom/techno/technoui/VolumePanel;->EXTRA:[I
    array-length v4, v3
    move v0, v1
  :L6
    if-ge v0, v4, :L10
    aget v5, v3, v0
  .line 410
    invoke-virtual { p0, v5, v1 }, Lcom/techno/technoui/VolumePanel;->newRow(IZ)Lcom/techno/technoui/VolumePanel$Row;
    move-result-object v5
  .line 411
    iget-object v6, p0, Lcom/techno/technoui/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v6, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 412
    iget-object v6, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v5, v1 }, Lcom/techno/technoui/VolumePanel;->rowView(Lcom/techno/technoui/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
    move-result-object v5
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v7, v10, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v5, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 409
    add-int/lit8 v0, v0, 1
    goto :L6
  :L7
  .line 373
    const v0, 2130838298
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
    goto/16 :L2
  :L8
  .line 386
    iget-object v5, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v5, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 387
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const v5, 2130838323
    invoke-virtual { v0, v5 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto/16 :L3
  :L9
  .line 397
    const v0, 872415231
    goto/16 :L4
  :L10
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v10, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iput v9, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 417
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L11
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v3
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v4
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v5
    invoke-virtual { v0, v3, v1, v4, v5 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setClipToPadding(Z)V
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  :L11
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v10, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    new-instance v1, Lcom/techno/technoui/VolumePanel$9;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/VolumePanel$9;-><init>(Lcom/techno/technoui/VolumePanel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    goto/16 :L0
.end method

.method bump()V
  .registers 5
  .prologue
  .line 534
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->hideR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 535
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->hideR:Ljava/lang/Runnable;
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
    if-eqz v0, :L1
    const-wide/16 v0, 5000
  :L0
    invoke-virtual { v2, v3, v0, v1 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 536
    return-void
  :L1
  .line 535
    const-wide/16 v0, 3000
    goto :L0
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 281
    iget v0, p0, Lcom/techno/technoui/VolumePanel;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method fadeOut()V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 541
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-nez v0, :L1
  :L0
  .line 559
    return-void
  :L1
  .line 544
    iget v0, p0, Lcom/techno/technoui/VolumePanel;->fadeGen:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/VolumePanel;->fadeGen:I
  .line 546
    new-instance v1, Lcom/techno/technoui/VolumePanel$12;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/VolumePanel$12;-><init>(Lcom/techno/technoui/VolumePanel;I)V
  .line 554
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L2
  .line 555
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v2, 0x42400000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v2
    neg-int v2, v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    goto :L0
  :L2
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 400
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    goto :L0
.end method

.method isDefaultSound(Ljava/lang/String;)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 208
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :L4
  :L0
  .line 209
    if-nez p1, :L3
  :L1
    move v1, v0
  :L2
  .line 211
    return v1
  :L3
    move v0, v1
  .line 209
    goto :L1
  :L4
  .line 211
    sget-object v2, Landroid/provider/Settings$System;->DEFAULT_RINGTONE_URI:Landroid/net/Uri;
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    sget-object v2, Landroid/provider/Settings$System;->DEFAULT_NOTIFICATION_URI:Landroid/net/Uri;
  .line 212
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    sget-object v2, Landroid/provider/Settings$System;->DEFAULT_ALARM_ALERT_URI:Landroid/net/Uri;
  .line 213
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  :L5
    move v1, v0
    goto :L2
.end method

.method l51()Z
  .registers 5
  .prologue
  .line 200
    const-string v0, "l51"
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "volume_panel_style"
    const-string v3, "ics"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method moreOn()Z
  .registers 4
  .prologue
  .line 204
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_volume_more"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method newRow(IZ)Lcom/techno/technoui/VolumePanel$Row;
  .registers 9
  .prologue
    const/high16 v5, 0x42400000
    const/4 v4, 0
  .line 285
    new-instance v1, Lcom/techno/technoui/VolumePanel$Row;
    invoke-direct { v1 }, Lcom/techno/technoui/VolumePanel$Row;-><init>()V
  .line 286
    iput p1, v1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
  .line 287
    const/high16 v0, 0x41800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
  .line 288
    new-instance v2, Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, v1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
  .line 289
    new-instance v2, Lcom/techno/technoui/VpSeek;
    iget-object v3, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Lcom/techno/technoui/VpSeek;-><init>(Landroid/content/Context;)V
    iput-object v2, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
  .line 290
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v2
    if-eqz v2, :L2
  .line 291
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 292
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setMinimumWidth(I)V
  .line 293
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setMinimumHeight(I)V
  .line 294
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/VpSeek;->setL51(Z)V
  .line 295
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    new-instance v2, Lcom/techno/technoui/VolumePanel$6;
    invoke-direct { v2, p0, v4 }, Lcom/techno/technoui/VolumePanel$6;-><init>(Lcom/techno/technoui/VolumePanel;I)V
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/VpSeek;->setThumb(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 312
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v0 }, Lcom/techno/technoui/VpSeek;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 313
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v2
    if-eqz v2, :L1
  .line 314
    const/high16 v0, 0x41200000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
  :L1
  .line 316
    iget-object v2, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/VpSeek;->setThumbOffset(I)V
  .line 317
    iget-object v2, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v2, v0, v4, v0, v4 }, Lcom/techno/technoui/VpSeek;->setPadding(IIII)V
  .line 318
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    new-instance v2, Lcom/techno/technoui/VolumePanel$7;
    invoke-direct { v2, p0, v1 }, Lcom/techno/technoui/VolumePanel$7;-><init>(Lcom/techno/technoui/VolumePanel;Lcom/techno/technoui/VolumePanel$Row;)V
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/VpSeek;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 345
    return-object v1
  :L2
  .line 307
    iget-object v2, v1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v2, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 308
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    const v2, 2130838323
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 309
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const v3, 2130838327
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/VpSeek;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 310
    iget-object v0, v1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const v3, 2130838332
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/VpSeek;->setThumb(Landroid/graphics/drawable/Drawable;)V
    goto :L0
.end method

.method params()Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
  .line 562
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L2
    const/high16 v0, 0x43b40000
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 563
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v2, -2
    const/16 v3, 2032
    const v4, 262184
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 564
    const/16 v1, 49
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 566
    const/high16 v1, 0x1030000
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
  .line 567
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v1
    if-eqz v1, :L3
    const/4 v1, 0
  :L1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 568
    return-object v0
  :L2
  .line 562
    const/high16 v0, 0x43f00000
    goto :L0
  :L3
  .line 567
    const/high16 v1, 0x42a00000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v1
    goto :L1
.end method

.method prefs()Landroid/content/SharedPreferences;
  .registers 2
  .prologue
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/ics/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method remove()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v2, 0
  .line 572
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-eqz v0, :L2
  .line 573
    iput-boolean v2, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
  :L0
  .line 575
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 576
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L1
  .line 580
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
  .line 581
    iput-boolean v2, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
  :L2
  .line 583
    return-void
  :L3
  .line 577
    move-exception v0
    goto :L1
.end method

.method rowView(Lcom/techno/technoui/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
  .registers 8
  .prologue
    const/4 v4, -2
    const/4 v1, 0
  .line 349
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 350
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 351
    const/16 v0, 19
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 352
    iget-object v0, p1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 353
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v0, 0x3f800000
    invoke-direct { v3, v1, v4, v0 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 354
    if-eqz p2, :L1
    move v0, v1
  :L0
    invoke-virtual { v3, v1, v1, v0, v1 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 355
    iget-object v0, p1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 356
    return-object v2
  :L1
  .line 354
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L3
    const/high16 v0, 0x41000000
  :L2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    goto :L0
  :L3
    const/high16 v0, 0x41800000
    goto :L2
.end method

.method sched(I)V
  .registers 6
  .prologue
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->beepOn()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 223
    return-void
  :L1
  .line 220
    iput p1, p0, Lcom/techno/technoui/VolumePanel;->beepStream:I
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->beepR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->beepR:Ljava/lang/Runnable;
    const-wide/16 v2, 300
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method show()V
  .catch Ljava/lang/Throwable; { :L5 .. :L7 } :L13
  .registers 6
  .prologue
    const/4 v4, 0
    const/4 v0, 1
    const/high16 v3, 0x3f800000
    const/4 v1, 0
  .line 586
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v2, :L0
    iget-boolean v2, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-nez v2, :L0
  .line 587
    iput-object v4, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
  :L0
  .line 590
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v2, :L8
  :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->moreOn()Z
    move-result v2
    if-eq v0, v2, :L2
  .line 591
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->remove()V
  .line 592
    iput-object v4, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
  :L2
  .line 594
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->build()V
  .line 595
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->main:Lcom/techno/technoui/VolumePanel$Row;
    iget v2, p0, Lcom/techno/technoui/VolumePanel;->stream:I
    iput v2, v0, Lcom/techno/technoui/VolumePanel$Row;->stream:I
  .line 596
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->update()V
  .line 597
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->applyExpandedDup()V
  .line 598
    iget v0, p0, Lcom/techno/technoui/VolumePanel;->fadeGen:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/VolumePanel;->fadeGen:I
  .line 599
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 600
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-nez v0, :L10
  .line 601
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 602
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L9
    const/high16 v0, 0x42400000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->dp(F)I
    move-result v0
    neg-int v0, v0
    int-to-float v0, v0
  :L3
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  :L4
  .line 606
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
    if-nez v0, :L7
  :L5
  .line 608
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 609
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->attached:Z
  .line 610
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L12
    const-wide/16 v0, 250
  :L6
    invoke-virtual { v2, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  .line 611
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  :L7
  .line 616
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->bump()V
  .line 617
    return-void
  :L8
  .line 590
    const/4 v0, 0
    goto/16 :L1
  :L9
    move v0, v1
  .line 602
    goto :L3
  :L10
  .line 603
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getAlpha()F
    move-result v0
    cmpg-float v0, v0, v3
    if-ltz v0, :L11
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getTranslationY()F
    move-result v0
    cmpl-float v0, v0, v1
    if-eqz v0, :L4
  :L11
  .line 604
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 120
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto :L4
  :L12
  .line 610
    const-wide/16 v0, 150
    goto :L6
  :L13
  .line 612
    move-exception v0
    goto :L7
.end method

.method stopBeep()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v2, 0
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->stopR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->tone:Landroid/media/ToneGenerator;
  .line 260
    if-eqz v0, :L1
  .line 261
    iput-object v2, p0, Lcom/techno/technoui/VolumePanel;->tone:Landroid/media/ToneGenerator;
  :L0
  .line 263
    invoke-virtual { v0 }, Landroid/media/ToneGenerator;->stopTone()V
  .line 264
    invoke-virtual { v0 }, Landroid/media/ToneGenerator;->release()V
  :L1
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->ring:Landroid/media/Ringtone;
  .line 270
    if-eqz v0, :L3
  .line 271
    iput-object v2, p0, Lcom/techno/technoui/VolumePanel;->ring:Landroid/media/Ringtone;
  :L2
  .line 273
    invoke-virtual { v0 }, Landroid/media/Ringtone;->stop()V
  :L3
  .line 278
    return-void
  :L4
  .line 274
    move-exception v0
    goto :L3
  :L5
  .line 265
    move-exception v0
    goto :L1
.end method

.method toggleMore()V
  .registers 2
  .prologue
  .line 440
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
  .line 441
    invoke-virtual { p0 }, Lcom/techno/technoui/VolumePanel;->bump()V
  .line 442
    iget-boolean v0, p0, Lcom/techno/technoui/VolumePanel;->expanded:Z
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->animateExtra(Z)V
  .line 443
    return-void
  :L1
  .line 440
    const/4 v0, 0
    goto :L0
.end method

.method update()V
  .registers 3
  .prologue
  .line 627
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->main:Lcom/techno/technoui/VolumePanel$Row;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->updateRow(Lcom/techno/technoui/VolumePanel$Row;)V
  .line 628
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/VolumePanel$Row;
  .line 629
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/VolumePanel;->updateRow(Lcom/techno/technoui/VolumePanel$Row;)V
    goto :L0
  :L1
  .line 631
    return-void
.end method

.method updateIcon(Lcom/techno/technoui/VolumePanel$Row;)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 645
    iget v2, p1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
  .line 646
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v0, v2 }, Landroid/media/AudioManager;->getStreamVolume(I)I
    move-result v0
    if-nez v0, :L2
    move v0, v1
  :L0
  .line 648
    const/4 v3, 2
    if-ne v2, v3, :L5
  .line 649
    iget-object v2, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v2
  .line 650
    if-ne v2, v1, :L3
    const v0, 2130838308
  :L1
  .line 660
    iget-object v1, p1, Lcom/techno/technoui/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 661
    return-void
  :L2
  .line 646
    const/4 v0, 0
    goto :L0
  :L3
  .line 650
    if-eqz v0, :L4
    const v0, 2130838306
    goto :L1
  :L4
    const v0, 2130838304
    goto :L1
  :L5
  .line 651
    const/4 v1, 5
    if-ne v2, v1, :L7
  .line 652
    if-eqz v0, :L6
    const v0, 2130838316
    goto :L1
  :L6
    const v0, 2130838314
    goto :L1
  :L7
  .line 653
    const/4 v1, 4
    if-ne v2, v1, :L9
  .line 654
    if-eqz v0, :L8
    const v0, 2130838312
    goto :L1
  :L8
    const v0, 2130838311
    goto :L1
  :L9
  .line 655
    if-nez v2, :L10
  .line 656
    const v0, 2130838310
    goto :L1
  :L10
  .line 658
    if-eqz v0, :L11
    const v0, 2130838302
    goto :L1
  :L11
    const v0, 2130838300
    goto :L1
.end method

.method updateRow(Lcom/techno/technoui/VolumePanel$Row;)V
  .registers 5
  .prologue
  .line 634
    iget-object v0, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    iget v1, p1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->getStreamMaxVolume(I)I
    move-result v0
  .line 635
    iget-object v1, p0, Lcom/techno/technoui/VolumePanel;->am:Landroid/media/AudioManager;
    iget v2, p1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    invoke-virtual { v1, v2 }, Landroid/media/AudioManager;->getStreamVolume(I)I
    move-result v1
  .line 636
    iget v2, p1, Lcom/techno/technoui/VolumePanel$Row;->stream:I
    if-nez v2, :L0
  .line 637
    add-int/lit8 v0, v0, 1
  :L0
  .line 639
    iget-object v2, p1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/VpSeek;->setMax(I)V
  .line 640
    iget-object v0, p1, Lcom/techno/technoui/VolumePanel$Row;->seek:Lcom/techno/technoui/VpSeek;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/VpSeek;->setProgress(I)V
  .line 641
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/VolumePanel;->updateIcon(Lcom/techno/technoui/VolumePanel$Row;)V
  .line 642
    return-void
.end method
