.class public final Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
.source "Lock20.java"

.field private final am:Landroid/media/AudioManager;

.field private final c:Landroid/content/Context;

.field private carrier:Landroid/widget/TextView;

.field private final d:F

.field private date:Landroid/widget/TextView;

.field private final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private pending1:Ljava/lang/Runnable;

.field private pending2:Ljava/lang/Runnable;

.field private rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;

.field private screenLocked:Landroid/widget/TextView;

.field private silent:Z

.field private status1:Landroid/widget/TextView;

.field private status2:Landroid/widget/TextView;

.field private final tick:Landroid/content/BroadcastReceiver;

.field private time:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L4
  .registers 8
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 37
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 30
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$1;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tick:Landroid/content/BroadcastReceiver;
  .line 38
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
  .line 39
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 40
    invoke-static { p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->design(Landroid/content/Context;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->d:F
  .line 41
    const-string v0, "audio"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->am:Landroid/media/AudioManager;
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->am:Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
    const/4 v3, 2
    if-eq v0, v3, :L3
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
  .line 43
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->build()V
  .line 44
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->setFocusable(Z)V
  .line 45
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->setFocusableInTouchMode(Z)V
  .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 26
    if-lt v0, v1, :L2
  :L1
  .line 48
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
  :L2
  .line 53
    return-void
  :L3
    move v0, v2
  .line 42
    goto :L0
  :L4
  .line 49
    move-exception v0
    goto :L2
.end method

.method private build()V
  .registers 10
  .prologue
    const/high16 v8, 0x41900000
    const/4 v7, -1
    const/16 v6, 14
    const/4 v5, 3
    const/4 v4, -2
  .line 75
    new-instance v1, Landroid/widget/RelativeLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-direct { v1, v0 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 76
    const/high16 v0, 0x70000000
    invoke-virtual { v1, v0 }, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V
  .line 79
    const v0, -4276546
    invoke-direct { p0, v8, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->carrier:Landroid/widget/TextView;
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->carrier:Landroid/widget/TextView;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 81
    invoke-direct { p0, v4, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 82
    const/16 v2, 10
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 83
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 84
    const/high16 v2, 0x41a00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 85
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->carrier:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 87
    const/high16 v0, 0x425c0000
    invoke-direct { p0, v0, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->time:Landroid/widget/TextView;
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->time:Landroid/widget/TextView;
    const/4 v2, 2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 89
    invoke-direct { p0, v4, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 90
    const/4 v2, 1
    invoke-virtual { v0, v5, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 91
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 92
    const/high16 v2, 0x41c80000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 93
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->time:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 95
    invoke-direct { p0, v8, v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->date:Landroid/widget/TextView;
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->date:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setId(I)V
  .line 97
    invoke-direct { p0, v4, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 98
    const/4 v2, 2
    invoke-virtual { v0, v5, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 99
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 100
    const/high16 v2, 0x41400000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    neg-int v2, v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 101
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 103
    new-instance v0, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-direct { v0, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 104
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/view/View;->setId(I)V
  .line 105
    const-string v2, "l20_divider_horizontal_dark"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 106
    const/high16 v2, 0x3f800000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    invoke-direct { p0, v7, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v2
  .line 107
    invoke-virtual { v2, v5, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 108
    const/high16 v3, 0x41200000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 109
    invoke-virtual { v1, v0, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 111
    const v0, -4276546
    invoke-direct { p0, v8, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    const/4 v2, 5
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    const/high16 v2, 0x40800000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 114
    invoke-direct { p0, v4, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 115
    const/4 v2, 4
    invoke-virtual { v0, v5, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 116
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 117
    const/high16 v2, 0x40c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 118
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 120
    const v0, -4276546
    invoke-direct { p0, v8, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    const/4 v2, 6
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    const/high16 v2, 0x40800000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 123
    invoke-direct { p0, v4, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 124
    const/4 v2, 5
    invoke-virtual { v0, v5, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 125
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 126
    const/high16 v2, 0x40c00000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 129
    const v0, -4276546
    invoke-direct { p0, v8, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tv(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->screenLocked:Landroid/widget/TextView;
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->screenLocked:Landroid/widget/TextView;
    const/4 v2, 7
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->screenLocked:Landroid/widget/TextView;
    const/16 v2, 17
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 132
    invoke-direct { p0, v4, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 133
    const/4 v2, 6
    invoke-virtual { v0, v5, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 134
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 135
    const/high16 v2, 0x41400000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 136
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->screenLocked:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setOnDialTriggerListener(Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;)V
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
    const-string v2, "l20_ic_jog_dial_unlock"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setLeftHandleResource(I)V
  .line 141
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
    if-eqz v0, :L1
    const-string v0, "l20_ic_jog_dial_sound_off"
  :L0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setRightHandleResource(I)V
  .line 142
    invoke-direct { p0, v7, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->lp(II)Landroid/widget/RelativeLayout$LayoutParams;
    move-result-object v0
  .line 143
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 144
    const/16 v2, 10
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 145
    const/high16 v2, 0x438f0000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 146
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 148
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 149
    return-void
  :L1
  .line 141
    const-string v0, "l20_ic_jog_dial_sound_on"
    goto :L0
.end method

.method private dateFormat()Ljava/text/DateFormat;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 153
    const/4 v0, 0
  :L0
    invoke-static { v0 }, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;
    move-result-object v0
    check-cast v0, Ljava/text/SimpleDateFormat;
  .line 154
    new-instance v1, Ljava/text/SimpleDateFormat;
    invoke-virtual { v0 }, Ljava/text/SimpleDateFormat;->toPattern()Ljava/lang/String;
    move-result-object v0
    const-string v2, "MMMM"
    const-string v3, "MMM"
    invoke-virtual { v0, v2, v3 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v2, "EEEE"
    const-string v3, "EEE"
    invoke-virtual { v0, v2, v3 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
  :L1
    move-object v0, v1
  :L2
  .line 156
    return-object v0
  :L3
  .line 155
    move-exception v0
  .line 156
    const/4 v0, 2
    invoke-static { v0 }, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;
    move-result-object v0
    goto :L2
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->d:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method private lp(II)Landroid/widget/RelativeLayout$LayoutParams;
  .registers 4
  .prologue
  .line 71
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v0, p1, p2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method private rid(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private toast(Ljava/lang/String;I)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->screenLocked:Landroid/widget/TextView;
  .line 257
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->pending1:Ljava/lang/Runnable;
    if-eqz v1, :L0
  .line 258
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->pending1:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z
  :L0
  .line 260
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->pending2:Ljava/lang/Runnable;
    if-eqz v1, :L1
  .line 261
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->pending2:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z
  :L1
  .line 263
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 264
    invoke-virtual { v0, p2, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 265
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 266
    new-instance v1, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$2;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;Landroid/widget/TextView;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->pending2:Ljava/lang/Runnable;
  .line 272
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->pending2:Ljava/lang/Runnable;
    const-wide/16 v2, 3500
    invoke-virtual { v0, v1, v2, v3 }, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 273
    return-void
.end method

.method private tv(FI)Landroid/widget/TextView;
  .registers 6
  .prologue
  .line 64
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 65
    const/4 v1, 0
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->d:F
    mul-float/2addr v2, p1
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 66
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 67
    return-object v0
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 286
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 287
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 288
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 289
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 290
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 291
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 292
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 293
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->refresh()V
  .line 294
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->requestFocus()Z
  .line 295
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 299
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 305
    return-void
  :L2
  .line 302
    move-exception v0
    goto :L1
.end method

.method public onDialTrigger(Landroid/view/View;I)V
  .catch Ljava/lang/Throwable; { :L3 .. :L5 } :L14
  .registers 7
  .prologue
    const/4 v2, 2
    const/4 v0, 1
    const/4 v1, 0
  .line 237
    if-ne p2, v0, :L1
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  :L0
  .line 249
    return-void
  :L1
  .line 239
    if-ne p2, v2, :L0
  .line 240
    iget-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
    if-nez v3, :L9
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
  :L3
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->am:Landroid/media/AudioManager;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
    if-eqz v3, :L10
  :L4
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L5
  .line 246
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rotary:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
    if-eqz v0, :L11
    const-string v0, "l20_ic_jog_dial_sound_off"
  :L6
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setRightHandleResource(I)V
  .line 247
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
    if-eqz v0, :L12
    const-string v0, "Sound is OFF"
  :L7
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->silent:Z
    if-eqz v1, :L13
    const-string v1, "l20_ic_lock_ringer_off"
  :L8
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->toast(Ljava/lang/String;I)V
    goto :L0
  :L9
    move v0, v1
  .line 240
    goto :L2
  :L10
    move v1, v2
  .line 242
    goto :L4
  :L11
  .line 246
    const-string v0, "l20_ic_jog_dial_sound_on"
    goto :L6
  :L12
  .line 247
    const-string v0, "Sound is ON"
    goto :L7
  :L13
    const-string v1, "l20_ic_lock_ringer_on"
    goto :L8
  :L14
  .line 243
    move-exception v0
    goto :L5
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 252
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 277
    const/16 v0, 82
    if-ne p1, v0, :L1
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 279
    const/4 v0, 1
  :L0
  .line 281
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L29
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L19
  .catch Ljava/lang/Throwable; { :L4 .. :L6 } :L23
  .catch Ljava/lang/Throwable; { :L12 .. :L13 } :L29
  .catch Ljava/lang/Throwable; { :L14 .. :L15 } :L30
  .catch Ljava/lang/Throwable; { :L16 .. :L18 } :L19
  .catch Ljava/lang/Throwable; { :L20 .. :L22 } :L23
  .registers 10
  .prologue
    const/16 v8, 100
    const/4 v4, 1
    const/4 v7, 4
    const/4 v6, 0
    const/4 v1, 0
  .line 161
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
  .line 162
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->time:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-static { v3 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 163
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->date:Landroid/widget/TextView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->dateFormat()Ljava/text/DateFormat;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    const-string v2, "phone"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
  .line 167
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v2
    if-ne v2, v4, :L12
  .line 168
    const-string v0, "No SIM card."
  :L1
  .line 178
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->carrier:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    const/4 v2, 0
    new-instance v3, Landroid/content/IntentFilter;
    const-string v4, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v3, v4 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2, v3 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 183
    if-eqz v0, :L33
  .line 184
    const-string v2, "level"
    const/4 v3, 0
    invoke-virtual { v0, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    mul-int/lit8 v2, v2, 100
    const/4 v3, 1
    const-string v4, "scale"
    const/16 v5, 100
    invoke-virtual { v0, v4, v5 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    div-int/2addr v2, v3
  .line 185
    const-string v3, "plugged"
    const/4 v4, 0
    invoke-virtual { v0, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L17
  .line 186
    if-lt v2, v8, :L16
    const-string v0, "Charged."
  :L3
    move-object v2, v0
  :L4
  .line 196
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 21
    if-lt v0, v3, :L21
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    const-string v3, "alarm"
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 198
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v3
  .line 199
    if-eqz v3, :L32
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L20
    const-string v0, "E kk:mm"
  :L5
    invoke-virtual { v3 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v4
    invoke-static { v0, v4, v5 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
  :L6
    move-result-object v0
  :L7
  .line 208
    if-eqz v0, :L31
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    if-nez v3, :L31
    move-object v4, v1
  :L8
  .line 211
    if-nez v2, :L24
    move-object v3, v1
  :L9
  .line 212
    if-nez v4, :L25
    move-object v0, v1
  :L10
  .line 213
    if-nez v2, :L26
    if-nez v4, :L26
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  :L11
  .line 234
    return-void
  :L12
  .line 170
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
  :L13
    move-result-object v0
  :L14
  .line 171
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L1
  .line 172
    const-string v0, "Emergency calls only"
  :L15
    goto/16 :L1
  :L16
  .line 186
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Charging ("
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "%)"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L3
  :L17
  .line 187
    const/16 v0, 20
    if-gt v2, v0, :L33
  .line 188
    const-string v0, "Connect your charger."
  :L18
    goto :L3
  :L19
  .line 191
    move-exception v0
    move-object v2, v1
    goto :L4
  :L20
  .line 200
    const-string v0, "E h:mm aa"
    goto :L5
  :L21
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "next_alarm_formatted"
    invoke-static { v0, v3 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L22
    move-result-object v0
    goto :L7
  :L23
  .line 205
    move-exception v0
    move-object v0, v1
    goto :L7
  :L24
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v3, "l20_ic_lock_idle_charging"
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    move-object v3, v0
    goto :L9
  :L25
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v5, "l20_ic_lock_idle_alarm"
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->rid(Ljava/lang/String;)I
    move-result v5
    invoke-virtual { v0, v5 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L10
  :L26
  .line 216
    if-eqz v2, :L27
    if-nez v4, :L27
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v0, v3, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto/16 :L11
  :L27
  .line 221
    if-eqz v4, :L28
    if-nez v2, :L28
  .line 222
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v2, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 223
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v2, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 224
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 225
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v2, v0, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto/16 :L11
  :L28
  .line 227
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 228
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 229
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v5, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 230
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status1:Landroid/widget/TextView;
    invoke-virtual { v2, v3, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 231
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v2, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 232
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->status2:Landroid/widget/TextView;
    invoke-virtual { v2, v0, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto/16 :L11
  :L29
  .line 175
    move-exception v0
    move-object v0, v1
    goto/16 :L1
  :L30
    move-exception v2
    goto/16 :L1
  :L31
    move-object v4, v0
    goto/16 :L8
  :L32
    move-object v0, v1
    goto/16 :L7
  :L33
    move-object v0, v1
    goto/16 :L3
.end method
