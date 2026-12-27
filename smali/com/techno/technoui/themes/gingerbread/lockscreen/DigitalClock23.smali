.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;
.super Landroid/widget/LinearLayout;
.source "DigitalClock23.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;,
    Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$TimeChangedReceiver;,
    Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;
  }
.end annotation

.field private final static M12:Ljava/lang/String; = "h:mm"

.field private final static M24:Ljava/lang/String; = "kk:mm"

.field private mAmPm:Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;

.field private mAttached:I

.field private mCalendar:Ljava/util/Calendar;

.field private mFormat:Ljava/lang/String;

.field private mFormatChangeObserver:Landroid/database/ContentObserver;

.field private final mHandler:Landroid/os/Handler;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mTimeDisplay:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 144
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 145
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 148
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 55
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAttached:I
  .line 58
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mHandler:Landroid/os/Handler;
  .line 149
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;Ljava/util/Calendar;)Ljava/util/Calendar;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mCalendar:Ljava/util/Calendar;
    return-object p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->updateTime()V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->setDateFormat()V
    return-void
.end method

.method static font(Ljava/lang/String;)Landroid/graphics/Typeface;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 2
  :L0
  .prologue
  .line 44
    invoke-static { p0 }, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;
  :L1
    move-result-object v0
  :L2
    return-object v0
  :L3
    move-exception v0
    const/4 v0, 0
    goto :L2
.end method

.method private setDateFormat()V
  .registers 4
  .prologue
  .line 223
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
  .line 224
    const-string v0, "kk:mm"
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormat:Ljava/lang/String;
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAmPm:Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormat:Ljava/lang/String;
    const-string v2, "h:mm"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->setShowAmPm(Z)V
  .line 226
    return-void
  :L1
  .line 224
    const-string v0, "h:mm"
    goto :L0
.end method

.method private updateTime()V
  .registers 5
  .prologue
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mCalendar:Ljava/util/Calendar;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/util/Calendar;->setTimeInMillis(J)V
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormat:Ljava/lang/String;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mCalendar:Ljava/util/Calendar;
    invoke-static { v0, v1 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 218
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mTimeDisplay:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 219
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAmPm:Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mCalendar:Ljava/util/Calendar;
    const/16 v2, 9
    invoke-virtual { v0, v2 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;->setIsMorning(Z)V
  .line 220
    return-void
  :L1
  .line 219
    const/4 v0, 0
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .prologue
  .line 167
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onAttachedToWindow()V
  .line 169
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAttached:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAttached:I
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    if-nez v0, :L0
  .line 173
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$TimeChangedReceiver;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$TimeChangedReceiver;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 174
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 175
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 176
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 177
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 178
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L0
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormatChangeObserver:Landroid/database/ContentObserver;
    if-nez v0, :L1
  .line 183
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormatChangeObserver:Landroid/database/ContentObserver;
  .line 184
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormatChangeObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  :L1
  .line 188
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->updateTime()V
  .line 189
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 193
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  .line 195
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAttached:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAttached:I
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    if-eqz v0, :L0
  .line 198
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mIntentReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L0
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormatChangeObserver:Landroid/database/ContentObserver;
    if-eqz v0, :L1
  .line 201
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormatChangeObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L1
  .line 205
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mFormatChangeObserver:Landroid/database/ContentObserver;
  .line 206
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mIntentReceiver:Landroid/content/BroadcastReceiver;
  .line 207
    return-void
.end method

.method protected onFinishInflate()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 4
  .prologue
  .line 153
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onFinishInflate()V
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "timeDisplay"
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mTimeDisplay:Landroid/widget/TextView;
  .line 156
    const/4 v0, 0
  :L0
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "Clockopia.ttf"
    invoke-static { v1, v2 }, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
  :L1
    move-result-object v0
  :L2
  .line 158
    if-eqz v0, :L3
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mTimeDisplay:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L3
  .line 159
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;
    const-string v1, "/system/fonts/DroidSans-Bold.ttf"
    invoke-static { v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->font(Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;-><init>(Landroid/view/View;Landroid/graphics/Typeface;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mAmPm:Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$AmPm;
  .line 160
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mCalendar:Ljava/util/Calendar;
  .line 162
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->setDateFormat()V
  .line 163
    return-void
  :L4
  .line 157
    move-exception v1
    goto :L2
.end method

.method updateTime(Ljava/util/Calendar;)V
  .registers 2
  .prologue
  .line 210
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->mCalendar:Ljava/util/Calendar;
  .line 211
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->updateTime()V
  .line 212
    return-void
.end method
