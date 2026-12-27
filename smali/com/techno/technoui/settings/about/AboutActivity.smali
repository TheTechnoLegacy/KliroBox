.class public Lcom/techno/technoui/settings/about/AboutActivity;
.super Landroid/preference/PreferenceActivity;
.source "AboutActivity.java"

.field final mHits:[J

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 30
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
  .line 31
    const/4 v0, 3
    new-array v0, v0, [J
    iput-object v0, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .registers 10
  .prologue
  .line 35
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 36
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 37
    const-string v1, "about_preferences"
    const-string v2, "xml"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/about/AboutActivity;->addPreferencesFromResource(I)V
  .line 38
    const/4 v0, 0
  :L0
  .line 40
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
  :L1
    move-result-object v0
  :L2
  .line 44
    const-string v1, "about_name"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v2
    invoke-interface { v2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/settings/about/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 45
    const-string v1, "about_package"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/settings/about/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 46
    const-string v2, "about_version"
    if-eqz v0, :L5
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
  :L3
    invoke-virtual { p0, v2, v1 }, Lcom/techno/technoui/settings/about/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 47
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
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/settings/about/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 48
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
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/settings/about/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 49
    const-string v0, "about_model"
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/settings/about/AboutActivity;->set(Ljava/lang/String;Ljava/lang/String;)V
  .line 50
    const-string v0, "about_status"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/about/AboutActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->status()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
  .line 51
    return-void
  :L5
  .line 46
    const-string v1, "?"
    goto :L3
  :L6
  .line 47
    const-string v0, "?"
    goto :L4
  :L7
  .line 41
    move-exception v1
    goto/16 :L2
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 11
  .prologue
    const/4 v6, 0
    const/4 v0, 1
  .line 96
    invoke-virtual { p2 }, Landroid/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object v1
  .line 97
    const-string v2, "about_legal"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 98
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->showOpenSource()V
  :L0
  .line 120
    return v0
  :L1
  .line 101
    const-string v2, "about_version"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L5
  .line 103
    iget-object v1, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    iget-object v2, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    iget-object v3, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    array-length v3, v3
    add-int/lit8 v3, v3, -1
    invoke-static { v1, v0, v2, v6, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 104
    iget-object v1, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    iget-object v2, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    array-length v2, v2
    add-int/lit8 v2, v2, -1
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    aput-wide v4, v1, v2
  .line 105
    iget-object v1, p0, Lcom/techno/technoui/settings/about/AboutActivity;->mHits:[J
    aget-wide v2, v1, v6
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    const-wide/16 v6, 500
    sub-long/2addr v4, v6
    cmp-long v1, v2, v4
    if-ltz v1, :L0
  :L2
  .line 107
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lcom/techno/technoui/settings/about/EggActivity;
    invoke-direct { v1, p0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const v2, 276856832
  .line 108
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
    move-result-object v1
  .line 107
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/about/AboutActivity;->startActivity(Landroid/content/Intent;)V
  :L3
    goto :L0
  :L4
  .line 111
    move-exception v1
    goto :L0
  :L5
  .line 116
    const-string v2, "about_status"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
  .line 117
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct { v1, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Status"
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->status()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const v2, 17039370
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    goto :L0
  :L6
  .line 120
    invoke-super { p0, p1, p2 }, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    move-result v0
    goto :L0
.end method

.method protected onResume()V
  .registers 3
  .prologue
  .line 90
    invoke-super { p0 }, Landroid/preference/PreferenceActivity;->onResume()V
  .line 91
    const-string v0, "about_status"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/about/AboutActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->status()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
  .line 92
    return-void
.end method

.method running()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v0, 0
  :L0
  .line 77
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "enabled_accessibility_services"
    invoke-static { v1, v2 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 78
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
  :L1
    move-result v1
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
  .line 80
    return v0
  :L3
  .line 79
    move-exception v1
    goto :L2
.end method

.method set(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 54
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/settings/about/AboutActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V
  .line 55
    return-void
.end method

.method showLicense()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 152
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    const-string v1, "gpl-3.0.txt"
    invoke-virtual { v0, v1 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
  .line 153
    new-instance v1, Ljava/util/Scanner;
    const-string v2, "UTF-8"
    invoke-direct { v1, v0, v2 }, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    const-string v0, "\\A"
    invoke-virtual { v1, v0 }, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;
    move-result-object v1
  .line 154
    invoke-virtual { v1 }, Ljava/util/Scanner;->next()Ljava/lang/String;
    move-result-object v0
  .line 155
    invoke-virtual { v1 }, Ljava/util/Scanner;->close()V
  :L1
  .line 159
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct { v1, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "GNU General Public License v3"
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 160
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Back"
    new-instance v2, Lcom/techno/technoui/settings/about/AboutActivity$2;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/settings/about/AboutActivity$2;-><init>(Lcom/techno/technoui/settings/about/AboutActivity;)V
  .line 161
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const v1, 17039370
    const/4 v2, 0
  .line 167
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 168
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
  .line 169
    return-void
  :L2
  .line 156
    move-exception v0
  .line 157
    const-string v0, "https://www.gnu.org/licenses/gpl-3.0.html"
    goto :L1
.end method

.method showOpenSource()V
  .registers 4
  .prologue
  .line 124
    new-instance v0, Landroid/text/SpannableString;
    const-string v1, "KliroBox re-creates the look of older Android system interfaces.\n\nKliroBox is free software, licensed under the GNU General Public License v3.\n\nSource code:\nhttps://github.com/TheTechnoLegacy/KliroBox\n\nArtwork, layouts and behaviour are based on the Android Open Source Project, licensed under the Apache License, Version 2.0 (http://www.apache.org/licenses/LICENSE-2.0).\n\nAndroid is a trademark of Google LLC. This app is not affiliated with or endorsed by Google."
    invoke-direct { v0, v1 }, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
  .line 131
    const/4 v1, 1
    invoke-static { v0, v1 }, Landroid/text/util/Linkify;->addLinks(Landroid/text/Spannable;I)Z
  .line 132
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct { v1, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Open source information"
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 133
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "GNU General Public License v3"
    new-instance v2, Lcom/techno/technoui/settings/about/AboutActivity$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/settings/about/AboutActivity$1;-><init>(Lcom/techno/technoui/settings/about/AboutActivity;)V
  .line 134
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const v1, 17039370
    const/4 v2, 0
  .line 140
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 141
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    move-result-object v0
  .line 142
    const v1, 16908299
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 143
    if-eqz v0, :L0
  .line 144
    invoke-static { }, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
  :L0
  .line 146
    return-void
.end method

.method status()Ljava/lang/String;
  .registers 3
  .prologue
  .line 85
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Service: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->running()Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "enabled"
  :L0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\nTheme: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->theme()Ljava/lang/String;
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
  .line 59
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 60
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/ClassicEra;->listValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 62
    const-string v2, "theme_values"
    const-string v3, "array"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    move-result-object v2
  .line 63
    const-string v3, "theme_entries"
    const-string v4, "array"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/about/AboutActivity;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    move-result-object v3
  .line 64
    const/4 v1, 0
  :L1
    array-length v4, v2
    if-ge v1, v4, :L2
  .line 65
    aget-object v4, v2, v1
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
  .line 66
    aget-object v0, v3, v1
  :L2
  .line 71
    return-object v0
  :L3
  .line 64
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 70
    move-exception v0
  .line 71
    const-string v0, "?"
    goto :L2
.end method
