.class public Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
.super Landroid/widget/RelativeLayout;
.source "ClockView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$FormatChangeObserver;
  }
.end annotation

.field private final static ANDROID_CLOCK_FONT_FILE:Ljava/lang/String; = "/system/fonts/AndroidClock.ttf"

.field private final static M12:Ljava/lang/String; = "h:mm"

.field private final static M24:Ljava/lang/String; = "kk:mm"

.field private mAmPm:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;

.field private mAttached:I

.field private mCalendar:Ljava/util/Calendar;

.field private mFormat:Ljava/lang/String;

.field private mFormatChangeObserver:Landroid/database/ContentObserver;

.field private final mHandler:Landroid/os/Handler;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mTimeView:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 145
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 146
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 149
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 51
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAttached:I
  .line 54
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mHandler:Landroid/os/Handler;
  .line 150
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;Ljava/util/Calendar;)Ljava/util/Calendar;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mCalendar:Ljava/util/Calendar;
    return-object p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->setDateFormat()V
    return-void
.end method

.method private setDateFormat()V
  .registers 4
  .prologue
  .line 230
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "kk:mm"
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormat:Ljava/lang/String;
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAmPm:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormat:Ljava/lang/String;
    const-string v2, "h:mm"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;->setShowAmPm(Z)V
  .line 232
    return-void
  :L1
  .line 230
    const-string v0, "h:mm"
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .prologue
  .line 168
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onAttachedToWindow()V
  .line 170
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAttached:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAttached:I
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    if-nez v0, :L0
  .line 174
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 175
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 176
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 177
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 178
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L0
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;
    if-nez v0, :L1
  .line 184
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$FormatChangeObserver;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$FormatChangeObserver;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;
  .line 185
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  :L1
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->updateTime()V
  .line 190
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 194
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V
  .line 196
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAttached:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAttached:I
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    if-eqz v0, :L0
  .line 199
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L0
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;
    if-eqz v0, :L1
  .line 202
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L1
  .line 206
    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;
  .line 207
    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 208
    return-void
.end method

.method protected onFinishInflate()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L5
  .registers 4
  .prologue
  .line 154
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onFinishInflate()V
  .line 155
    const-string v0, "clock_text"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mTimeView:Landroid/widget/TextView;
  :L0
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mTimeView:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "AndroidClock42.ttf"
    invoke-static { v1, v2 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L1
  .line 161
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;-><init>(Landroid/view/View;Landroid/graphics/Typeface;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAmPm:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;
  .line 162
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mCalendar:Ljava/util/Calendar;
  .line 163
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->setDateFormat()V
  .line 164
    return-void
  :L2
  .line 158
    move-exception v0
  :L3
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mTimeView:Landroid/widget/TextView;
    const-string v1, "/system/fonts/AndroidClock.ttf"
    invoke-static { v1 }, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L4
    goto :L1
  :L5
    move-exception v0
    goto :L1
.end method

.method public updateTime()V
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 216
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mCalendar:Ljava/util/Calendar;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Ljava/util/Calendar;->setTimeInMillis(J)V
  .line 218
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mFormat:Ljava/lang/String;
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mCalendar:Ljava/util/Calendar;
    invoke-static { v2, v3 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;
    move-result-object v2
  .line 219
    new-instance v3, Landroid/text/SpannableString;
    invoke-direct { v3, v2 }, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
  .line 220
    invoke-interface { v2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v2
    const/16 v4, 58
    invoke-virtual { v2, v4 }, Ljava/lang/String;->indexOf(I)I
    move-result v2
  .line 221
    if-lez v2, :L0
  .line 222
    new-instance v4, Landroid/text/style/TypefaceSpan;
    const-string v5, "sans-serif"
    invoke-direct { v4, v5 }, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v4, v1, v2, v1 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  .line 223
    new-instance v4, Landroid/text/style/StyleSpan;
    invoke-direct { v4, v0 }, Landroid/text/style/StyleSpan;-><init>(I)V
    invoke-virtual { v3, v4, v1, v2, v1 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  :L0
  .line 225
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mTimeView:Landroid/widget/TextView;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 226
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mAmPm:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mCalendar:Ljava/util/Calendar;
    const/16 v4, 9
    invoke-virtual { v3, v4 }, Ljava/util/Calendar;->get(I)I
    move-result v3
    if-nez v3, :L2
  :L1
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$AmPm;->setIsMorning(Z)V
  .line 227
    return-void
  :L2
    move v0, v1
  .line 226
    goto :L1
.end method

.method updateTime(Ljava/util/Calendar;)V
  .registers 2
  .prologue
  .line 211
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->mCalendar:Ljava/util/Calendar;
  .line 212
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->updateTime()V
  .line 213
    return-void
.end method
