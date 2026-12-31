.class public Lcom/techno/technoui/settings/interfaces/RcSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "RcSettingsActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 5
  .prologue
  .line 13
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 14
    const v0, 2130903050
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/RcSettingsActivity;->addPreferencesFromResource(I)V
  .line 16
    invoke-static { p0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 17
    const-string v1, "recents_style"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/RcSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v1
  .line 18
    if-eqz v1, :L0
    const-string v2, "android_10_22"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
    const-string v2, "android_23"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 19
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/RcSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
  :L0
  .line 21
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/RcSettingsActivity;->getActionBar()Landroid/app/ActionBar;
    move-result-object v0
  .line 22
    if-eqz v0, :L1
  .line 23
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V
  :L1
  .line 25
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
  .registers 4
  .prologue
  .line 29
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    const v1, 16908332
    if-ne v0, v1, :L1
  .line 30
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/RcSettingsActivity;->finish()V
  .line 31
    const/4 v0, 1
  :L0
  .line 33
    return v0
  :L1
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    goto :L0
.end method
