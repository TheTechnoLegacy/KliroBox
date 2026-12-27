.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;
.super Landroid/widget/TextView;
.source "DateView.java"

.field private final static TAG:Ljava/lang/String; = "DateView"

.field private final mCurrentTime:Ljava/util/Date;

.field private mDateFormat:Ljava/text/SimpleDateFormat;

.field private mDatePattern:Ljava/lang/String;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mLastText:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 62
    invoke-direct { p0, p1, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 37
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mCurrentTime:Ljava/util/Date;
  .line 43
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 63
    if-nez p2, :L3
    move-object v0, v1
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
    const-string v2, "@"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
  :L1
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
    if-nez v0, :L2
  .line 66
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->abbrev_wday_month_day_no_year_alarm:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
  :L2
  .line 68
    return-void
  :L3
  .line 63
    const-string v0, "datePattern"
    invoke-interface { p2, v1, v0 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;Ljava/text/SimpleDateFormat;)Ljava/text/SimpleDateFormat;
  .registers 2
  .prologue
  .line 34
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDateFormat:Ljava/text/SimpleDateFormat;
    return-object p1
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 72
    invoke-super { p0 }, Landroid/widget/TextView;->onAttachedToWindow()V
  .line 74
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 75
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 76
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 77
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 78
    const-string v1, "android.intent.action.LOCALE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 79
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0, v3, v3 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
  .line 81
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->updateClock()V
  .line 82
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 86
    invoke-super { p0 }, Landroid/widget/TextView;->onDetachedFromWindow()V
  .line 88
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDateFormat:Ljava/text/SimpleDateFormat;
  .line 89
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 90
    return-void
.end method

.method protected updateClock()V
  .registers 5
  .prologue
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDateFormat:Ljava/text/SimpleDateFormat;
    if-nez v0, :L0
  .line 94
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
  .line 95
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDatePattern:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 96
    new-instance v2, Ljava/text/SimpleDateFormat;
    invoke-direct { v2, v1, v0 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDateFormat:Ljava/text/SimpleDateFormat;
  :L0
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mCurrentTime:Ljava/util/Date;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/util/Date;->setTime(J)V
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mDateFormat:Ljava/text/SimpleDateFormat;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mCurrentTime:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  .line 102
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mLastText:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 103
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->setText(Ljava/lang/CharSequence;)V
  .line 104
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/DateView;->mLastText:Ljava/lang/String;
  :L1
  .line 106
    return-void
.end method
