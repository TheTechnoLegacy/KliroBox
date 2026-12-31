.class public final Lcom/techno/technoui/themes/common/quicksettings/QsCfg;
.super Ljava/lang/Object;
.source "QsCfg.java"

.field public final static COUNT:I = 26

.field final static ICONS:[[Ljava/lang/String;

.field public final static KEY:Ljava/lang/String; = "qs_tiles"

.field public final static NAMES:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 8
  .prologue
    const/4 v7, 4
    const/4 v6, 3
    const/4 v3, 2
    const/4 v5, 1
    const/4 v4, 0
  .line 14
    const/16 v0, 26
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
    const/4 v1, 5
    const-string v2, "Auto Rotate"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "Battery"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "Airplane mode"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "Bluetooth"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "Alarm"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "Location"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "Flashlight"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "Sound"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "Do Not Disturb"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "Screen timeout"
    aput-object v2, v0, v1
    const/16 v1, 15
    const-string v2, "Hotspot"
    aput-object v2, v0, v1
    const/16 v1, 16
    const-string v2, "NFC"
    aput-object v2, v0, v1
    const/16 v1, 17
    const-string v2, "Mobile data"
    aput-object v2, v0, v1
    const/16 v1, 18
    const-string v2, "Screenshot"
    aput-object v2, v0, v1
    const/16 v1, 19
    const-string v2, "Lock screen"
    aput-object v2, v0, v1
    const/16 v1, 20
    const-string v2, "Power menu"
    aput-object v2, v0, v1
    const/16 v1, 21
    const-string v2, "Screen recording"
    aput-object v2, v0, v1
    const/16 v1, 22
    const-string v2, "Caffeine"
    aput-object v2, v0, v1
    const/16 v1, 23
    const-string v2, "Sync"
    aput-object v2, v0, v1
    const/16 v1, 24
    const-string v2, "Color inversion"
    aput-object v2, v0, v1
    const/16 v1, 25
    const-string v2, "Camera"
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->NAMES:[Ljava/lang/String;
  .line 18
    const/16 v0, 26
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
    const/4 v1, 5
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "ic_menu_rotate"
    aput-object v3, v2, v4
    aput-object v2, v0, v1
    const/4 v1, 6
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "ic_lock_idle_charging"
    aput-object v3, v2, v4
    aput-object v2, v0, v1
    const/4 v1, 7
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "ic_lock_airplane_mode"
    aput-object v3, v2, v4
    aput-object v2, v0, v1
    const/16 v1, 8
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "stat_sys_data_bluetooth"
    aput-object v3, v2, v4
    aput-object v2, v0, v1
    const/16 v1, 9
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "ic_lock_idle_alarm"
    aput-object v3, v2, v4
    aput-object v2, v0, v1
    const/16 v1, 10
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "ic_menu_mylocation"
    aput-object v3, v2, v4
    aput-object v2, v0, v1
    const/16 v1, 11
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 12
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 13
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 14
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 15
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 16
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 17
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 18
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 19
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 20
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 21
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 22
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 23
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 24
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    const/16 v1, 25
    new-array v2, v4, [Ljava/lang/String;
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ICONS:[[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static def(Landroid/content/Context;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 29
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 30
    const-string v1, "android_44"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "0,1,2,3,4,6,7,8,10,9"
  :L0
    return-object v0
  :L1
    const-string v0, "0,1,2,3,4,6,7,8,9"
    goto :L0
.end method

.method public static hide(Landroid/preference/PreferenceActivity;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 102
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 103
    const-string v1, "android_41_43"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    const-string v1, "android_44"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 104
    const-string v0, "qs_config"
    invoke-virtual { p0, v0 }, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 105
    if-eqz v0, :L1
  .line 106
    invoke-virtual { p0 }, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
  :L1
  .line 111
    return-void
  :L2
  .line 109
    move-exception v0
    goto :L1
.end method

.method public static icon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L5 } :L7
  .registers 10
  .prologue
    const/4 v1, 0
  :L0
  .line 82
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sysIcons(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    if-ltz p1, :L1
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ICONS:[[Ljava/lang/String;
    array-length v0, v0
    if-lt p1, v0, :L3
  :L1
    move-object v0, v1
  :L2
  .line 97
    return-object v0
  :L3
  .line 85
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v3
  .line 86
    sget-object v0, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->ICONS:[[Ljava/lang/String;
    aget-object v4, v0, p1
    array-length v5, v4
    const/4 v0, 0
    move v2, v0
  :L4
    if-ge v2, v5, :L8
    aget-object v0, v4, v2
  .line 87
    const-string v6, "drawable"
    const-string v7, "android"
    invoke-virtual { v3, v0, v6, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 88
    if-eqz v0, :L6
  .line 89
    invoke-virtual { v3, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L5
    move-result-object v0
  .line 90
    if-nez v0, :L2
  :L6
  .line 86
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L4
  :L7
  .line 95
    move-exception v0
  :L8
    move-object v0, v1
  .line 97
    goto :L2
.end method

.method public static ids(Landroid/content/Context;)[I
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  :L0
  .prologue
  .line 53
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "qs_tiles"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 54
    if-nez v0, :L1
  .line 55
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->def(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  :L1
  .line 57
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->parse(Ljava/lang/String;)[I
    move-result-object v0
  .line 58
    array-length v1, v0
    if-lez v1, :L3
  :L2
  .line 63
    return-object v0
  :L3
  .line 61
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->def(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->parse(Ljava/lang/String;)[I
  :L4
    move-result-object v0
    goto :L2
  :L5
  .line 62
    move-exception v0
  .line 63
    const/16 v0, 9
    new-array v0, v0, [I
    fill-array-data v0, :L6
    goto :L2
  :L6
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
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L6
  .registers 8
  .prologue
    const/4 v0, 0
  .line 34
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 35
    const-string v1, ","
    invoke-virtual { p0, v1 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    array-length v4, v3
    move v1, v0
  :L0
    if-ge v1, v4, :L3
    aget-object v5, v3, v1
  :L1
  .line 37
    invoke-virtual { v5 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
  .line 38
    if-ltz v5, :L2
    const/16 v6, 26
    if-ge v5, v6, :L2
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-virtual { v2, v6 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :L2
  .line 39
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v2, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L2
  .line 35
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 44
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v1
    new-array v3, v1, [I
    move v1, v0
  :L4
  .line 45
    array-length v0, v3
    if-ge v1, v0, :L5
  .line 46
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    aput v0, v3, v1
  .line 45
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L4
  :L5
  .line 48
    return-object v3
  :L6
  .line 41
    move-exception v5
    goto :L2
.end method

.method public static perRow(Landroid/content/Context;)I
  .registers 3
  .prologue
  .line 68
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    const/4 v1, 2
    if-ne v0, v1, :L1
    const/4 v0, 6
  :L0
    return v0
  :L1
    const/4 v0, 3
    goto :L0
.end method

.method public static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
  .registers 2
  .prologue
  .line 25
    invoke-static { p0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method public static sysIcons(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
    const/4 v0, 0
  :L0
  .line 73
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "qs_sys_icons"
    const/4 v3, 0
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
  :L1
    move-result v0
  :L2
  .line 75
    return v0
  :L3
  .line 74
    move-exception v1
    goto :L2
.end method
