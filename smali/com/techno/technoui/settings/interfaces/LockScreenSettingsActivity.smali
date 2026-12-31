.class public Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "LockScreenSettingsActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method private styleForTheme()V
  .registers 9
  .prologue
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 29
    const-string v0, "lock_screen_style"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 30
    instance-of v1, v0, Landroid/preference/ListPreference;
    if-nez v1, :L1
  :L0
  .line 43
    return-void
  :L1
  .line 33
    invoke-static { p0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 34
    const-string v2, "android_10_22"
    const-string v3, "theme"
    const-string v4, "android_40"
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
    const-string v2, "20"
    const-string v3, "classic_era"
    const-string v4, "20"
  .line 35
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L3
  :L2
  .line 36
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    goto :L0
  :L3
  .line 39
    check-cast v0, Landroid/preference/ListPreference;
  .line 40
    new-array v2, v7, [Ljava/lang/CharSequence;
    const-string v3, "Android 2.0 - 2.1"
    aput-object v3, v2, v5
    const-string v3, "Android 2.2"
    aput-object v3, v2, v6
    invoke-virtual { v0, v2 }, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V
  .line 41
    new-array v2, v7, [Ljava/lang/CharSequence;
    const-string v3, "android_20"
    aput-object v3, v2, v5
    const-string v3, "android_22"
    aput-object v3, v2, v6
    invoke-virtual { v0, v2 }, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V
  .line 42
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockStyle;->of(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V
    goto :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 6
  .prologue
  .line 18
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 19
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "lock_screen_preferences"
    const-string v2, "xml"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->addPreferencesFromResource(I)V
  .line 20
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->styleForTheme()V
  .line 21
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/LockScreenSettingsActivity;->getActionBar()Landroid/app/ActionBar;
    move-result-object v0
  .line 22
    if-eqz v0, :L0
  .line 23
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V
  :L0
  .line 25
    return-void
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
  .registers 6
  .prologue
    const/4 v0, 1
  .line 47
    const-string v1, "test_lock_screen"
    invoke-virtual { p2 }, Landroid/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 48
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->test()Z
    move-result v1
    if-nez v1, :L0
  .line 49
    const-string v1, "Turn on the accessibility service first"
    invoke-static { p0, v1, v0 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/Toast;->show()V
  :L0
  .line 53
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    move-result v0
    goto :L0
.end method
