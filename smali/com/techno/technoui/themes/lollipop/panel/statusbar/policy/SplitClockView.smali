.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;
.super Landroid/widget/LinearLayout;
.source "SplitClockView.java"

.field private mAmPmView:Landroid/widget/TextClock;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mTimeView:Landroid/widget/TextClock;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 56
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 41
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 57
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;)V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->updatePatterns()V
    return-void
.end method

.method private static getAmPmPartEndIndex(Ljava/lang/String;)I
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, -1
  .line 113
  .line 114
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v6
  .line 115
    add-int/lit8 v0, v6, -1
    move v5, v0
    move v4, v2
  :L0
    if-ltz v5, :L10
  .line 116
    invoke-virtual { p0, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v7
  .line 117
    const/16 v0, 97
    if-ne v7, v0, :L4
    move v0, v1
  :L1
  .line 118
    invoke-static { v7 }, Ljava/lang/Character;->isWhitespace(C)Z
    move-result v7
  .line 119
    if-eqz v0, :L2
    move v4, v1
  :L2
  .line 122
    if-nez v0, :L3
    if-eqz v7, :L5
  :L3
  .line 115
    add-int/lit8 v0, v5, -1
    move v5, v0
    goto :L0
  :L4
    move v0, v2
  .line 117
    goto :L1
  :L5
  .line 125
    add-int/lit8 v0, v6, -1
    if-ne v5, v0, :L7
  :L6
  .line 139
    return v3
  :L7
  .line 133
    if-eqz v4, :L9
    add-int/lit8 v0, v5, 1
  :L8
    move v3, v0
    goto :L6
  :L9
    move v0, v3
    goto :L8
  :L10
  .line 139
    if-eqz v4, :L12
  :L11
    move v3, v2
    goto :L6
  :L12
    move v2, v3
    goto :L11
.end method

.method private updatePatterns()V
  .registers 4
  .prologue
  .line 90
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "Hm"
  :L0
    invoke-static { v1, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 91
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->getAmPmPartEndIndex(Ljava/lang/String;)I
    move-result v0
  .line 94
    const/4 v2, -1
    if-ne v0, v2, :L3
  .line 96
    const-string v0, ""
  :L1
  .line 101
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mTimeView:Landroid/widget/TextClock;
    invoke-virtual { v2, v1 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 102
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mTimeView:Landroid/widget/TextClock;
    invoke-virtual { v2, v1 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 103
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mAmPmView:Landroid/widget/TextClock;
    invoke-virtual { v1, v0 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 104
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mAmPmView:Landroid/widget/TextClock;
    invoke-virtual { v1, v0 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 105
    return-void
  :L2
  .line 90
    const-string v0, "hma"
    goto :L0
  :L3
  .line 98
    const/4 v2, 0
    invoke-virtual { v1, v2, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
  .line 99
    invoke-virtual { v1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    move-object v1, v2
    goto :L1
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 70
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onAttachedToWindow()V
  .line 72
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 73
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 74
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 75
    const-string v1, "android.intent.action.LOCALE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 76
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 77
    const-string v1, "android.intent.action.USER_SWITCHED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 78
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 80
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->updatePatterns()V
  .line 81
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 85
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  .line 86
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 87
    return-void
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 61
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onFinishInflate()V
  .line 62
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->time_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextClock;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mTimeView:Landroid/widget/TextClock;
  .line 63
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->am_pm_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextClock;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/SplitClockView;->mAmPmView:Landroid/widget/TextClock;
  .line 66
    return-void
.end method
