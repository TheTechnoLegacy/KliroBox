.class public Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;
.super Landroid/preference/Preference;
.source "SettingsAppPreference.java"

.field private final static DEFAULT:Ljava/lang/String; = "Settings (default)"

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 30
    invoke-direct { p0, p1, p2 }, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 31
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->showPicked()V
  .line 32
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;)V
  .registers 1
  .prologue
  .line 26
    invoke-direct { p0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->showPicked()V
    return-void
.end method

.method public static varargs keepFor(Landroid/preference/PreferenceActivity;[Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 100
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 101
    array-length v2, p1
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L3
    aget-object v3, p1, v0
  .line 102
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
  :L1
  .line 110
    return-void
  :L2
  .line 101
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 106
    const-string v0, "settings_button_app"
    invoke-virtual { p0, v0 }, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 107
    if-eqz v0, :L1
  .line 108
    invoke-virtual { p0 }, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    goto :L1
.end method

.method private showPicked()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 35
    const-string v0, "Settings (default)"
  :L0
  .line 37
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->picked(Landroid/content/Context;)Landroid/content/ComponentName;
    move-result-object v1
  .line 38
    if-eqz v1, :L2
  .line 39
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
  .line 40
    const/4 v3, 0
    invoke-virtual { v2, v1, v3 }, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v1
    invoke-virtual { v1, v2 }, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
  :L1
    move-result-object v0
  :L2
  .line 45
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->setSummary(Ljava/lang/CharSequence;)V
  .line 46
    return-void
  :L3
  .line 42
    move-exception v1
    goto :L2
.end method

.method protected onClick()V
  .registers 9
  .prologue
  .line 50
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->getContext()Landroid/content/Context;
    move-result-object v2
  .line 51
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v5
  .line 52
    new-instance v6, Ljava/util/ArrayList;
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.MAIN"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.LAUNCHER"
  .line 53
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const/4 v1, 0
  .line 52
    invoke-virtual { v5, v0, v1 }, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
    invoke-direct { v6, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 54
    new-instance v0, Landroid/content/pm/ResolveInfo$DisplayNameComparator;
    invoke-direct { v0, v5 }, Landroid/content/pm/ResolveInfo$DisplayNameComparator;-><init>(Landroid/content/pm/PackageManager;)V
    invoke-static { v6, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 55
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 56
    const-string v0, "Settings (default)"
    invoke-interface { v4, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 57
    invoke-interface { v6 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/pm/ResolveInfo;
  .line 58
    invoke-virtual { v0, v5 }, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v4, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 60
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v7, v0, Landroid/util/DisplayMetrics;->density:F
  .line 61
    new-instance v0, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;
    const v3, 17367057
    move-object v1, p0
    invoke-direct/range { v0 .. v7 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$1;-><init>(Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;Landroid/content/Context;ILjava/util/List;Landroid/content/pm/PackageManager;Ljava/util/List;F)V
  .line 80
    new-instance v1, Landroid/app/AlertDialog$Builder;
    const/4 v3, 2
    invoke-direct { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V
  .line 81
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->getTitle()Ljava/lang/CharSequence;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    new-instance v3, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;
    invoke-direct { v3, p0, v6, v2 }, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference$2;-><init>(Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;Ljava/util/List;Landroid/content/Context;)V
  .line 82
    invoke-virtual { v1, v0, v3 }, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const/high16 v1, 0x1040000
    const/4 v2, 0
  .line 94
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 95
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
  .line 96
    return-void
.end method
