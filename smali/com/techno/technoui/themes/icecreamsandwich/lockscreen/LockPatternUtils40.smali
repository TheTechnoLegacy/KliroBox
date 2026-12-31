.class public final Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
.super Ljava/lang/Object;
.source "LockPatternUtils40.java"

.field private final mContext:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
  .line 15
    return-void
.end method

.method public getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;
  .registers 3
  .prologue
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    const-string v1, "device_policy"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/admin/DevicePolicyManager;
    return-object v0
.end method

.method public getNextAlarm()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L6 } :L7
  .registers 5
  .prologue
    const/4 v1, 0
  :L0
  .line 24
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 21
    if-lt v0, v2, :L5
  .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    const-string v2, "alarm"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 26
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v2
  .line 27
    if-nez v2, :L2
    move-object v0, v1
  :L1
  .line 36
    return-object v0
  :L2
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "E kk:mm"
  :L3
  .line 32
    invoke-virtual { v2 }, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J
    move-result-wide v2
  .line 30
    invoke-static { v0, v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
  .line 32
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L4
  .line 31
    const-string v0, "E h:mm aa"
    goto :L3
  :L5
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "next_alarm_formatted"
    invoke-static { v0, v2 }, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
  :L6
    move-result-object v0
    goto :L1
  :L7
  .line 35
    move-exception v0
    move-object v0, v1
  .line 36
    goto :L1
.end method

.method public isEmergencyCallCapable()Z
  .registers 5
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "config_voice_capable"
    const-string v2, "bool"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 42
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public isEmergencyCallEnabledWhileSimLocked()Z
  .registers 2
  .prologue
  .line 50
    const/4 v0, 0
    return v0
.end method

.method public isPukUnlockScreenEnable()Z
  .registers 2
  .prologue
  .line 46
    const/4 v0, 0
    return v0
.end method

.method public updateEmergencyCallButtonState(Landroid/widget/Button;IZ)V
  .registers 10
  .prologue
    const/4 v1, 0
  .line 55
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L4
    if-eqz p3, :L4
  .line 56
    invoke-virtual { p1, v1 }, Landroid/widget/Button;->setVisibility(I)V
  .line 61
    const/4 v0, 2
    if-ne p2, v0, :L5
    const/4 v0, 1
  :L0
  .line 62
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
  .line 63
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->mContext:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
  .line 65
    if-eqz v0, :L6
    const-string v2, "kg40_stat_sys_phone_call"
  :L1
    const-string v5, "drawable"
  .line 64
    invoke-virtual { v3, v2, v5, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { p1, v2, v1, v1, v1 }, Landroid/widget/Button;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 67
    if-eqz v0, :L7
    const-string v0, "kg40_lockscreen_return_to_call"
  :L2
    const-string v1, "string"
  .line 66
    invoke-virtual { v3, v0, v1, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setText(I)V
  :L3
  .line 68
    return-void
  :L4
  .line 58
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L3
  :L5
    move v0, v1
  .line 61
    goto :L0
  :L6
  .line 65
    const-string v2, "kg40_ic_emergency"
    goto :L1
  :L7
  .line 67
    const-string v0, "kg40_lockscreen_emergency_call"
    goto :L2
.end method
