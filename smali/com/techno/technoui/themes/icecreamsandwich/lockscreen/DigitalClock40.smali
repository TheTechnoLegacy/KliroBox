.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
.super Landroid/widget/RelativeLayout;
.source "DigitalClock40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;
  }
.end annotation

.field private final static M12:Ljava/lang/String; = "h:mm"

.field private final static M24:Ljava/lang/String; = "kk:mm"

.field private final static SYSTEM:Ljava/lang/String; = "fonts/l40_"

.field private final static SYSTEM_FONT_TIME_BACKGROUND:Ljava/lang/String; = "fonts/l40_AndroidClock.ttf"

.field private final static SYSTEM_FONT_TIME_FOREGROUND:Ljava/lang/String; = "fonts/l40_AndroidClock_Highlight.ttf"

.field private mAmPm:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;

.field private mAttached:I

.field private mCalendar:Ljava/util/Calendar;

.field private mFormat:Ljava/lang/String;

.field private mFormatChangeObserver:Landroid/database/ContentObserver;

.field private final mHandler:Landroid/os/Handler;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mTimeDisplayBackground:Landroid/widget/TextView;

.field private mTimeDisplayForeground:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 150
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 151
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 154
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 55
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAttached:I
  .line 58
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mHandler:Landroid/os/Handler;
  .line 155
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;Ljava/util/Calendar;)Ljava/util/Calendar;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mCalendar:Ljava/util/Calendar;
    return-object p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->setDateFormat()V
    return-void
.end method

.method private setDateFormat()V
  .registers 4
  .prologue
  .line 233
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
  .line 234
    const-string v0, "kk:mm"
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormat:Ljava/lang/String;
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAmPm:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormat:Ljava/lang/String;
    const-string v2, "h:mm"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->setShowAmPm(Z)V
  .line 236
    return-void
  :L1
  .line 234
    const-string v0, "h:mm"
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .prologue
  .line 176
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onAttachedToWindow()V
  .line 178
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAttached:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAttached:I
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    if-nez v0, :L0
  .line 182
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 183
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 184
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 185
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 186
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 187
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L0
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormatChangeObserver:Landroid/database/ContentObserver;
    if-nez v0, :L1
  .line 192
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormatChangeObserver:Landroid/database/ContentObserver;
  .line 193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormatChangeObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  :L1
  .line 197
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->updateTime()V
  .line 198
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 202
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V
  .line 204
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAttached:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAttached:I
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    if-eqz v0, :L0
  .line 207
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L0
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormatChangeObserver:Landroid/database/ContentObserver;
    if-eqz v0, :L1
  .line 210
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormatChangeObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L1
  .line 214
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormatChangeObserver:Landroid/database/ContentObserver;
  .line 215
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 216
    return-void
.end method

.method protected onFinishInflate()V
  .registers 5
  .prologue
  .line 159
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onFinishInflate()V
  .line 162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "timeDisplayBackground"
    const-string v2, "id"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayBackground:Landroid/widget/TextView;
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayBackground:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "fonts/l40_AndroidClock.ttf"
    invoke-static { v1, v2 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayBackground:Landroid/widget/TextView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 166
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "timeDisplayForeground"
    const-string v2, "id"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayForeground:Landroid/widget/TextView;
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayForeground:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "fonts/l40_AndroidClock_Highlight.ttf"
    invoke-static { v1, v2 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 168
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;-><init>(Landroid/view/View;Landroid/graphics/Typeface;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAmPm:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;
  .line 169
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mCalendar:Ljava/util/Calendar;
  .line 171
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->setDateFormat()V
  .line 172
    return-void
.end method

.method public updateTime()V
  .registers 5
  .prologue
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mCalendar:Ljava/util/Calendar;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/util/Calendar;->setTimeInMillis(J)V
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mFormat:Ljava/lang/String;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mCalendar:Ljava/util/Calendar;
    invoke-static { v0, v1 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 227
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayBackground:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 228
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mTimeDisplayForeground:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 229
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mAmPm:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mCalendar:Ljava/util/Calendar;
    const/16 v2, 9
    invoke-virtual { v0, v2 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$AmPm;->setIsMorning(Z)V
  .line 230
    return-void
  :L1
  .line 229
    const/4 v0, 0
    goto :L0
.end method

.method updateTime(Ljava/util/Calendar;)V
  .registers 2
  .prologue
  .line 219
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->mCalendar:Ljava/util/Calendar;
  .line 220
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->updateTime()V
  .line 221
    return-void
.end method
