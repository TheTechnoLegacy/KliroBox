.class public Lcom/techno/technoui/themes/common/volume/VolumePanel;
.super Ljava/lang/Object;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;,
    Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;
  }
.end annotation

.field final static EXTRA:[I

.field static chordH:Landroid/os/Handler;

.field static chordR:Ljava/lang/Runnable;

.field static dnDown:Z

.field static inst:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.field static upDown:Z

.field final am:Landroid/media/AudioManager;

.field attached:Z

.field final beepR:Ljava/lang/Runnable;

.field beepStream:I

.field cardV:Landroid/widget/LinearLayout;

.field final d:F

.field divV:Landroid/view/View;

.field expAnim:Landroid/animation/ValueAnimator;

.field expanded:Z

.field extra:Landroid/widget/LinearLayout;

.field final extras:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;",
      ">;"
    }
  .end annotation
.end field

.field fadeGen:I

.field forced:I

.field final h:Landroid/os/Handler;

.field final hideR:Ljava/lang/Runnable;

.field main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;

.field mainRow:Landroid/widget/LinearLayout;

.field moreBtn:Landroid/widget/ImageView;

.field final remR:Ljava/lang/Runnable;

.field ring:Landroid/media/Ringtone;

.field root:Landroid/widget/FrameLayout;

.field secDiv:Landroid/view/View;

.field secIcon:Landroid/widget/ImageView;

.field final stopR:Ljava/lang/Runnable;

.field stream:I

.field supView:Landroid/widget/TextView;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field tone:Landroid/media/ToneGenerator;

.field transl:Z

.field final wm:Landroid/view/WindowManager;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 43
    const/4 v0, 5
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->EXTRA:[I
    return-void
  :L0
  .array-data 4
    0x2
    0x0
    0x3
    0x5
    0x4
  .end array-data
.end method

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 4
  .prologue
  .line 101
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->forced:I
  .line 65
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extras:Ljava/util/ArrayList;
  .line 70
    new-instance v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$1;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->hideR:Ljava/lang/Runnable;
  .line 76
    new-instance v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$2;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->remR:Ljava/lang/Runnable;
  .line 82
    new-instance v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$3;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepR:Ljava/lang/Runnable;
  .line 88
    new-instance v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$4;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stopR:Ljava/lang/Runnable;
  .line 102
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 103
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->wm:Landroid/view/WindowManager;
  .line 104
    const-string v0, "audio"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
  .line 105
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
  .line 106
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->d:F
  .line 107
    return-void
.end method

.method static chord(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)V
  .registers 6
  .prologue
  .line 114
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
  .line 115
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L4
    const/4 v0, 1
  :L0
  .line 116
    const/16 v2, 24
    if-ne v1, v2, :L5
  .line 117
    sput-boolean v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->upDown:Z
  :L1
  .line 123
    sget-boolean v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->upDown:Z
    if-eqz v0, :L6
    sget-boolean v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dnDown:Z
    if-eqz v0, :L6
  .line 124
    sget-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
    if-nez v0, :L3
  .line 125
    sget-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordH:Landroid/os/Handler;
    if-nez v0, :L2
  .line 126
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordH:Landroid/os/Handler;
  :L2
  .line 129
    new-instance v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$5;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
    sput-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
  .line 140
    sget-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordH:Landroid/os/Handler;
    sget-object v1, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
    const-wide/16 v2, 3000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L3
  .line 146
    return-void
  :L4
  .line 115
    const/4 v0, 0
    goto :L0
  :L5
  .line 118
    const/16 v2, 25
    if-ne v1, v2, :L3
  .line 119
    sput-boolean v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dnDown:Z
    goto :L1
  :L6
  .line 142
    sget-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
    if-eqz v0, :L3
  .line 143
    sget-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordH:Landroid/os/Handler;
    sget-object v1, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 144
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chordR:Ljava/lang/Runnable;
    goto :L3
.end method

.method public static onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)Z
  .registers 7
  .prologue
  # only the volume keys are ours; everything else (keyboards) goes on to the app
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    const/16 v1, 24
    if-eq v0, v1, :volume_key
    const/16 v1, 25
    if-eq v0, v1, :volume_key
    const/4 v0, 0
    return v0
  :volume_key
    const/4 v2, 1
    const/4 v0, 0
  .line 149
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 150
    const-string v3, "use_volume_panel"
    invoke-interface { v1, v3, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-nez v3, :L1
    move v2, v0
  :L0
  .line 172
    return v2
  :L1
  .line 153
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->chord(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;)V
  .line 154
    const-string v3, "theme"
    const-string v4, "android_40"
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 155
    const-string v3, "android_23"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
  .line 156
    invoke-static { p0, p1, v0 }, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;Z)Z
    move-result v2
    goto :L0
  :L2
  .line 158
    const-string v3, "android_10_22"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
  .line 159
    invoke-static { p0, p1, v2 }, Lcom/techno/technoui/themes/gingerbread/volume/GbVolume;->onKey(Landroid/accessibilityservice/AccessibilityService;Landroid/view/KeyEvent;Z)Z
    move-result v2
    goto :L0
  :L3
  .line 161
    const-string v3, "android_40"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/systembar/SysBar;->jb(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L4
    const-string v3, "android_44"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    const-string v3, "android_51"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L9
  :L4
  .line 162
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
  .line 163
    sget-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->inst:Lcom/techno/technoui/themes/common/volume/VolumePanel;
  .line 164
    if-eqz v0, :L5
    iget-object v1, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eq v1, p0, :L6
  :L5
  .line 165
    new-instance v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
  .line 166
    sput-object v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->inst:Lcom/techno/technoui/themes/common/volume/VolumePanel;
  :L6
  .line 168
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/16 v3, 24
    if-ne v1, v3, :L8
    move v1, v2
  :L7
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->adjust(I)V
    goto :L0
  :L8
    const/4 v1, -1
    goto :L7
  :L9
    move v2, v0
  .line 172
    goto :L0
.end method

.method activeStream()I
  .catch Ljava/lang/NumberFormatException; { :L4 .. :L5 } :L6
  .registers 6
  .prologue
    const/4 v0, 3
    const/4 v1, 2
  .line 176
    iget v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->forced:I
    if-ltz v2, :L1
  .line 177
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->forced:I
  :L0
  .line 191
    return v0
  :L1
  .line 179
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->getMode()I
    move-result v2
  .line 180
    if-eq v2, v1, :L2
    if-ne v2, v0, :L3
  :L2
  .line 181
    const/4 v0, 0
    goto :L0
  :L3
  .line 183
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "volume_default_stream"
    const-string v4, "auto"
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 184
    const-string v3, "auto"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L7
  :L4
  .line 186
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
  :L5
    move-result v0
    goto :L0
  :L6
  .line 187
    move-exception v2
  :L7
  .line 191
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->isMusicActive()Z
    move-result v2
    if-nez v2, :L0
    move v0, v1
    goto :L0
.end method

.method adjust(I)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  .prologue
    const/4 v3, 2
  .line 195
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->activeStream()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
  :L0
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
    const/4 v2, 0
    invoke-virtual { v0, v1, p1, v2 }, Landroid/media/AudioManager;->adjustStreamVolume(III)V
  :L1
  .line 201
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->show()V
  .line 202
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
    if-ne v0, v3, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
    if-ne v0, v3, :L2
  .line 203
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->sched(I)V
  :L2
  .line 205
    return-void
  :L3
  .line 198
    move-exception v0
    goto :L1
.end method

.method animateExtra(Z)V
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L16
  .registers 9
  .prologue
    const/4 v1, 0
  .line 679
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-nez v0, :L2
  :L0
  .line 680
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->applyExpanded()V
  :L1
  .line 741
    return-void
  :L2
  .line 683
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L3
  .line 684
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
  .line 686
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L4
  .line 687
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setActivated(Z)V
  :L4
  .line 689
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->applyExpandedDup()V
  .line 690
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
  .line 691
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 692
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v0
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I
  .line 693
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L11
    const/high16 v0, 0x42000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
  :L5
    sub-int v0, v2, v0
    const/high16 v2, 0x40000000
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 694
    invoke-static { v1, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 693
    invoke-virtual { v3, v0, v2 }, Landroid/widget/LinearLayout;->measure(II)V
  .line 695
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getMeasuredHeight()I
    move-result v2
  .line 696
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v0
    if-lez v0, :L12
    iget v0, v4, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-ltz v0, :L12
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v0
  :L6
  .line 697
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v3 }, Landroid/widget/FrameLayout;->getHeight()I
    move-result v5
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->getVisibility()I
    move-result v3
    if-nez v3, :L14
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v3
  :L7
    sub-int v3, v5, v3
  :L8
  .line 699
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v5
  .line 700
    iget-object v6, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v6 }, Landroid/widget/FrameLayout;->getHeight()I
    move-result v6
    add-int/2addr v3, v2
    invoke-static { v6, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    const/high16 v6, 0x41000000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v6
    add-int/2addr v3, v6
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->height:I
  .line 701
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v6, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-interface { v3, v6, v5 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L9
  .line 705
    iput v0, v4, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 706
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 707
    const/4 v3, 2
    new-array v3, v3, [I
    aput v0, v3, v1
    const/4 v0, 1
    if-eqz p1, :L15
  :L10
    aput v2, v3, v0
    invoke-static { v3 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
  .line 708
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 220
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 709
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 710
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;
    invoke-direct { v1, p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 717
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;
    invoke-direct { v1, p0, v4, p1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Landroid/view/ViewGroup$LayoutParams;Z)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 740
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto/16 :L1
  :L11
    move v0, v1
  .line 693
    goto/16 :L5
  :L12
  .line 696
    if-eqz p1, :L13
    move v0, v1
    goto :L6
  :L13
    move v0, v2
    goto :L6
  :L14
    move v3, v1
  .line 697
    goto :L7
  :L15
    move v2, v1
  .line 707
    goto :L10
  :L16
  .line 702
    move-exception v3
    goto :L9
.end method

.method applyExpanded()V
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L10
  .registers 7
  .prologue
    const/16 v3, 8
    const/4 v2, 0
  .line 744
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    if-nez v0, :L1
  :L0
  .line 763
    return-void
  :L1
  .line 747
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expanded:Z
    if-eqz v0, :L6
    move v0, v2
  :L2
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 748
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L3
  .line 749
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expanded:Z
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setActivated(Z)V
  :L3
  .line 752
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
  .line 753
    iget-object v1, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 754
    iget v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    iget-object v5, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v5, v5, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    if-ne v0, v5, :L7
    move v0, v3
  :L5
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L4
  :L6
    move v0, v3
  .line 747
    goto :L2
  :L7
    move v0, v2
  .line 754
    goto :L5
  :L8
  .line 757
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-eqz v0, :L0
  .line 758
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L9
    goto :L0
  :L10
  .line 760
    move-exception v0
    goto :L0
.end method

.method applyExpandedDup()V
  .registers 5
  .prologue
  .line 856
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
  .line 857
    iget-object v1, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 858
    iget v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v3, v3, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    if-ne v0, v3, :L2
    const/16 v0, 8
  :L1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
  :L2
    const/4 v0, 0
    goto :L1
  :L3
  .line 860
    return-void
.end method

.method beep()V
  .catch Ljava/lang/Throwable; { :L1 .. :L3 } :L6
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L9
  .catch Ljava/lang/Throwable; { :L5 .. :L8 } :L6
  .registers 5
  .prologue
  .line 239
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stopBeep()V
  .line 240
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepOn()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 268
    return-void
  :L1
  .line 244
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "volume_sound"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 245
    if-eqz v0, :L2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :L0
  :L2
  .line 248
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->isDefaultSound(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L7
  .line 249
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;
  :L3
    move-result-object v0
  .line 250
    if-eqz v0, :L7
  :L4
  .line 252
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepStream:I
    invoke-virtual { v0, v1 }, Landroid/media/Ringtone;->setStreamType(I)V
  :L5
  .line 256
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->ring:Landroid/media/Ringtone;
  .line 257
    invoke-virtual { v0 }, Landroid/media/Ringtone;->play()V
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stopR:Ljava/lang/Runnable;
    const-wide/16 v2, 1200
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L6
  .line 265
    move-exception v0
    goto :L0
  :L7
  .line 262
    new-instance v0, Landroid/media/ToneGenerator;
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepStream:I
    const/16 v2, 100
    invoke-direct { v0, v1, v2 }, Landroid/media/ToneGenerator;-><init>(II)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->tone:Landroid/media/ToneGenerator;
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->tone:Landroid/media/ToneGenerator;
    const/16 v1, 28
    invoke-virtual { v0, v1 }, Landroid/media/ToneGenerator;->startTone(I)Z
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stopR:Ljava/lang/Runnable;
    const-wide/16 v2, 150
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L8
    goto :L0
  :L9
  .line 253
    move-exception v1
    goto :L5
.end method

.method beepOn()Z
  .registers 4
  .prologue
  .line 208
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_volume_beep"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method build()V
  .catch Ljava/lang/Throwable; { :L9 .. :L10 } :L23
  .catch Ljava/lang/Throwable; { :L11 .. :L12 } :L29
  .registers 14
  .prologue
    const/4 v12, -1
    const/4 v11, -2
    const/high16 v10, 0x41000000
    const/4 v1, 1
    const/4 v2, 0
  .line 502
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v0, :L1
  :L0
  .line 609
    return-void
  :L1
  .line 505
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
  .line 506
    new-instance v5, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 507
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 508
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L16
  .line 509
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 510
    const v3, -13090232
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 511
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 512
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v6
    invoke-virtual { v5, v0, v3, v4, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 513
    const/high16 v0, 0x40400000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->setElevation(F)V
  :L2
  .line 517
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreOn()Z
    move-result v0
    if-eqz v0, :L17
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-nez v0, :L17
    move v0, v1
  :L3
  .line 518
    iput-object v5, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->cardV:Landroid/widget/LinearLayout;
  .line 519
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->transl:Z
  .line 520
    const/4 v3, 0
    iput-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->divV:Landroid/view/View;
  .line 521
    iget v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
    invoke-virtual { p0, v3, v2 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->newRow(IZ)Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
  .line 522
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    invoke-virtual { p0, v3, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->rowView(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 523
    if-eqz v0, :L8
  .line 524
    const/high16 v3, 0x41800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
  .line 525
    new-instance v4, Landroid/widget/ImageView;
    iget-object v7, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v7 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
  .line 526
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v4
    if-eqz v4, :L18
  .line 527
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 528
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const/high16 v4, 0x42400000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setMinimumWidth(I)V
  .line 529
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const/high16 v4, 0x42400000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setMinimumHeight(I)V
  :L4
  .line 534
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const v4, 2130838333
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 535
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    new-instance v4, Lcom/techno/technoui/themes/common/volume/VolumePanel$12;
    invoke-direct { v4, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$12;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 542
    new-instance v7, Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v7, v3 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 543
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v3
    if-eqz v3, :L19
    const v3, 536870911
  :L5
    invoke-virtual { v7, v3 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 545
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x3f800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    const/high16 v4, 0x42000000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-direct { v8, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v3
    if-eqz v3, :L20
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
  :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v4
    if-eqz v4, :L21
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
  :L7
    invoke-virtual { v8, v3, v2, v4, v2 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 548
    invoke-virtual { v6, v7, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 549
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v11, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 550
    iput-object v7, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->divV:Landroid/view/View;
  .line 551
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v3
    if-nez v3, :L8
  .line 554
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->transl:Z
  :L8
  .line 557
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v12, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v6, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 558
    new-instance v3, Landroid/widget/LinearLayout;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v3, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
  .line 559
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 560
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    const/16 v4, 8
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 561
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->clear()V
  .line 562
    if-eqz v0, :L27
  :L9
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v3, "phone"
    invoke-virtual { v0, v3 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getPhoneType()I
  :L10
    move-result v0
    if-eqz v0, :L22
    move v0, v1
  :L11
  .line 571
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "volume_link_notification"
    const/4 v6, 1
    invoke-static { v3, v4, v6 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L12
    move-result v3
    if-ne v3, v1, :L24
  :L13
  .line 575
    sget-object v4, Lcom/techno/technoui/themes/common/volume/VolumePanel;->EXTRA:[I
    array-length v6, v4
    move v3, v2
  :L14
    if-ge v3, v6, :L27
    aget v7, v4, v3
  .line 577
    if-nez v0, :L25
    const/4 v8, 2
    if-eq v7, v8, :L15
    const/4 v8, 5
    if-eq v7, v8, :L15
    if-nez v7, :L25
  :L15
  .line 575
    add-int/lit8 v3, v3, 1
    goto :L14
  :L16
  .line 515
    const v0, 2130838298
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
    goto/16 :L2
  :L17
    move v0, v2
  .line 517
    goto/16 :L3
  :L18
  .line 531
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v4, v3, v3, v3, v3 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 532
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    const v4, 2130838323
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto/16 :L4
  :L19
  .line 543
    const v3, 872415231
    goto/16 :L5
  :L20
    move v3, v2
  .line 547
    goto/16 :L6
  :L21
    move v4, v2
    goto/16 :L7
  :L22
    move v0, v2
  .line 565
    goto :L11
  :L23
  .line 566
    move-exception v0
    move v0, v1
    goto :L11
  :L24
    move v1, v2
  .line 571
    goto :L13
  :L25
  .line 580
    if-eqz v0, :L26
    if-eqz v1, :L26
    const/4 v8, 5
    if-eq v7, v8, :L15
  :L26
  .line 583
    invoke-virtual { p0, v7, v2 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->newRow(IZ)Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    move-result-object v7
  .line 584
    iget-object v8, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v8, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 585
    iget-object v8, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v7, v2 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->rowView(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
    move-result-object v7
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v9, v12, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v8, v7, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L15
  :L27
  .line 588
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v12, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 589
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iput v11, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 590
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L28
  .line 592
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v1
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 593
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setClipToPadding(Z)V
  .line 594
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  :L28
  .line 596
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v12, v11 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v5, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$13;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$13;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    goto/16 :L0
  :L29
  .line 572
    move-exception v3
    goto/16 :L13
.end method

.method bump()V
  .registers 5
  .prologue
  .line 766
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->hideR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 767
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->hideR:Ljava/lang/Runnable;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expanded:Z
    if-eqz v0, :L1
    const-wide/16 v0, 5000
  :L0
    invoke-virtual { v2, v3, v0, v1 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 768
    return-void
  :L1
  .line 767
    const-wide/16 v0, 3000
    goto :L0
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 294
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method dropTransl()V
  .registers 5
  .prologue
  .line 634
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->transl:Z
    if-nez v0, :L1
  :L0
  .line 648
    return-void
  :L1
  .line 637
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->transl:Z
  .line 638
    const/4 v0, 2
    new-array v0, v0, [I
    fill-array-data v0, :L2
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 639
    const-wide/16 v2, 400
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 640
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 641
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$14;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$14;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 647
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
  .line 638
  :L2
  .array-data 4
    0xd0
    0xff
  .end array-data
.end method

.method fadeOut()V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 773
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-nez v0, :L1
  :L0
  .line 793
    return-void
  :L1
  .line 776
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeGen:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeGen:I
  .line 778
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$17;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;I)V
  .line 786
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L2
  .line 788
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v3, 0x3fc00000
    invoke-direct { v2, v3 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 789
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    goto :L0
  :L2
  .line 791
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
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

.method hasVibrator()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    invoke-virtual { v0 }, Landroid/os/Vibrator;->hasVibrator()Z
  :L1
    move-result v0
  :L2
  .line 435
    return v0
  :L3
  .line 434
    move-exception v0
  .line 435
    const/4 v0, 0
    goto :L2
.end method

.method isDefaultSound(Ljava/lang/String;)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 221
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :L4
  :L0
  .line 222
    if-nez p1, :L3
  :L1
    move v1, v0
  :L2
  .line 224
    return v1
  :L3
    move v0, v1
  .line 222
    goto :L1
  :L4
  .line 224
    sget-object v2, Landroid/provider/Settings$System;->DEFAULT_RINGTONE_URI:Landroid/net/Uri;
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    sget-object v2, Landroid/provider/Settings$System;->DEFAULT_NOTIFICATION_URI:Landroid/net/Uri;
  .line 225
    invoke-virtual { v2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    sget-object v2, Landroid/provider/Settings$System;->DEFAULT_ALARM_ALERT_URI:Landroid/net/Uri;
  .line 226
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
  .line 213
    const-string v0, "android_51"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "theme"
    const-string v3, ""
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method l51Res(Ljava/lang/String;)I
  .registers 6
  .prologue
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "l51v_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "drawable"
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method moreOn()Z
  .registers 4
  .prologue
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "use_volume_more"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method newRow(IZ)Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
  .registers 10
  .prologue
    const/4 v6, 1
    const/high16 v5, 0x42400000
    const/4 v4, 0
  .line 298
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;-><init>()V
  .line 299
    iput p1, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
  .line 300
    const/high16 v0, 0x41800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
  .line 301
    new-instance v2, Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
  .line 302
    new-instance v2, Lcom/techno/technoui/themes/common/volume/VpSeek;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Lcom/techno/technoui/themes/common/volume/VpSeek;-><init>(Landroid/content/Context;)V
    iput-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
  .line 303
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreOn()Z
    move-result v2
    if-eqz v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v2
    if-nez v2, :L0
  .line 304
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    new-instance v3, Lcom/techno/technoui/themes/common/volume/VolumePanel$6;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$6;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
  .line 311
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v2
    if-eqz v2, :L1
  .line 313
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v2, v6 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 314
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v2, v4 }, Landroid/widget/ImageView;->setSoundEffectsEnabled(Z)V
  .line 315
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    new-instance v3, Lcom/techno/technoui/themes/common/volume/VolumePanel$7;
    invoke-direct { v3, p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$7;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L1
  .line 322
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v2
    if-eqz v2, :L4
  .line 323
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 324
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setMinimumWidth(I)V
  .line 325
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setMinimumHeight(I)V
  .line 326
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setL51(Z)V
  .line 327
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    new-instance v2, Lcom/techno/technoui/themes/common/volume/VolumePanel$8;
    invoke-direct { v2, p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$8;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;I)V
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setThumb(Landroid/graphics/drawable/Drawable;)V
  :L2
  .line 344
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 345
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v2
    if-eqz v2, :L3
  .line 346
    const/high16 v0, 0x41200000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
  :L3
  .line 348
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setThumbOffset(I)V
  .line 349
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v2, v0, v4, v0, v4 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setPadding(IIII)V
  .line 350
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    new-instance v2, Lcom/techno/technoui/themes/common/volume/VolumePanel$9;
    invoke-direct { v2, p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$9;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 378
    return-object v1
  :L4
  .line 339
    iget-object v2, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v2, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 340
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    const v2, 2130838323
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 341
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const v3, 2130838327
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 342
    iget-object v0, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const v3, 2130838332
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setThumb(Landroid/graphics/drawable/Drawable;)V
    goto :L2
.end method

.method openSound()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 652
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.SOUND_SETTINGS"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 653
    const/high16 v1, 0x14000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 654
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  .line 655
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeOut()V
  :L1
  .line 659
    return-void
  :L2
  .line 656
    move-exception v0
    goto :L1
.end method

.method params()Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
  .line 796
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L2
    const/high16 v0, 0x43ac0000
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 797
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v2, -2
    const/16 v3, 2032
    const v4, 262184
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 798
    const/16 v1, 49
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 800
    const/high16 v1, 0x1030000
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
  .line 801
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v1
    if-eqz v1, :L3
    const/4 v1, 0
  :L1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 802
    return-object v0
  :L2
  .line 796
    const/high16 v0, 0x43f00000
    goto :L0
  :L3
  .line 801
    const/high16 v1, 0x42a00000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v1
    goto :L1
.end method

.method prefs()Landroid/content/SharedPreferences;
  .registers 2
  .prologue
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method remove()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v2, 0
  .line 806
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-eqz v0, :L2
  .line 807
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
  :L0
  .line 809
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 810
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L1
  .line 814
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
  .line 815
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expanded:Z
  .line 816
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->forced:I
  :L2
  .line 818
    return-void
  :L3
  .line 811
    move-exception v0
    goto :L1
.end method

.method rowView(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;Z)Landroid/widget/LinearLayout;
  .registers 14
  .prologue
    const/high16 v10, 0x3f800000
    const/4 v9, -1
    const/4 v8, -2
    const/high16 v1, 0x41000000
    const/4 v7, 0
  .line 382
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 383
    invoke-virtual { v2, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 384
    const/16 v0, 19
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 385
    iget-object v0, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v8, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 386
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v8, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 387
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L3
    move v0, v1
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v0
    invoke-virtual { v3, v7, v7, v0, v7 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 388
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    if-ne p1, v0, :L4
  .line 390
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v4 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 391
    iget-object v4, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v6, 16
    invoke-direct { v5, v9, v8, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v4, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 392
    new-instance v4, Landroid/widget/TextView;
    iget-object v5, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v5 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
  .line 393
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    const/high16 v5, 0x41600000
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 394
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    invoke-virtual { v4, v9 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 395
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v5
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v6
    invoke-virtual { v4, v5, v7, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 396
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    const/4 v5, 1
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 397
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 398
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    const/16 v5, 8
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 399
    iget-object v4, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v6, 16
    invoke-direct { v5, v9, v8, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v4, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 400
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 404
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    if-ne p1, v0, :L2
  .line 406
    new-instance v0, Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v3 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secDiv:Landroid/view/View;
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secDiv:Landroid/view/View;
    const v3, 536870911
    invoke-virtual { v0, v3 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 408
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 1
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    const/high16 v4, 0x42000000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-direct { v0, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 409
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v1
    invoke-virtual { v0, v3, v7, v1, v7 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 410
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secDiv:Landroid/view/View;
    invoke-virtual { v2, v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 411
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    const-string v1, "ic_ringer_audible"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51Res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$10;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$10;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x42400000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v3
    const/high16 v4, 0x42400000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->dp(F)I
    move-result v4
    invoke-direct { v1, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 421
    iput-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
  .line 422
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->syncSecondary()V
  :L2
  .line 424
    return-object v2
  :L3
  .line 387
    const/high16 v0, 0x41800000
    goto/16 :L0
  :L4
  .line 402
    iget-object v0, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L1
.end method

.method sched(I)V
  .registers 6
  .prologue
  .line 230
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepOn()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 236
    return-void
  :L1
  .line 233
    iput p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepStream:I
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->beepR:Ljava/lang/Runnable;
    const-wide/16 v2, 300
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method setTransl(I)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 5
  .prologue
    const/high16 v2, 0x437f0000
  :L0
  .line 615
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->cardV:Landroid/widget/LinearLayout;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->cardV:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L1
  .line 616
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->cardV:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L1
  .line 618
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L2
  .line 619
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    int-to-float v1, p1
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 620
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L2
  .line 621
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L2
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->divV:Landroid/view/View;
    if-eqz v0, :L3
  .line 625
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->divV:Landroid/view/View;
    int-to-float v1, p1
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  :L3
  .line 630
    return-void
  :L4
  .line 627
    move-exception v0
    goto :L3
.end method

.method show()V
  .catch Ljava/lang/Throwable; { :L5 .. :L7 } :L13
  .registers 8
  .prologue
    const/4 v6, 0
    const/4 v2, 0
    const/4 v1, 1
    const/high16 v3, 0x3f800000
    const/4 v5, 0
  .line 821
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-nez v0, :L0
  .line 822
    iput-object v6, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
  :L0
  .line 825
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L8
    move v0, v1
  :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreOn()Z
    move-result v4
    if-eqz v4, :L9
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v4
    if-nez v4, :L9
  :L2
    if-eq v0, v1, :L3
  .line 826
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->remove()V
  .line 827
    iput-object v6, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
  :L3
  .line 829
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->build()V
  .line 830
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
    iput v1, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
  .line 831
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->syncSecondary()V
  .line 832
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->update()V
  .line 833
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->applyExpandedDup()V
  .line 834
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeGen:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->fadeGen:I
  .line 835
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 836
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-nez v0, :L10
  .line 837
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v5 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 838
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v5 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  :L4
  .line 842
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
    if-nez v0, :L7
  :L5
  .line 844
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 845
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->attached:Z
  .line 846
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v4, 150
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
  .line 847
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L12
    const/high16 v0, 0x3fc00000
  :L6
    invoke-direct { v2, v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  :L7
  .line 852
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->bump()V
  .line 853
    return-void
  :L8
    move v0, v2
  .line 825
    goto :L1
  :L9
    move v1, v2
    goto :L2
  :L10
  .line 839
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getAlpha()F
    move-result v0
    cmpg-float v0, v0, v3
    if-ltz v0, :L11
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getTranslationY()F
    move-result v0
    cmpl-float v0, v0, v5
    if-eqz v0, :L4
  :L11
  .line 840
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v4, 120
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto :L4
  :L12
    move v0, v3
  .line 847
    goto :L6
  :L13
  .line 848
    move-exception v0
    goto :L7
.end method

.method startSecondary()V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 473
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    if-nez v1, :L1
  :L0
  .line 499
    return-void
  :L1
  .line 476
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 477
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->bump()V
  :L2
  .line 478
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L4
  .line 479
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 480
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    if-eq v1, v2, :L3
  .line 481
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const-wide/16 v2, 200
    invoke-virtual { v1, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L3
  .line 478
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 484
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getX()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getX()F
    move-result v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationXBy(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 0x3fc00000
    invoke-direct { v1, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 485
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 133
  .line 486
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 267
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;-><init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
  .line 487
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 498
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L0
.end method

.method stopBeep()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v2, 0
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->h:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stopR:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->tone:Landroid/media/ToneGenerator;
  .line 273
    if-eqz v0, :L1
  .line 274
    iput-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->tone:Landroid/media/ToneGenerator;
  :L0
  .line 276
    invoke-virtual { v0 }, Landroid/media/ToneGenerator;->stopTone()V
  .line 277
    invoke-virtual { v0 }, Landroid/media/ToneGenerator;->release()V
  :L1
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->ring:Landroid/media/Ringtone;
  .line 283
    if-eqz v0, :L3
  .line 284
    iput-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->ring:Landroid/media/Ringtone;
  :L2
  .line 286
    invoke-virtual { v0 }, Landroid/media/Ringtone;->stop()V
  :L3
  .line 291
    return-void
  :L4
  .line 287
    move-exception v0
    goto :L3
  :L5
  .line 278
    move-exception v0
    goto :L1
.end method

.method suppressor()Landroid/content/ComponentName;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 8
  .prologue
    const/4 v1, 0
  :L0
  .line 865
    const-string v0, "android.os.ServiceManager"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    const-string v2, "getService"
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    const/4 v4, 0
    const-class v5, Ljava/lang/String;
    aput-object v5, v3, v4
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v2, 0
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    const-string v5, "notification"
    aput-object v5, v3, v4
  .line 866
    invoke-virtual { v0, v2, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 867
    const-string v2, "android.app.INotificationManager$Stub"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
    const-string v3, "asInterface"
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Class;
    const/4 v5, 0
    const-class v6, Landroid/os/IBinder;
    aput-object v6, v4, v5
  .line 868
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    const/4 v3, 0
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v5, 0
    aput-object v0, v4, v5
    invoke-virtual { v2, v3, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 869
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-string v3, "getEffectsSuppressor"
    const/4 v4, 0
    new-array v4, v4, [Ljava/lang/Class;
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v2, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/ComponentName;
  :L1
  .line 871
    return-object v0
  :L2
  .line 870
    move-exception v0
    move-object v0, v1
  .line 871
    goto :L1
.end method

.method suppressorCaption(Landroid/content/ComponentName;)Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 877
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  .line 878
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    move-result-object v1
  .line 879
    if-eqz v1, :L4
  .line 880
    invoke-virtual { v1, v0 }, Landroid/content/pm/ServiceInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 881
    if-eqz v0, :L4
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :L4
  .line 882
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
  :L1
    move-result-object v0
  :L2
  .line 888
    return-object v0
  :L3
  .line 885
    move-exception v0
  :L4
  .line 888
    invoke-virtual { p1 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method syncSecondary()V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 454
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    if-nez v0, :L1
  :L0
  .line 469
    return-void
  :L1
  .line 457
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    const/4 v2, 2
    if-eq v0, v2, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    const/4 v2, 5
    if-eq v0, v2, :L5
    const/4 v0, 1
  :L2
  .line 458
    if-eqz v0, :L6
    move v0, v1
  :L3
  .line 459
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 460
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secDiv:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
    if-eqz v0, :L0
  :L4
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L0
  .line 463
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->mainRow:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 464
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 465
    const/high16 v2, 0x3f800000
    invoke-virtual { v0, v2 }, Landroid/view/View;->setAlpha(F)V
  .line 466
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/view/View;->setTranslationX(F)V
  .line 462
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
    move v0, v1
  .line 457
    goto :L2
  :L6
  .line 458
    const/16 v0, 8
    goto :L3
.end method

.method toggleMore()V
  .registers 3
  .prologue
    const/16 v1, 8
  .line 663
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expanded:Z
    if-eqz v0, :L1
  :L0
  .line 675
    return-void
  :L1
  .line 666
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->expanded:Z
  .line 667
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    if-eqz v0, :L2
  .line 668
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->moreBtn:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L2
  .line 670
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->divV:Landroid/view/View;
    if-eqz v0, :L3
  .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->divV:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L3
  .line 673
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->applyExpanded()V
  .line 674
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->bump()V
    goto :L0
.end method

.method toggleRinger(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .catch Ljava/lang/Throwable; { :L3 .. :L5 } :L6
  .registers 5
  .prologue
    const/4 v0, 2
  .line 440
    iget v1, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    if-eq v1, v0, :L0
    iget v1, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    const/4 v2, 5
    if-ne v1, v2, :L1
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->hasVibrator()Z
    move-result v1
    if-nez v1, :L2
  :L1
  .line 450
    return-void
  :L2
  .line 443
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->bump()V
  :L3
  .line 445
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v2
    if-ne v2, v0, :L4
    const/4 v0, 1
  :L4
    invoke-virtual { v1, v0 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L5
  .line 449
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->updateIcon(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
    goto :L1
  :L6
  .line 446
    move-exception v0
    goto :L5
.end method

.method update()V
  .registers 3
  .prologue
  .line 908
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->updateRow(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .line 909
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v0
    if-eqz v0, :L0
  .line 910
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->updateSuppressor()V
  :L0
  .line 912
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extras:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
  .line 913
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->updateRow(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
    goto :L1
  :L2
  .line 915
    return-void
.end method

.method updateIcon(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .registers 9
  .prologue
    const/4 v6, 5
    const/4 v5, 4
    const/4 v4, 2
    const/4 v1, 1
  .line 929
    iget v3, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
  .line 930
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v0, v3 }, Landroid/media/AudioManager;->getStreamVolume(I)I
    move-result v0
    if-nez v0, :L4
    move v0, v1
  :L0
  .line 932
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51()Z
    move-result v2
    if-eqz v2, :L13
  .line 934
    if-eq v3, v4, :L1
    if-ne v3, v6, :L8
  :L1
  .line 935
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v2
  .line 936
    if-ne v2, v1, :L5
    const-string v2, "ic_ringer_vibrate"
  :L2
  .line 944
    if-eqz v2, :L13
  .line 945
    iget-object v0, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51Res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L3
  .line 962
    return-void
  :L4
  .line 930
    const/4 v0, 0
    goto :L0
  :L5
  .line 936
    if-eqz v2, :L6
    if-eqz v0, :L7
  :L6
    const-string v2, "ic_ringer_mute"
    goto :L2
  :L7
    const-string v2, "ic_ringer_audible"
    goto :L2
  :L8
  .line 937
    if-ne v3, v5, :L10
  .line 938
    if-eqz v0, :L9
    const-string v2, "ic_audio_alarm_mute"
    goto :L2
  :L9
    const-string v2, "ic_audio_alarm"
    goto :L2
  :L10
  .line 939
    if-nez v3, :L11
  .line 940
    const/4 v2, 0
    goto :L2
  :L11
  .line 942
    if-eqz v0, :L12
    const-string v2, "ic_audio_vol_mute"
    goto :L2
  :L12
    const-string v2, "ic_audio_vol"
    goto :L2
  :L13
  .line 949
    if-ne v3, v4, :L17
  .line 950
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    invoke-virtual { v2 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v2
  .line 951
    if-ne v2, v1, :L15
    const v0, 2130838308
  :L14
  .line 961
    iget-object v1, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L3
  :L15
  .line 951
    if-eqz v0, :L16
    const v0, 2130838306
    goto :L14
  :L16
    const v0, 2130838304
    goto :L14
  :L17
  .line 952
    if-ne v3, v6, :L19
  .line 953
    if-eqz v0, :L18
    const v0, 2130838316
    goto :L14
  :L18
    const v0, 2130838314
    goto :L14
  :L19
  .line 954
    if-ne v3, v5, :L21
  .line 955
    if-eqz v0, :L20
    const v0, 2130838312
    goto :L14
  :L20
    const v0, 2130838311
    goto :L14
  :L21
  .line 956
    if-nez v3, :L22
  .line 957
    const v0, 2130838310
    goto :L14
  :L22
  .line 959
    if-eqz v0, :L23
    const v0, 2130838302
    goto :L14
  :L23
    const v0, 2130838300
    goto :L14
.end method

.method updateRow(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .registers 5
  .prologue
  .line 918
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    iget v1, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->getStreamMaxVolume(I)I
    move-result v0
  .line 919
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->am:Landroid/media/AudioManager;
    iget v2, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    invoke-virtual { v1, v2 }, Landroid/media/AudioManager;->getStreamVolume(I)I
    move-result v1
  .line 920
    iget v2, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    if-nez v2, :L0
  .line 921
    add-int/lit8 v0, v0, 1
  :L0
  .line 923
    iget-object v2, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setMax(I)V
  .line 924
    iget-object v0, p1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setProgress(I)V
  .line 925
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->updateIcon(Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;)V
  .line 926
    return-void
.end method

.method updateSuppressor()V
  .registers 5
  .prologue
    const/16 v3, 8
    const/4 v2, 0
  .line 892
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    if-nez v0, :L1
  :L0
  .line 905
    return-void
  :L1
  .line 895
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    const/4 v1, 2
    if-eq v0, v1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
    const/4 v1, 5
    if-ne v0, v1, :L4
  :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->suppressor()Landroid/content/ComponentName;
    move-result-object v0
  :L3
  .line 896
    if-nez v0, :L5
  .line 897
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setVisibility(I)V
  .line 898
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
  :L4
  .line 895
    const/4 v0, 0
    goto :L3
  :L5
  .line 900
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->seek:Lcom/techno/technoui/themes/common/volume/VpSeek;
    invoke-virtual { v1, v3 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setVisibility(I)V
  .line 901
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 902
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->supView:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Muted by "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->suppressorCaption(Landroid/content/ComponentName;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 903
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->icon:Landroid/widget/ImageView;
    const-string v1, "ic_ringer_mute"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->l51Res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L0
.end method
