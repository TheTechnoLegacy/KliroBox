.class public final Lcom/techno/technoui/themes/common/volume/VolumeUi;
.super Ljava/lang/Object;
.source "VolumeUi.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    return-void
.end method

.method public static group(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 14
    const-string v0, "android_10_22"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 15
    const-string v0, "Android 1.0 - 2.2"
  :L0
  .line 26
    return-object v0
  :L1
  .line 17
    const-string v0, "android_23"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 18
    const-string v0, "Android 2.3"
    goto :L0
  :L2
  .line 20
    const-string v0, "android_32"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 21
    const-string v0, "Android 3.2"
    goto :L0
  :L3
  .line 23
    const-string v0, "android_51"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 24
    const-string v0, "Android 5.1"
    goto :L0
  :L4
  .line 26
    const-string v0, "Android 4.0 - 4.4"
    goto :L0
.end method

.method static rm(Landroid/preference/PreferenceScreen;Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 52
    invoke-virtual { p0, p1 }, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 53
    if-eqz v0, :L0
  .line 54
    invoke-virtual { p0, v0 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
  :L0
  .line 56
    return-void
.end method

.method public static trim(Landroid/preference/PreferenceActivity;)V
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L8
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 30
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "theme"
    const-string v4, "android_40"
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
  .line 31
    const-string v2, "android_10_22"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
    const-string v2, "android_23"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
  :L0
    move v2, v0
  :L1
  .line 32
    if-nez v2, :L7
    const-string v4, "android_32"
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L7
    const-string v4, "android_51"
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L7
  :L2
  .line 33
    invoke-virtual { p0 }, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
  .line 35
    const-string v4, "volume_panel_style"
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/common/volume/VolumeUi;->rm(Landroid/preference/PreferenceScreen;Ljava/lang/String;)V
  .line 36
    if-nez v0, :L3
  .line 37
    const-string v0, "use_volume_more"
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/volume/VolumeUi;->rm(Landroid/preference/PreferenceScreen;Ljava/lang/String;)V
  :L3
  .line 39
    if-eqz v2, :L4
  .line 41
    const-string v0, "use_volume_beep"
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/volume/VolumeUi;->rm(Landroid/preference/PreferenceScreen;Ljava/lang/String;)V
  .line 42
    const-string v0, "volume_default_stream"
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/volume/VolumeUi;->rm(Landroid/preference/PreferenceScreen;Ljava/lang/String;)V
  :L4
  .line 45
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Volume Panel - "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/volume/VolumeUi;->group(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroid/preference/PreferenceActivity;->setTitle(Ljava/lang/CharSequence;)V
  :L5
  .line 49
    return-void
  :L6
    move v2, v1
  .line 31
    goto :L1
  :L7
    move v0, v1
  .line 32
    goto :L2
  :L8
  .line 46
    move-exception v0
    goto :L5
.end method
