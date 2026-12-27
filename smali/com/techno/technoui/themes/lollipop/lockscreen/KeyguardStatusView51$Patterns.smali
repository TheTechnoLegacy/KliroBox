.class public final Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;
.super Ljava/lang/Object;
.source "KeyguardStatusView51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Patterns"
.end annotation

.field static cacheKey:Ljava/lang/String;

.field static clockView12:Ljava/lang/String;

.field static clockView24:Ljava/lang/String;

.field static dateView:Ljava/lang/String;

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 189
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static update(Landroid/content/Context;Z)V
  .registers 8
  .prologue
  .line 196
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
  .line 197
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
  .line 198
    if-eqz p1, :L2
  .line 199
    const-string v0, "abbrev_wday_month_day_no_year_alarm"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v0
  :L0
  .line 198
    invoke-virtual { v2, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 201
    const-string v3, "clock_12hr_format"
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 202
    const-string v4, "clock_24hr_format"
    invoke-static { v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v2, v4 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v2
  .line 203
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1 }, Ljava/util/Locale;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  .line 204
    sget-object v5, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->cacheKey:Ljava/lang/String;
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L3
  :L1
  .line 222
    return-void
  :L2
  .line 200
    const-string v0, "abbrev_wday_month_day_no_year"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 206
    invoke-static { v1, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->dateView:Ljava/lang/String;
  .line 208
    invoke-static { v1, v3 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->clockView12:Ljava/lang/String;
  .line 211
    const-string v0, "a"
    invoke-virtual { v3, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L4
  .line 212
    sget-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->clockView12:Ljava/lang/String;
    const-string v3, "a"
    const-string v5, ""
    invoke-virtual { v0, v3, v5 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->clockView12:Ljava/lang/String;
  :L4
  .line 215
    invoke-static { v1, v2 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->clockView24:Ljava/lang/String;
  .line 221
    sput-object v4, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51$Patterns;->cacheKey:Ljava/lang/String;
    goto :L1
.end method
