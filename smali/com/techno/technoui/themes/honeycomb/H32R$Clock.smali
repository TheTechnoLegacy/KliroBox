.class public Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
.super Landroid/widget/FrameLayout;
.source "H32R.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/H32R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Clock"
.end annotation

.field final bg:Landroid/widget/TextView;

.field final fg:Landroid/widget/TextView;

.field final fmt:[Ljava/text/SimpleDateFormat;

.field final full:Z

.field final rx:Landroid/content/BroadcastReceiver;

.field final solid:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;ZFI)V
  .registers 14
  .prologue
    const/4 v8, -2
    const/4 v7, 1
    const/4 v1, 0
  .line 71
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 62
    new-array v0, v7, [Ljava/text/SimpleDateFormat;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->fmt:[Ljava/text/SimpleDateFormat;
  .line 63
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock$1;-><init>(Lcom/techno/technoui/themes/honeycomb/H32R$Clock;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->rx:Landroid/content/BroadcastReceiver;
  .line 72
    iput-boolean p2, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->full:Z
  .line 73
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
  .line 74
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->bg:Landroid/widget/TextView;
  .line 75
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->fg:Landroid/widget/TextView;
  .line 76
    if-eqz p2, :L1
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->bg:Landroid/widget/TextView;
    const-string v2, "H32ClockHighlight.ttf"
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->face(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->fg:Landroid/widget/TextView;
    const-string v2, "H32ClockFg.ttf"
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->face(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->bg:Landroid/widget/TextView;
    const v2, -6710887
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->fg:Landroid/widget/TextView;
    const v2, -10066330
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 81
    const/4 v0, 2
    new-array v2, v0, [Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->bg:Landroid/widget/TextView;
    aput-object v0, v2, v1
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->fg:Landroid/widget/TextView;
    aput-object v0, v2, v7
    array-length v3, v2
    move v0, v1
  :L0
    if-ge v0, v3, :L2
    aget-object v4, v2, v0
  .line 82
    invoke-virtual { v4, p3 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 83
    invoke-virtual { v4, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 84
    const/4 v5, 5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 85
    invoke-virtual { v4, v1 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 86
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v6, -1
    invoke-direct { v5, v6, v8 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v4, v5 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 81
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    const-string v2, "H32ClockSolid.ttf"
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->face(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    invoke-virtual { v0, p4 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    invoke-virtual { v0, p3 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setIncludeFontPadding(Z)V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v8, v8 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 96
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 110
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 111
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 112
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 113
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 114
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 115
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 116
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->update()V
  .line 117
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 121
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 127
    return-void
  :L2
  .line 124
    move-exception v0
    goto :L1
.end method

.method update()V
  .registers 4
  .prologue
  .line 99
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
  .line 100
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    if-eqz v0, :L1
    const-string v0, "Hm"
  :L0
    invoke-static { v1, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 101
    const-string v1, "a"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "\u202f"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, " "
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 102
    new-instance v1, Ljava/text/SimpleDateFormat;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v2
    invoke-direct { v1, v0, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  .line 103
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->solid:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 104
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->bg:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 105
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;->fg:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 106
    return-void
  :L1
  .line 100
    const-string v0, "hm"
    goto :L0
.end method
