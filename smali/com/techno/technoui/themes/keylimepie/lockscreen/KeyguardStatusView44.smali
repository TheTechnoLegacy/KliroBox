.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
.super Landroid/widget/GridLayout;
.source "KeyguardStatusView44.java"

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "KeyguardStatusView44"

.field private mAlarmStatusView:Landroid/widget/TextView;

.field private mClockView:Landroid/widget/TextClock;

.field private mDateView:Landroid/widget/TextClock;

.field private mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 60
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 61
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 64
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 65
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 68
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 43
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 69
    return-void
.end method

.method private setEnableMarquee(Z)V
  .registers 3
  .prologue
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mAlarmStatusView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setSelected(Z)V
  :L0
  .line 74
    return-void
.end method

.method public getAppWidgetId()I
  .registers 2
  .prologue
  .line 137
    const/4 v0, -2
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 126
    invoke-super { p0 }, Landroid/widget/GridLayout;->onAttachedToWindow()V
  .line 127
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 128
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 132
    invoke-super { p0 }, Landroid/widget/GridLayout;->onDetachedFromWindow()V
  .line 133
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 134
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 78
    invoke-super { p0 }, Landroid/widget/GridLayout;->onFinishInflate()V
  .line 79
    const-string v0, "alarm_status"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mAlarmStatusView:Landroid/widget/TextView;
  .line 80
    const-string v0, "date_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextClock;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mDateView:Landroid/widget/TextClock;
  .line 81
    const-string v0, "clock_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextClock;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mClockView:Landroid/widget/TextClock;
  .line 82
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 83
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isScreenOn()Z
    move-result v0
  .line 84
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->setEnableMarquee(Z)V
  .line 85
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->refresh()V
  .line 86
    return-void
.end method

.method protected refresh()V
  .registers 6
  .prologue
  .line 89
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 90
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v2
  .line 91
    const-string v0, "abbrev_wday_month_day_no_year"
  .line 92
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 91
    invoke-static { v2, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 94
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mDateView:Landroid/widget/TextClock;
    invoke-virtual { v3, v0 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 95
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mDateView:Landroid/widget/TextClock;
    invoke-virtual { v3, v0 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 100
    const-string v0, "clock_12hr_format"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 101
    invoke-static { v2, v3 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 102
    const-string v4, "a"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L1
  :L0
  .line 103
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mClockView:Landroid/widget/TextClock;
    invoke-virtual { v3, v0 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 106
    const-string v0, "clock_24hr_format"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 107
    invoke-static { v2, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 108
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mClockView:Landroid/widget/TextClock;
    invoke-virtual { v1, v0 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 110
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->refreshAlarmStatus()V
  .line 111
    return-void
  :L1
  .line 102
    const-string v3, "a"
    const-string v4, ""
    invoke-virtual { v0, v3, v4 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method refreshAlarmStatus()V
  .registers 3
  .prologue
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getNextAlarm()Ljava/lang/String;
    move-result-object v0
  .line 116
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
  .line 117
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mAlarmStatusView:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 122
    return-void
  :L1
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->mAlarmStatusView:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
.end method
