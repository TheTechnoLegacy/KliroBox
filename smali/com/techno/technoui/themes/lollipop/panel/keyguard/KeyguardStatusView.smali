.class public Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
.super Landroid/widget/LinearLayout;
.source "KeyguardStatusView.java"

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 11
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public static formatNextAlarm(Landroid/content/Context;Landroid/app/AlarmManager$AlarmClockInfo;)Ljava/lang/String;
  .registers 6
  .prologue
  .line 13
    if-nez p1, :L1
    const-string v0, ""
  :L0
    return-object v0
  :L1
    invoke-static { p0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "EHm"
  :L2
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    invoke-static { v1, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
    const-string v0, "Ehma"
    goto :L2
.end method

.method public refreshTime()V
  .registers 1
  .prologue
  .line 12
    return-void
.end method
