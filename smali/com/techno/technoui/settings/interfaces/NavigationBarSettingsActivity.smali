.class public Lcom/techno/technoui/settings/interfaces/NavigationBarSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "NavigationBarSettingsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 14
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 15
    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/NavigationBarSettingsActivity;->addPreferencesFromResource(I)V

    .line 16
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NavigationBarSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 17
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NavigationBarSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 21
    :cond_0
    const-string v0, "nav_bar_thickness"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/NavigationBarSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    const/16 v1, 0x20

    const/16 v2, 0x48

    .line 22
    invoke-virtual {v0, v1, v2}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->setRange(II)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    move-result-object v0

    const-string v1, " dp"

    .line 23
    invoke-virtual {v0, v1}, Lcom/techno/technoui/settings/interfaces/SeekBarPreference;->setUnit(Ljava/lang/String;)Lcom/techno/technoui/settings/interfaces/SeekBarPreference;

    invoke-static {p0}, Lcom/techno/technoui/themes/common/assist/AssistHost;->prepPrefs(Landroid/preference/PreferenceActivity;)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->prepPrefs(Landroid/preference/PreferenceActivity;)V

    .line 24
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 28
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 29
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NavigationBarSettingsActivity;->finish()V

    .line 30
    const/4 v0, 0x1

    .line 32
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method
