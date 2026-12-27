.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;
.super Landroid/widget/GridLayout;
.source "KeyguardStatusView.java"

.field public final static ALARM_ICON:I = 0

.field public final static BATTERY_LOW_ICON:I = 0

.field public final static CHARGING_ICON:I = 0

.field private final static DEBUG:Z = false

.field public final static LOCK_ICON:I = 0

.field private final static TAG:Ljava/lang/String; = "KeyguardStatusView"

.field private mAlarmStatusView:Landroid/widget/TextView;

.field private mClockView:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;

.field private mDateFormatString:Ljava/lang/CharSequence;

.field private mDateView:Landroid/widget/TextView;

.field private mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 38
    const-string v0, "ic_lock_idle_alarm"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->drawable(Ljava/lang/String;)I
    move-result v0
    sput v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->ALARM_ICON:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 66
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 67
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 70
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 71
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 74
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 49
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
  .line 75
    return-void
.end method

.method private maybeSetUpperCaseText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 142
  .line 143
    invoke-virtual { p1 }, Landroid/widget/TextView;->getId()I
    move-result v0
    const-string v1, "owner_info"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v1
    if-eq v0, v1, :L3
  .line 144
    if-eqz p2, :L2
    invoke-interface { p2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
  .line 148
    return-void
  :L2
  .line 144
    const/4 v0, 0
    goto :L0
  :L3
  .line 146
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L1
.end method

.method public getAppWidgetId()I
  .registers 2
  .prologue
  .line 138
    const/4 v0, -2
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 127
    invoke-super { p0 }, Landroid/widget/GridLayout;->onAttachedToWindow()V
  .line 128
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->registerCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 129
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 133
    invoke-super { p0 }, Landroid/widget/GridLayout;->onDetachedFromWindow()V
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->removeCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 135
    return-void
.end method

.method protected onFinishInflate()V
  .registers 5
  .prologue
    const/4 v1, 0
    const/4 v3, 1
  .line 79
    invoke-super { p0 }, Landroid/widget/GridLayout;->onFinishInflate()V
  .line 80
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 81
    const-string v2, "abbrev_wday_month_day_no_year"
  .line 82
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mDateFormatString:Ljava/lang/CharSequence;
  .line 83
    const-string v0, "date"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mDateView:Landroid/widget/TextView;
  .line 84
    const-string v0, "alarm_status"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;
  .line 85
    const-string v0, "clock_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mClockView:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
  .line 86
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mDateView:Landroid/widget/TextView;
    sget-object v2, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;
    invoke-virtual { v0, v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 92
    const/4 v0, 2
    new-array v2, v0, [Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mDateView:Landroid/widget/TextView;
    aput-object v0, v2, v1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;
    aput-object v0, v2, v3
    move v0, v1
  :L0
  .line 93
    array-length v1, v2
    if-ge v0, v1, :L2
  .line 94
    aget-object v1, v2, v0
  .line 95
    if-nez v1, :L1
  .line 96
    new-instance v1, Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Can't find widget at index "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 98
    invoke-virtual { v1, v3 }, Landroid/view/View;->setSelected(Z)V
  .line 93
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 100
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->refresh()V
  .line 101
    return-void
.end method

.method protected refresh()V
  .registers 2
  .prologue
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mClockView:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->updateTime()V
  .line 105
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->refreshDate()V
  .line 106
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->refreshAlarmStatus()V
  .line 107
    return-void
.end method

.method refreshAlarmStatus()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getNextAlarm()Ljava/lang/String;
    move-result-object v0
  .line 112
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
  .line 113
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->maybeSetUpperCaseText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->ALARM_ICON:I
    invoke-virtual { v0, v1, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 119
    return-void
  :L1
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
.end method

.method refreshDate()V
  .registers 4
  .prologue
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mDateView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->mDateFormatString:Ljava/lang/CharSequence;
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
    invoke-static { v1, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->maybeSetUpperCaseText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .line 123
    return-void
.end method
