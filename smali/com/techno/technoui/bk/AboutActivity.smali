.class public Lcom/techno/technoui/bk/AboutActivity;
.super Landroid/preference/PreferenceActivity;
.source "AboutActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 20
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .registers 10
  .prologue
  .line 23
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 24
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 25
    const-string v1, "about_preferences"
    const-string v2, "xml"
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/bk/AboutActivity;->addPreferencesFromResource(I)V
  .line 26
    const/4 v0, 0
  :L0
  .line 28
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
  :L1
    move-result-object v0
  :L2
  .line 32
    const-string v1, "about_name"
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v2
    invoke-interface { v2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/bk/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 33
    const-string v1, "about_package"
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/bk/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 34
    const-string v2, "about_version"
    if-eqz v0, :L5
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
  :L3
    invoke-virtual { p0, v2, v1 }, Lcom/techno/technoui/bk/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 35
    const-string v1, "about_build"
    if-eqz v0, :L6
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v3, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " ("
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { p0 }, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v3
    new-instance v4, Ljava/util/Date;
    iget-wide v6, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    invoke-direct { v4, v6, v7 }, Ljava/util/Date;-><init>(J)V
    invoke-virtual { v3, v4 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ")"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/bk/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 36
    const-string v0, "about_android"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " (API "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ")"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/bk/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 37
    const-string v0, "about_model"
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/bk/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 38
    const-string v0, "about_status"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/bk/AboutActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->status()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
  .line 39
    return-void
  :L5
  .line 34
    const-string v1, "?"
    goto :L3
  :L6
  .line 35
    const-string v0, "?"
    goto :L4
  :L7
  .line 29
    move-exception v1
    goto/16 :L2
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
  .registers 8
  .prologue
    const/4 v4, 0
    const v3, 17039370
    const/4 v0, 1
  .line 83
    invoke-virtual { p2 }, Landroid/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object v1
  .line 84
    const-string v2, "about_legal"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 85
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct { v1, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Legal information"
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "LegacyBox re-creates the look of older Android system interfaces.\n\nArtwork, layouts and behaviour are based on the Android Open Source Project, licensed under the Apache License, Version 2.0 (http://www.apache.org/licenses/LICENSE-2.0).\n\nAndroid is a trademark of Google LLC. This app is not affiliated with or endorsed by Google."
  .line 86
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 91
    invoke-virtual { v1, v3, v4 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
  :L0
  .line 98
    return v0
  :L1
  .line 94
    const-string v2, "about_status"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 95
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct { v1, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Status"
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->status()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { v1, v3, v4 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    goto :L0
  :L2
  .line 98
    invoke-super { p0, p1, p2 }, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    move-result v0
    goto :L0
.end method

.method protected onResume()V
  .registers 3
  .prologue
  .line 77
    invoke-super { p0 }, Landroid/preference/PreferenceActivity;->onResume()V
  .line 78
    const-string v0, "about_status"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/bk/AboutActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->status()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
  .line 79
    return-void
.end method

.method running()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v0, 0
  :L0
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "enabled_accessibility_services"
    invoke-static { v1, v2 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 65
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
  :L1
    move-result v1
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
  .line 67
    return v0
  :L3
  .line 66
    move-exception v1
    goto :L2
.end method

.method set(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 42
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/bk/AboutActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
  .line 43
    return-void
.end method

.method status()Ljava/lang/String;
  .registers 3
  .prologue
  .line 72
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Service: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->running()Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "enabled"
  :L0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\nTheme: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->theme()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
    const-string v0, "disabled"
    goto :L0
.end method

.method theme()Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L4
  .registers 7
  :L0
  .prologue
  .line 47
    invoke-static { p0 }, Lcom/techno/technoui/ics/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 48
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 49
    const-string v2, "theme_values"
    const-string v3, "array"
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    move-result-object v2
  .line 50
    const-string v3, "theme_entries"
    const-string v4, "array"
    invoke-virtual { p0 }, Lcom/techno/technoui/bk/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    move-result-object v3
  .line 51
    const/4 v1, 0
  :L1
    array-length v4, v2
    if-ge v1, v4, :L2
  .line 52
    aget-object v4, v2, v1
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
  .line 53
    aget-object v0, v3, v1
  :L2
  .line 58
    return-object v0
  :L3
  .line 51
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 57
    move-exception v0
  .line 58
    const-string v0, "?"
    goto :L2
.end method
