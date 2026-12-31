.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
.super Landroid/widget/GridLayout;
.source "KeyguardStatusView51.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "KeyguardStatusView51"

.field private mAlarmStatusView:Landroid/widget/TextView;

.field private mClockView:Landroid/widget/TextClock;

.field private mDateView:Landroid/widget/TextClock;

.field private final mInfoCallback:Landroid/content/BroadcastReceiver;

.field private mOwnerInfo:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 57
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 58
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 61
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 62
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 65
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 48
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mInfoCallback:Landroid/content/BroadcastReceiver;
  .line 66
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;)V
  .registers 1
  .prologue
  .line 38
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->refresh()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;)V
  .registers 1
  .prologue
  .line 38
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->updateOwnerInfo()V
    return-void
.end method

.method public static formatNextAlarm(Landroid/content/Context;Landroid/app/AlarmManager$AlarmClockInfo;)Ljava/lang/String;
  .registers 6
  .prologue
  .line 130
    if-nez p1, :L1
  .line 131
    const-string v0, ""
  :L0
  .line 137
    return-object v0
  :L1
  .line 133
    invoke-static { p0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
  .line 134
    const-string v0, "EHm"
  :L2
  .line 136
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    invoke-static { v1, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 137
    invoke-virtual { p1 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 135
    const-string v0, "Ehma"
    goto :L2
.end method

.method private getOwnerInfo()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
  .line 173
    const/4 v0, 0
  :L0
  .line 175
    const-string v2, "lock_screen_owner_info_enabled"
    const/4 v3, 0
    invoke-static { v1, v2, v3 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v2
    if-eqz v2, :L2
  .line 176
    const-string v2, "lock_screen_owner_info"
    invoke-static { v1, v2 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L1
    move-result-object v0
  :L2
  .line 179
    return-object v0
  :L3
  .line 178
    move-exception v1
    goto :L2
.end method

.method private refresh()V
  .registers 4
  .prologue
  .line 110
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "alarm"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v1
  .line 111
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getContext()Landroid/content/Context;
    move-result-object v2
    if-eqz v1, :L1
    const/4 v0, 1
  :L0
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->update(Landroid/content/Context;Z)V
  .line 113
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->refreshTime()V
  .line 114
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->refreshAlarmStatus(Landroid/app/AlarmManager$AlarmClockInfo;)V
  .line 115
    return-void
  :L1
  .line 111
    const/4 v0, 0
    goto :L0
.end method

.method private setEnableMarquee(Z)V
  .registers 3
  .prologue
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setSelected(Z)V
  :L0
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setSelected(Z)V
  :L1
  .line 72
    return-void
.end method

.method private updateOwnerInfo()V
  .registers 4
  .prologue
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
    if-nez v0, :L1
  :L0
  .line 149
    return-void
  :L1
  .line 142
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getOwnerInfo()Ljava/lang/String;
    move-result-object v0
  .line 143
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 144
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 145
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L0
  :L2
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
.end method

.method public getAppWidgetId()I
  .registers 2
  .prologue
  .line 168
    const/4 v0, -2
    return v0
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 184
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 153
    invoke-super { p0 }, Landroid/widget/GridLayout;->onAttachedToWindow()V
  .line 154
    new-instance v0, Landroid/content/IntentFilter;
    const-string v1, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
    invoke-direct { v0, v1 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
  .line 155
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 156
    const-string v1, "android.intent.action.LOCALE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mInfoCallback:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 158
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->refresh()V
  .line 159
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 92
    invoke-super { p0, p1 }, Landroid/widget/GridLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mClockView:Landroid/widget/TextClock;
  .line 94
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "widget_big_font_size"
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    int-to-float v1, v1
  .line 93
    invoke-virtual { v0, v3, v1 }, Landroid/widget/TextClock;->setTextSize(IF)V
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mDateView:Landroid/widget/TextClock;
  .line 96
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "widget_label_font_size"
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    int-to-float v1, v1
  .line 95
    invoke-virtual { v0, v3, v1 }, Landroid/widget/TextClock;->setTextSize(IF)V
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
  .line 98
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "widget_label_font_size"
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    int-to-float v1, v1
  .line 97
    invoke-virtual { v0, v3, v1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 99
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 163
    invoke-super { p0 }, Landroid/widget/GridLayout;->onDetachedFromWindow()V
  :L0
  .line 164
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mInfoCallback:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 165
    return-void
  :L2
  .line 164
    move-exception v0
    goto :L1
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 76
    invoke-super { p0 }, Landroid/widget/GridLayout;->onFinishInflate()V
  .line 77
    const-string v0, "alarm_status"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
  .line 78
    const-string v0, "date_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextClock;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mDateView:Landroid/widget/TextClock;
  .line 79
    const-string v0, "clock_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextClock;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mClockView:Landroid/widget/TextClock;
  .line 80
    const-string v0, "owner_info"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mOwnerInfo:Landroid/widget/TextView;
  .line 81
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setEnableMarquee(Z)V
  .line 82
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->refresh()V
  .line 83
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->updateOwnerInfo()V
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mClockView:Landroid/widget/TextClock;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setElegantTextHeight(Z)V
  .line 88
    return-void
.end method

.method refreshAlarmStatus(Landroid/app/AlarmManager$AlarmClockInfo;)V
  .registers 8
  .prologue
    const/4 v5, 0
  .line 118
    if-eqz p1, :L1
  .line 119
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->formatNextAlarm(Landroid/content/Context;Landroid/app/AlarmManager$AlarmClockInfo;)Ljava/lang/String;
    move-result-object v0
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 121
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
  .line 122
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "keyguard_accessibility_next_alarm"
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v3
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    aput-object v0, v4, v5
    invoke-virtual { v2, v3, v4 }, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 121
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 127
    return-void
  :L1
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mAlarmStatusView:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
.end method

.method public refreshTime()V
  .registers 3
  .prologue
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mDateView:Landroid/widget/TextClock;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->dateView:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mDateView:Landroid/widget/TextClock;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->dateView:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mClockView:Landroid/widget/TextClock;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->clockView12:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->mClockView:Landroid/widget/TextClock;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->clockView24:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V
  .line 107
    return-void
.end method
