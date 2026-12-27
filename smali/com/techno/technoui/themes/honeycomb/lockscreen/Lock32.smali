.class public final Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;
.source "Lock32.java"

.field private alarm:Landroid/widget/TextView;

.field private amPm:Landroid/widget/TextView;

.field private final c:Landroid/content/Context;

.field private date:Landroid/widget/TextView;

.field private final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private status1:Landroid/widget/TextView;

.field private final tick:Landroid/content/BroadcastReceiver;

.field private timeBg:Landroid/widget/TextView;

.field private timeFg:Landroid/widget/TextView;

.field private wave:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 8
  .prologue
    const/4 v1, 1
  .line 47
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 29
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32$1;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tick:Landroid/content/BroadcastReceiver;
  .line 48
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 49
    invoke-static { p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->scaled(Landroid/content/Context;)Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
  .line 50
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->build()V
  .line 51
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->setFocusable(Z)V
  .line 52
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->setFocusableInTouchMode(Z)V
  :L0
  .line 54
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
  :L1
  .line 58
    return-void
  :L2
  .line 55
    move-exception v0
    goto :L1
.end method

.method private build()V
  .registers 11
  .prologue
    const/16 v9, 41
    const/4 v8, 0
    const/4 v7, 1
    const/4 v6, -1
    const/4 v5, -2
  .line 76
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 77
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 80
    new-instance v1, Landroid/widget/RelativeLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 81
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x3f800000
    invoke-direct { v2, v6, v8, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 82
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v2, v3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 83
    invoke-virtual { v2, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 84
    const/4 v3, 3
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 85
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 86
    const/high16 v4, 0x43060000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  .line 87
    const/high16 v4, 0x43850000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 88
    invoke-virtual { v1, v2, v3 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 91
    new-instance v1, Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v1, v3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 92
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 93
    const/high16 v4, 0x41000000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 94
    const/high16 v4, 0x41000000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 95
    invoke-virtual { v2, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 96
    const/high16 v3, 0x42c40000
    const v4, -1275068417
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tv(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeBg:Landroid/widget/TextView;
  .line 97
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeBg:Landroid/widget/TextView;
    invoke-virtual { v3, v9 }, Landroid/widget/TextView;->setId(I)V
  .line 98
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeBg:Landroid/widget/TextView;
    invoke-virtual { v3, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 99
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeBg:Landroid/widget/TextView;
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 100
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 101
    const/high16 v4, 0x40c00000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 102
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeBg:Landroid/widget/TextView;
    invoke-virtual { v1, v4, v3 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 103
    const/high16 v3, 0x42c40000
    const v4, 2063597567
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tv(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeFg:Landroid/widget/TextView;
  .line 104
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeFg:Landroid/widget/TextView;
    invoke-virtual { v3, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 105
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeFg:Landroid/widget/TextView;
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 106
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 107
    const/high16 v4, 0x40c00000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 108
    const/4 v4, 5
    invoke-virtual { v3, v4, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 109
    const/4 v4, 6
    invoke-virtual { v3, v4, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 110
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeFg:Landroid/widget/TextView;
    invoke-virtual { v1, v4, v3 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 111
    const/high16 v3, 0x41f00000
    const v4, -6645094
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tv(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->amPm:Landroid/widget/TextView;
  .line 112
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->amPm:Landroid/widget/TextView;
    invoke-virtual { v3, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 113
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->amPm:Landroid/widget/TextView;
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 114
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 115
    invoke-virtual { v3, v7, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 116
    const/4 v4, 4
    invoke-virtual { v3, v4, v9 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 117
    const/high16 v4, 0x41000000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 118
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->amPm:Landroid/widget/TextView;
    invoke-virtual { v1, v4, v3 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 120
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v1, v3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 121
    invoke-virtual { v1, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 122
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 123
    const/high16 v4, 0x41200000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 124
    invoke-virtual { v2, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 125
    const/high16 v3, 0x41880000
    invoke-direct { p0, v3, v6 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tv(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->date:Landroid/widget/TextView;
  .line 126
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->date:Landroid/widget/TextView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 127
    const/high16 v3, 0x41880000
    invoke-direct { p0, v3, v6 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tv(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->alarm:Landroid/widget/TextView;
  .line 128
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->alarm:Landroid/widget/TextView;
    const-string v4, "l22_ic_lock_idle_alarm"
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->rid(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v3, v4, v8, v8, v8 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 129
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 130
    const/high16 v4, 0x41f00000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 131
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->alarm:Landroid/widget/TextView;
    invoke-virtual { v1, v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 133
    const/high16 v1, 0x41880000
    invoke-direct { p0, v1, v6 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tv(FI)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
  .line 134
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const/high16 v3, 0x40800000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  .line 135
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 136
    const/high16 v3, 0x41200000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->dp(F)I
    move-result v3
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 137
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 140
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 141
    invoke-virtual { v1, v7 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 142
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x3f800000
    invoke-direct { v2, v6, v8, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 143
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    const/4 v4, 0
    invoke-direct { v2, v3, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->wave:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
  .line 144
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->wave:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-virtual { v2, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->setOnTriggerListener(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$OnTriggerListener;)V
  .line 145
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 146
    const/16 v3, 17
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 147
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->wave:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-virtual { v1, v3, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 149
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 150
    return-void
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method private rid(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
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
  .line 37
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 38
    new-instance v1, Landroid/content/res/Configuration;
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V
  .line 39
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    int-to-float v0, v0
    const/high16 v2, 0x44480000
    div-float/2addr v0, v2
    const/high16 v2, 0x43200000
    mul-float/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, v1, Landroid/content/res/Configuration;->densityDpi:I
  .line 40
    invoke-virtual { p0, v1 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
  :L1
    move-result-object p0
  :L2
  .line 42
    return-object p0
  :L3
  .line 41
    move-exception v0
    goto :L2
.end method

.method private tv(FI)Landroid/widget/TextView;
  .registers 5
  .prologue
  .line 69
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 70
    const/4 v1, 2
    invoke-virtual { v0, v1, p1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 71
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 72
    return-object v0
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 227
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 228
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 229
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 230
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 231
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 232
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 233
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->refresh()V
  .line 235
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->requestFocus()Z
  .line 236
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 240
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->tick:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 246
    return-void
  :L2
  .line 243
    move-exception v0
    goto :L1
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 214
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 218
    const/16 v0, 82
    if-ne p1, v0, :L1
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 220
    const/4 v0, 1
  :L0
  .line 222
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 208
    const/16 v0, 10
    if-ne p2, v0, :L0
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  :L0
  .line 211
    return-void
.end method

.method refresh()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L24
  .catch Ljava/lang/Throwable; { :L5 .. :L7 } :L17
  .catch Ljava/lang/Throwable; { :L9 .. :L11 } :L21
  .catch Ljava/lang/Throwable; { :L14 .. :L16 } :L17
  .catch Ljava/lang/Throwable; { :L19 .. :L23 } :L21
  .registers 10
  .prologue
    const/4 v1, 0
    const/16 v8, 100
    const/4 v7, 4
    const/4 v6, 0
  .line 153
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v3
  .line 155
    if-eqz v3, :L12
    const-string v0, "k:mm"
  :L0
    invoke-static { v0, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 156
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeBg:Landroid/widget/TextView;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 157
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->timeFg:Landroid/widget/TextView;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 158
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->amPm:Landroid/widget/TextView;
    if-eqz v3, :L13
    const-string v0, ""
  :L1
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 159
    const-string v0, "EEEE, MMMM d"
  :L2
  .line 161
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v4
    const-string v5, "EEEEMMMMd"
    invoke-static { v4, v5 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
  :L3
    move-result-object v0
  :L4
  .line 165
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->date:Landroid/widget/TextView;
    invoke-static { v0, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L5
  .line 168
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 21
    if-lt v0, v2, :L15
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    const-string v2, "alarm"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 170
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v2
  .line 171
    if-eqz v2, :L25
  .line 172
    if-eqz v3, :L14
    const-string v0, "E kk:mm"
  :L6
    invoke-virtual { v2 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
  :L7
    move-result-object v0
  :L8
  .line 180
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L18
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->alarm:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setVisibility(I)V
  :L9
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    const/4 v1, 0
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 188
    if-eqz v0, :L11
  .line 189
    const-string v1, "level"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v1
    mul-int/lit8 v1, v1, 100
    const/4 v2, 1
    const-string v3, "scale"
    const/16 v4, 100
    invoke-virtual { v0, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    div-int/2addr v1, v2
  .line 190
    const-string v2, "plugged"
    const/4 v3, 0
    invoke-virtual { v0, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L20
  .line 191
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    if-lt v1, v8, :L19
    const-string v0, "Charged."
  :L10
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const-string v1, "l22_ic_lock_idle_charging"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->rid(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L11
  .line 205
    return-void
  :L12
  .line 155
    const-string v0, "h:mm"
    goto/16 :L0
  :L13
  .line 158
    const-string v0, "aa"
    invoke-static { v0, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L14
  .line 172
    const-string v0, "E h:mm aa"
    goto :L6
  :L15
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "next_alarm_formatted"
    invoke-static { v0, v2 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L16
    move-result-object v0
    goto :L8
  :L17
  .line 177
    move-exception v0
    move-object v0, v1
    goto :L8
  :L18
  .line 183
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->alarm:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->alarm:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L9
  :L19
  .line 191
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Charging ("
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L10
  :L20
  .line 194
    const/16 v0, 20
    if-gt v1, v0, :L22
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const-string v1, "Connect your charger."
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const-string v1, "l1x_ic_lock_idle_low_battery"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->rid(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L11
  :L21
  .line 202
    move-exception v0
    goto :L11
  :L22
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Lock32;->status1:Landroid/widget/TextView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L23
    goto :L11
  :L24
  .line 162
    move-exception v4
    goto/16 :L4
  :L25
    move-object v0, v1
    goto/16 :L8
.end method
