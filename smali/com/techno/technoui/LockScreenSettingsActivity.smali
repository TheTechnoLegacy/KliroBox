.class public Lcom/techno/technoui/LockScreenSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "LockScreenSettingsActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 11
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 6
  .prologue
  .line 14
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 15
    invoke-virtual { p0 }, Lcom/techno/technoui/LockScreenSettingsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "lock_screen_preferences"
    const-string v2, "xml"
    invoke-virtual { p0 }, Lcom/techno/technoui/LockScreenSettingsActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/LockScreenSettingsActivity;->addPreferencesFromResource(I)V
  .line 16
    invoke-virtual { p0 }, Lcom/techno/technoui/LockScreenSettingsActivity;->getActionBar()Landroid/app/ActionBar;
    move-result-object v0
  .line 17
    if-eqz v0, :L0
  .line 18
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V
  :L0
  .line 20
    return-void
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
  .registers 6
  .prologue
    const/4 v0, 1
  .line 24
    const-string v1, "test_lock_screen"
    invoke-virtual { p2 }, Landroid/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 25
    invoke-static { }, Lcom/techno/technoui/kg43/LockScreen;->test()Z
    move-result v1
    if-nez v1, :L0
  .line 26
    const-string v1, "Turn on the accessibility service first"
    invoke-static { p0, v1, v0 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/Toast;->show()V
  :L0
  .line 30
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    move-result v0
    goto :L0
.end method
