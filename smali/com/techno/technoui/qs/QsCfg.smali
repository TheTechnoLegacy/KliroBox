.class public final Lcom/techno/technoui/qs/QsCfg;
.super Ljava/lang/Object;
.source "QsCfg.java"


# static fields
.field public static final COUNT:I = 0x15

.field static final ICONS:[[Ljava/lang/String;

.field public static final KEY:Ljava/lang/String; = "qs_tiles"

.field public static final NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v3, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 14
    const/16 v0, 0x15

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Me"

    aput-object v1, v0, v4

    const-string v1, "Brightness"

    aput-object v1, v0, v5

    const-string v1, "Settings"

    aput-object v1, v0, v3

    const-string v1, "Wi-Fi"

    aput-object v1, v0, v6

    const-string v1, "Mobile"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Auto Rotate"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Battery"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Airplane mode"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Bluetooth"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Alarm"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Location"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Flashlight"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Sound"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Do Not Disturb"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "Screen timeout"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Hotspot"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "NFC"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Mobile data"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "Screenshot"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Lock screen"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "Power menu"

    aput-object v2, v0, v1

    sput-object v0, Lcom/techno/technoui/qs/QsCfg;->NAMES:[Ljava/lang/String;

    .line 18
    const/16 v0, 0x15

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "ic_menu_myplaces"

    aput-object v2, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "ic_menu_day"

    aput-object v2, v1, v4

    aput-object v1, v0, v5

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "ic_menu_preferences"

    aput-object v2, v1, v4

    aput-object v1, v0, v3

    new-array v1, v4, [Ljava/lang/String;

    aput-object v1, v0, v6

    new-array v1, v4, [Ljava/lang/String;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "ic_menu_rotate"

    aput-object v3, v2, v4

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "ic_lock_idle_charging"

    aput-object v3, v2, v4

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "ic_lock_airplane_mode"

    aput-object v3, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "stat_sys_data_bluetooth"

    aput-object v3, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "ic_lock_idle_alarm"

    aput-object v3, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "ic_menu_mylocation"

    aput-object v3, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    new-array v2, v4, [Ljava/lang/String;

    aput-object v2, v0, v1

    sput-object v0, Lcom/techno/technoui/qs/QsCfg;->ICONS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static def(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 29
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 30
    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "0,1,2,3,4,6,7,8,10,9"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "0,1,2,3,4,6,7,8,9"

    goto :goto_0
.end method

.method public static hide(Landroid/preference/PreferenceActivity;)V
    .locals 3

    .prologue
    .line 102
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-static {v0}, Lcom/techno/technoui/SysBar;->jb(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 104
    const-string v0, "qs_config"

    invoke-virtual {p0, v0}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 105
    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    :cond_0
    :goto_0
    return-void

    .line 109
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static icon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 82
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sysIcons(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    sget-object v0, Lcom/techno/technoui/qs/QsCfg;->ICONS:[[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_2

    :cond_0
    move-object v0, v1

    .line 97
    :cond_1
    :goto_0
    return-object v0

    .line 85
    :cond_2
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v3

    .line 86
    sget-object v0, Lcom/techno/technoui/qs/QsCfg;->ICONS:[[Ljava/lang/String;

    aget-object v4, v0, p1

    array-length v5, v4

    const/4 v0, 0x0

    move v2, v0

    :goto_1
    if-ge v2, v5, :cond_4

    aget-object v0, v4, v2

    .line 87
    const-string v6, "drawable"

    const-string v7, "android"

    invoke-virtual {v3, v0, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 88
    if-eqz v0, :cond_3

    .line 89
    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 90
    if-nez v0, :cond_1

    .line 86
    :cond_3
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    .line 95
    :catch_0
    move-exception v0

    :cond_4
    move-object v0, v1

    .line 97
    goto :goto_0
.end method

.method public static ids(Landroid/content/Context;)[I
    .locals 3

    .prologue
    .line 53
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "qs_tiles"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    if-nez v0, :cond_0

    .line 55
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->def(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 57
    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/qs/QsCfg;->parse(Ljava/lang/String;)[I

    move-result-object v0

    .line 58
    array-length v1, v0

    if-lez v1, :cond_1

    .line 63
    :goto_0
    return-object v0

    .line 61
    :cond_1
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->def(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/qs/QsCfg;->parse(Ljava/lang/String;)[I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 62
    :catch_0
    move-exception v0

    .line 63
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    goto :goto_0

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x6
        0x7
        0x8
        0x9
    .end array-data
.end method

.method static parse(Ljava/lang/String;)[I
    .locals 7

    .prologue
    const/4 v0, 0x0

    .line 34
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 35
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v1, v0

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v5, v3, v1

    .line 37
    :try_start_0
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 38
    if-ltz v5, :cond_0

    const/16 v6, 0x15

    if-ge v5, v6, :cond_0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 39
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v3, v1, [I

    move v1, v0

    .line 45
    :goto_2
    array-length v0, v3

    if-ge v1, v0, :cond_2

    .line 46
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, v3, v1

    .line 45
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 48
    :cond_2
    return-object v3

    .line 41
    :catch_0
    move-exception v5

    goto :goto_1
.end method

.method public static perRow(Landroid/content/Context;)I
    .locals 2

    .prologue
    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x6

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x3

    goto :goto_0
.end method

.method static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 1

    .prologue
    .line 25
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static sysIcons(Landroid/content/Context;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 73
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/qs/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "qs_sys_icons"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 75
    :goto_0
    return v0

    .line 74
    :catch_0
    move-exception v1

    goto :goto_0
.end method
