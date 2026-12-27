.class public Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "StatusBarSettingsActivity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field private bt100:Landroid/preference/Preference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method private bt()V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->bt100:Landroid/preference/Preference;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "battery_text"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "battery_text_100"

    invoke-virtual {p0, v2}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v3

    if-eqz v1, :cond_1

    if-nez v2, :cond_2

    invoke-virtual {v3, v0}, Landroid/preference/PreferenceGroup;->addPreference(Landroid/preference/Preference;)Z

    return-void

    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v3, v2}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    :cond_2
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/16 v2, 0x30

    .line 14
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 15
    const v0, 0x7f030005

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->addPreferencesFromResource(I)V

    .line 16
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 17
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 21
    :cond_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v3, "android_40"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "battery_text"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    const-string v0, "battery_text_100"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_0

    :cond_1
    const-string v0, "battery_text_100"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->bt100:Landroid/preference/Preference;

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-direct {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->bt()V

    :goto_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v3, "android_40"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_40"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->jb(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v0, "battery_text_side"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    :cond_2
    const-string v0, "status_bar_thickness"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    const/16 v1, 0x12

    .line 22
    invoke-virtual {v0, v1, v2}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->setRange(II)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    move-result-object v0

    const-string v1, " dp"

    .line 23
    invoke-virtual {v0, v1}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->setUnit(Ljava/lang/String;)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    .line 26
    const-string v0, "status_bar_side_padding"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    const/4 v1, 0x0

    .line 27
    invoke-virtual {v0, v1, v2}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->setRange(II)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    move-result-object v0

    const-string v1, " dp"

    .line 28
    invoke-virtual {v0, v1}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->setUnit(Ljava/lang/String;)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    .line 29
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 33
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 34
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->finish()V

    .line 35
    const/4 v0, 0x1

    .line 37
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/techno/technoui/settings/interfaces/StatusBarSettingsActivity;->bt()V

    return-void
.end method
