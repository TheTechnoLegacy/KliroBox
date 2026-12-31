.class public Lcom/techno/technoui/settings/interfaces/QsMenuActivity;
.super Landroid/preference/PreferenceActivity;
.source "QsMenuActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 7
  .prologue
    const/4 v4, 1
  .line 13
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 14
    const v0, 2130903052
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->addPreferencesFromResource(I)V
  .line 15
    const/4 v0, 3
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android_41_43"
    aput-object v2, v0, v1
    const-string v1, "android_44"
    aput-object v1, v0, v4
    const/4 v1, 2
    const-string v2, "android_51"
    aput-object v2, v0, v1
    invoke-static { p0, v0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->keepFor(Landroid/preference/PreferenceActivity;[Ljava/lang/String;)V
  .line 17
    const-string v0, "android_51"
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "theme"
    const-string v3, "android_40"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 18
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
  .line 19
    invoke-virtual { v1 }, Landroid/preference/PreferenceScreen;->getPreferenceCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
  .line 20
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->getPreference(I)Landroid/preference/Preference;
    move-result-object v2
    instance-of v2, v2, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;
    if-nez v2, :L1
  .line 21
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->getPreference(I)Landroid/preference/Preference;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
  :L1
  .line 19
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 25
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->getActionBar()Landroid/app/ActionBar;
    move-result-object v0
  .line 26
    if-eqz v0, :L3
  .line 27
    invoke-virtual { v0, v4 }, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V
  :L3
  .line 29
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
  .registers 4
  .prologue
  .line 33
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    const v1, 16908332
    if-ne v0, v1, :L1
  .line 34
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->finish()V
  .line 35
    const/4 v0, 1
  :L0
  .line 37
    return v0
  :L1
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    goto :L0
.end method
