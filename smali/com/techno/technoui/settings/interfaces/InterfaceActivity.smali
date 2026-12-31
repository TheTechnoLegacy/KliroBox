.class public Lcom/techno/technoui/settings/interfaces/InterfaceActivity;
.super Landroid/preference/PreferenceActivity;
.source "InterfaceActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 12
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 13
    const v0, 0x7f03000b

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->addPreferencesFromResource(I)V

    .line 15
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 16
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->jbq(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 17
    const-string v1, "qs_menu"

    invoke-virtual {p0, v1}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 22
    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->jb(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->showRecents(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 23
    const-string v0, "recents"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 24
    if-eqz v0, :cond_1

    .line 25
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 31
    if-eqz v0, :cond_2

    .line 32
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 34
    :cond_2
    return-void

    .line 28
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 38
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/InterfaceActivity;->finish()V

    .line 40
    const/4 v0, 0x1

    .line 42
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method
