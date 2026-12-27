.class public final Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
.source "Lock22.java"

.field private final am:Landroid/media/AudioManager;

.field private amPm:Landroid/widget/TextView;

.field private final c:Landroid/content/Context;

.field private carrier:Landroid/widget/TextView;

.field private date:Landroid/widget/TextView;

.field private emergency:Landroid/widget/TextView;

.field private final gb:Z

.field private final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private pend1:Ljava/lang/Runnable;

.field private pend2:Ljava/lang/Runnable;

.field private final pre:Ljava/lang/String;

.field private screenLocked:Landroid/widget/TextView;

.field private selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;

.field private silentMode:Z

.field private status1:Landroid/widget/TextView;

.field private status2:Landroid/widget/TextView;

.field private final tick:Landroid/content/BroadcastReceiver;

.field private timeDisplay:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Z)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .registers 9
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 48
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 31
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$1;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tick:Landroid/content/BroadcastReceiver;
  .line 49
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 50
    iput-boolean p3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->gb:Z
  .line 51
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->gb:Z
    if-eqz v0, :L4
    const-string v0, "l23_"
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
  .line 52
    invoke-static { p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->scaled(Landroid/content/Context;)Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
  .line 53
    const-string v0, "audio"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->am:Landroid/media/AudioManager;
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->am:Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
    const/4 v3, 2
    if-eq v0, v3, :L5
    move v0, v1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
  .line 55
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->build()V
  .line 56
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->setFocusable(Z)V
  .line 57
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->setFocusableInTouchMode(Z)V
  :L2
  .line 59
    const-class v0, Landroid/view/View;
    const-string v1, "setDefaultFocusHighlightEnabled"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v4, v2, v3
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    aput-object v3, v1, v2
    invoke-virtual { v0, p0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L3
  .line 63
    return-void
  :L4
  .line 51
    const-string v0, "l22_"
    goto :L0
  :L5
    move v0, v2
  .line 54
    goto :L1
  :L6
  .line 60
    move-exception v0
    goto :L3
.end method

.method private build()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .registers 13
  .prologue
    const/high16 v11, 0x41000000
    const/high16 v10, 0x40800000
    const/4 v9, 3
    const/4 v8, 1
    const/4 v7, -2
  .line 89
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  .line 90
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "jog_tab_left_unlock"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "jog_tab_left_confirm_green"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 91
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "jog_tab_bar_left_unlock"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "jog_tab_bar_left_end_confirm_green"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 92
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "jog_tab_right_sound_on"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "jog_tab_right_confirm_yellow"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 93
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "jog_tab_bar_right_sound_on"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "jog_tab_bar_right_end_confirm_yellow"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 94
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "jog_tab_right_sound_off"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "jog_tab_right_confirm_gray"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 95
    sget-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "jog_tab_bar_right_sound_off"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "jog_tab_bar_right_end_confirm_gray"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 97
    new-instance v1, Landroid/widget/RelativeLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-direct { v1, v0 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 98
    const/high16 v0, 0x70000000
    invoke-virtual { v1, v0 }, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V
  .line 99
    invoke-virtual { v1, v8 }, Landroid/widget/RelativeLayout;->setGravity(I)V
  .line 101
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->gb:Z
    if-eqz v0, :L5
    const/high16 v0, 0x41900000
  :L0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setId(I)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    const/16 v2, 85
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setSelected(Z)V
  .line 107
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 108
    const/16 v2, 10
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 109
    const/16 v2, 11
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 110
    const/high16 v2, 0x41200000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 111
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 112
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 114
    const/high16 v0, 0x41600000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->emergency:Landroid/widget/TextView;
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->emergency:Landroid/widget/TextView;
    const/4 v2, 2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->emergency:Landroid/widget/TextView;
    const-string v2, "Emergency calls only"
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 117
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 118
    invoke-virtual { v0, v9, v8 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 119
    const/16 v2, 11
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 120
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 121
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->emergency:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 124
    new-instance v0, Landroid/widget/RelativeLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-direct { v0, v2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 125
    invoke-virtual { v0, v9 }, Landroid/widget/RelativeLayout;->setId(I)V
  .line 126
    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->gb:Z
    if-nez v2, :L1
  .line 127
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v5
    invoke-virtual { v0, v2, v3, v4, v5 }, Landroid/widget/RelativeLayout;->setPadding(IIII)V
  :L1
  .line 129
    const/high16 v2, 0x42900000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
  .line 130
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    const/16 v3, 31
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setId(I)V
  .line 131
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    invoke-virtual { v2, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 132
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 133
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    const/high16 v3, 0x40400000
    const/4 v4, 0
    const/4 v5, 0
    const/high16 v6, 0xc0000000
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
  :L2
  .line 135
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v3
    const-string v4, "Clockopia.ttf"
    invoke-static { v3, v4 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L3
  .line 138
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v2
  .line 139
    const/high16 v3, 0x41200000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 140
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    invoke-virtual { v0, v3, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 141
    const/high16 v2, 0x41b00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
  .line 142
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
    invoke-virtual { v2, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 143
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 144
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
    const/high16 v3, 0x40400000
    const/4 v4, 0
    const/4 v5, 0
    const/high16 v6, 0xc0000000
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
  .line 145
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 146
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v2
  .line 147
    const/16 v3, 31
    invoke-virtual { v2, v8, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 148
    const/4 v3, 4
    const/16 v4, 31
    invoke-virtual { v2, v3, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 149
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 150
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
    invoke-virtual { v0, v3, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 151
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v2
  .line 152
    invoke-virtual { v2, v9, v8 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 153
    const/high16 v3, 0x42500000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 154
    const/high16 v3, 0x41a00000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 155
    iget-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->gb:Z
    if-eqz v3, :L4
  .line 156
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  :L4
  .line 158
    invoke-virtual { v1, v0, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 160
    const/high16 v0, 0x41900000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->date:Landroid/widget/TextView;
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->date:Landroid/widget/TextView;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 162
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 163
    invoke-virtual { v0, v9, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 164
    const/high16 v2, 0x41c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 165
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 167
    const/high16 v0, 0x41900000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
  .line 168
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    const/4 v2, 5
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-direct { p0, v10 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 170
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 171
    const/4 v2, 4
    invoke-virtual { v0, v9, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 172
    invoke-direct { p0, v10 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 173
    const/high16 v2, 0x41c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 174
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 176
    const/high16 v0, 0x41900000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    const/4 v2, 6
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-direct { p0, v10 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 179
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 180
    const/4 v2, 5
    invoke-virtual { v0, v9, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 181
    invoke-direct { p0, v10 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 182
    const/high16 v2, 0x41c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 183
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 185
    const/high16 v0, 0x41900000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tv(F)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->screenLocked:Landroid/widget/TextView;
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->screenLocked:Landroid/widget/TextView;
    const/4 v2, 7
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->screenLocked:Landroid/widget/TextView;
    invoke-direct { p0, v10 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 188
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 189
    const/4 v2, 6
    invoke-virtual { v0, v9, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 190
    const/high16 v2, 0x41400000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 191
    const/high16 v2, 0x41c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 192
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->screenLocked:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 194
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    const/4 v2, 0
    invoke-virtual { v0, v8, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setHoldAfterTrigger(ZZ)V
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    const-string v2, "Unlock"
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setLeftHintText(Ljava/lang/CharSequence;)V
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "ic_jog_dial_unlock"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "jog_tab_target_green"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "jog_tab_bar_left_unlock"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  .line 198
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v4
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "jog_tab_left_unlock"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v5
  .line 197
    invoke-virtual { v0, v2, v3, v4, v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setLeftTabResources(IIII)V
  .line 199
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->updateRightTab()V
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setOnTriggerListener(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;)V
  .line 201
    const/4 v0, -1
    invoke-direct { p0, v0, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 202
    const/16 v2, 12
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 203
    const/high16 v2, 0x42a00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 204
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 206
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -1
    const/4 v3, -1
    invoke-direct { v0, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 207
    return-void
  :L5
  .line 101
    const/high16 v0, 0x41b00000
    goto/16 :L0
  :L6
  .line 136
    move-exception v2
    goto/16 :L3
.end method

.method private d()F
  .registers 2
  .prologue
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    return v0
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 70
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->d()F
    move-result v0
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method private lp(II)Landroid/widget/RelativeLayout$LayoutParams;
  .registers 4
  .prologue
  .line 85
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v0, p1, p2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method private rid(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private static scaled(Landroid/content/Context;)Landroid/content/Context;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 39
    new-instance v0, Landroid/content/res/Configuration;
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V
  .line 40
    invoke-static { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->design(Landroid/content/Context;)F
    move-result v1
    const/high16 v2, 0x43200000
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, v0, Landroid/content/res/Configuration;->densityDpi:I
  .line 41
    invoke-virtual { p0, v0 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
  :L1
    move-result-object p0
  :L2
  .line 43
    return-object p0
  :L3
  .line 42
    move-exception v0
    goto :L2
.end method

.method private toast(Ljava/lang/String;II)V
  .registers 12
  .prologue
    const/4 v1, 0
  .line 344
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->screenLocked:Landroid/widget/TextView;
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend1:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 346
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend1:Ljava/lang/Runnable;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 347
    iput-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend1:Ljava/lang/Runnable;
  :L0
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend2:Ljava/lang/Runnable;
    if-eqz v0, :L1
  .line 350
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend2:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend2:Ljava/lang/Runnable;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 352
    iput-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend2:Ljava/lang/Runnable;
  :L1
  .line 354
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v6
  .line 355
    invoke-virtual { v2 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v7
  .line 356
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;
    move-object v1, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$2;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;Landroid/widget/TextView;Ljava/lang/String;II)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend1:Ljava/lang/Runnable;
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend1:Ljava/lang/Runnable;
    const-wide/16 v4, 0
    invoke-virtual { v2, v0, v4, v5 }, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 364
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;
    invoke-direct { v0, p0, v2, v6, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$3;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;Landroid/widget/TextView;Ljava/lang/CharSequence;Landroid/content/res/ColorStateList;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend2:Ljava/lang/Runnable;
  .line 371
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pend2:Ljava/lang/Runnable;
    const-wide/16 v4, 3500
    invoke-virtual { v2, v0, v4, v5 }, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 372
    return-void
.end method

.method private tv(F)Landroid/widget/TextView;
  .registers 4
  .prologue
  .line 78
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 79
    const/4 v1, 2
    invoke-virtual { v0, v1, p1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 80
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 81
    return-object v0
.end method

.method private updateRightTab()V
  .registers 7
  .prologue
    const/4 v0, 1
  .line 210
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v1, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->am:Landroid/media/AudioManager;
    invoke-virtual { v1 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v1
    if-ne v1, v0, :L5
  :L0
  .line 211
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 212
    iget-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v3, :L7
    if-eqz v0, :L6
    const-string v0, "ic_jog_dial_vibrate_on"
  :L1
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 213
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v0, :L8
    const-string v0, "jog_tab_target_yellow"
  :L2
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
  .line 214
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v0, :L9
    const-string v0, "jog_tab_bar_right_sound_on"
  :L3
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v4
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
  .line 215
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v0, :L10
    const-string v0, "jog_tab_right_sound_on"
  :L4
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v0
  .line 211
    invoke-virtual { v1, v2, v3, v4, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setRightTabResources(IIII)V
  .line 216
    return-void
  :L5
  .line 210
    const/4 v0, 0
    goto :L0
  :L6
  .line 212
    const-string v0, "ic_jog_dial_sound_off"
    goto :L1
  :L7
    const-string v0, "ic_jog_dial_sound_on"
    goto :L1
  :L8
  .line 213
    const-string v0, "jog_tab_target_gray"
    goto :L2
  :L9
  .line 214
    const-string v0, "jog_tab_bar_right_sound_off"
    goto :L3
  :L10
  .line 215
    const-string v0, "jog_tab_right_sound_off"
    goto :L4
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 385
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 386
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 387
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 388
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 389
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 390
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 391
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 392
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->refresh()V
  .line 393
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->requestFocus()Z
  .line 394
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 398
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 404
    return-void
  :L2
  .line 401
    move-exception v0
    goto :L1
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 5
  .prologue
    const/4 v1, 2
  .line 336
    if-ne p2, v1, :L2
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->am:Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
    if-eq v0, v1, :L3
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
  .line 338
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->selector:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v0, :L4
    const-string v0, "Sound on"
  :L1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setRightHintText(Ljava/lang/CharSequence;)V
  :L2
  .line 340
    return-void
  :L3
  .line 337
    const/4 v0, 0
    goto :L0
  :L4
  .line 338
    const-string v0, "Sound off"
    goto :L1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 376
    const/16 v0, 82
    if-ne p1, v0, :L1
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 378
    const/4 v0, 1
  :L0
  .line 380
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method public onTrigger(Landroid/view/View;I)V
  .catch Ljava/lang/Throwable; { :L3 .. :L6 } :L15
  .catch Ljava/lang/Throwable; { :L13 .. :L14 } :L15
  .registers 8
  .prologue
    const/4 v0, 2
    const/4 v2, 0
    const/4 v1, 1
  .line 315
    if-ne p2, v1, :L1
  .line 316
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  :L0
  .line 333
    return-void
  :L1
  .line 317
    if-ne p2, v0, :L0
  .line 318
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-nez v0, :L10
    move v0, v1
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
  :L3
  .line 320
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v0, :L13
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "vibrate_in_silent"
    const/4 v4, 1
    invoke-static { v0, v3, v4 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v1, :L11
    move v0, v1
  :L4
  .line 322
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->am:Landroid/media/AudioManager;
    if-eqz v0, :L12
  :L5
    invoke-virtual { v3, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L6
  .line 329
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->updateRightTab()V
  .line 330
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v0, :L16
    const-string v0, "Sound is OFF"
  :L7
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v1, :L17
    const/4 v1, -1
  :L8
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 331
    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->silentMode:Z
    if-eqz v2, :L18
    const-string v2, "ic_lock_ringer_off"
  :L9
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
  .line 330
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->toast(Ljava/lang/String;II)V
    goto :L0
  :L10
    move v0, v2
  .line 318
    goto :L2
  :L11
    move v0, v2
  .line 321
    goto :L4
  :L12
    move v1, v2
  .line 322
    goto :L5
  :L13
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->am:Landroid/media/AudioManager;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L14
    goto :L6
  :L15
  .line 326
    move-exception v0
    goto :L6
  :L16
  .line 330
    const-string v0, "Sound is ON"
    goto :L7
  :L17
    const v1, -1666288
    goto :L8
  :L18
  .line 331
    const-string v2, "ic_lock_ringer_on"
    goto :L9
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L43
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L28
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L33
  .catch Ljava/lang/Throwable; { :L10 .. :L12 } :L37
  .catch Ljava/lang/Throwable; { :L22 .. :L26 } :L28
  .catch Ljava/lang/Throwable; { :L30 .. :L32 } :L33
  .catch Ljava/lang/Throwable; { :L34 .. :L36 } :L37
  .registers 11
  .prologue
    const/16 v9, 100
    const/4 v8, 4
    const/4 v2, 1
    const/4 v3, 0
    const/4 v4, 0
  .line 219
    new-instance v1, Ljava/util/Date;
    invoke-direct { v1 }, Ljava/util/Date;-><init>()V
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v5
  .line 221
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->timeDisplay:Landroid/widget/TextView;
    if-eqz v5, :L18
    const-string v0, "k:mm"
  :L0
    invoke-static { v0, v1 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 222
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->amPm:Landroid/widget/TextView;
    if-eqz v5, :L19
    const-string v0, ""
  :L1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 223
    const-string v0, "EEEE, MMMM d"
  :L2
  .line 225
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v6
    const-string v7, "EEEEMMMMd"
    invoke-static { v6, v7 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
  :L3
    move-result-object v0
  :L4
  .line 229
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->date:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L5
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 234
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v6
  .line 235
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v1
  .line 236
    if-ne v6, v2, :L21
  .line 237
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L20
    const-string v0, "No SIM card."
  :L6
  .line 255
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->carrier:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 256
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->emergency:Landroid/widget/TextView;
    if-eqz v2, :L29
    move v0, v3
  :L7
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L8
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    const/4 v1, 0
    new-instance v2, Landroid/content/IntentFilter;
    const-string v6, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v6 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 261
    if-eqz v0, :L46
  .line 262
    const-string v1, "level"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v1
    mul-int/lit8 v1, v1, 100
    const/4 v2, 1
    const-string v6, "scale"
    const/16 v7, 100
    invoke-virtual { v0, v6, v7 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v6
    invoke-static { v2, v6 }, Ljava/lang/Math;->max(II)I
    move-result v2
    div-int/2addr v1, v2
  .line 263
    const-string v2, "plugged"
    const/4 v6, 0
    invoke-virtual { v0, v2, v6 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L31
  .line 264
    if-lt v1, v9, :L30
    const-string v0, "Charged."
  :L9
    move-object v1, v0
  :L10
  .line 274
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 21
    if-lt v0, v2, :L35
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    const-string v2, "alarm"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 276
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v2
  .line 277
    if-eqz v2, :L45
  .line 278
    if-eqz v5, :L34
    const-string v0, "E kk:mm"
  :L11
    invoke-virtual { v2 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v6
    invoke-static { v0, v6, v7 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
  :L12
    move-result-object v0
  :L13
  .line 286
    if-eqz v0, :L44
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :L44
    move-object v5, v4
  :L14
  .line 289
    if-nez v1, :L38
    move-object v2, v4
  :L15
  .line 290
    if-nez v5, :L39
    move-object v0, v4
  :L16
  .line 291
    if-nez v1, :L40
    if-nez v5, :L40
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setVisibility(I)V
  :L17
  .line 312
    return-void
  :L18
  .line 221
    const-string v0, "h:mm"
    goto/16 :L0
  :L19
  .line 222
    const-string v0, "aa"
    invoke-static { v0, v1 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L20
    move-object v0, v1
  .line 237
    goto/16 :L6
  :L21
  .line 239
    const/4 v7, 2
    if-ne v6, v7, :L23
  :L22
  .line 240
    const-string v0, "SIM card is locked."
    goto/16 :L6
  :L23
  .line 243
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimOperatorName()Ljava/lang/String;
    move-result-object v0
  .line 244
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L25
  .line 245
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L24
    const-string v0, "No service."
  :L24
    move v2, v3
    goto/16 :L6
  :L25
  .line 246
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L27
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L27
  .line 247
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "|"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
  :L26
    move-result-object v0
    move v2, v3
    goto/16 :L6
  :L27
    move v2, v3
    move-object v0, v1
  .line 249
    goto/16 :L6
  :L28
  .line 252
    move-exception v0
    move v2, v3
    move-object v0, v4
    goto/16 :L6
  :L29
  .line 256
    const/16 v0, 8
    goto/16 :L7
  :L30
  .line 264
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Charging ("
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L9
  :L31
  .line 265
    const/16 v0, 20
    if-gt v1, v0, :L46
  .line 266
    const-string v0, "Connect your charger."
  :L32
    goto/16 :L9
  :L33
  .line 269
    move-exception v0
    move-object v1, v4
    goto/16 :L10
  :L34
  .line 278
    const-string v0, "E h:mm aa"
    goto/16 :L11
  :L35
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "next_alarm_formatted"
    invoke-static { v0, v2 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L36
    move-result-object v0
    goto/16 :L13
  :L37
  .line 283
    move-exception v0
    move-object v0, v4
    goto/16 :L13
  :L38
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v6, "ic_lock_idle_charging"
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    move-object v2, v0
    goto/16 :L15
  :L39
  .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v7, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->pre:Ljava/lang/String;
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "ic_lock_idle_alarm"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-direct { p0, v6 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->rid(Ljava/lang/String;)I
    move-result v6
    invoke-virtual { v0, v6 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto/16 :L16
  :L40
  .line 294
    if-nez v5, :L41
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v4, v4, v4 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto/16 :L17
  :L41
  .line 299
    if-nez v1, :L42
  .line 300
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 301
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v1, v8 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 302
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 303
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v4, v4, v4 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto/16 :L17
  :L42
  .line 305
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v6, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 306
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v6, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 307
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 308
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status1:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v4, v4, v4 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 309
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 310
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->status2:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v4, v4, v4 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto/16 :L17
  :L43
  .line 226
    move-exception v6
    goto/16 :L4
  :L44
    move-object v5, v0
    goto/16 :L14
  :L45
    move-object v0, v4
    goto/16 :L13
  :L46
    move-object v0, v4
    goto/16 :L9
.end method
