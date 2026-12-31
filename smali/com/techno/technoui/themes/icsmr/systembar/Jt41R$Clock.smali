.class final Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;
.super Landroid/widget/TextView;
.source "Jt41R.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Clock"
.end annotation

.field private registered:Z

.field private final rx:Landroid/content/BroadcastReceiver;

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 48
    invoke-direct { p0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 40
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->rx:Landroid/content/BroadcastReceiver;
  .line 49
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setSingleLine(Z)V
  .line 50
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 59
    invoke-super { p0 }, Landroid/widget/TextView;->onAttachedToWindow()V
  .line 60
    new-instance v0, Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-direct { v0, v1 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
  .line 61
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 62
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 63
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->registered:Z
    if-nez v1, :L0
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 65
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->registered:Z
  :L0
  .line 67
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->update()V
  .line 68
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 72
    invoke-super { p0 }, Landroid/widget/TextView;->onDetachedFromWindow()V
  .line 73
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->registered:Z
    if-eqz v0, :L0
  .line 74
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->registered:Z
  .line 75
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L0
  .line 77
    return-void
.end method

.method update()V
  .registers 5
  .prologue
  .line 53
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "kk:mm"
  :L0
  .line 54
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 53
    invoke-static { v0, v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setText(Ljava/lang/CharSequence;)V
  .line 55
    return-void
  :L1
  .line 53
    const-string v0, "h:mm"
    goto :L0
.end method
