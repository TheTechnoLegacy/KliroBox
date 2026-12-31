.class public Lcom/techno/technoui/main/ActivateActivity;
.super Landroid/preference/PreferenceActivity;
.source "ActivateActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 16
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Lcom/techno/technoui/main/ActivateActivity;->addPreferencesFromResource(I)V

    .line 18
    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 19
    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 21
    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 52
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->finish()V

    .line 54
    const/4 v0, 0x1

    .line 56
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    .line 41
    const-string v1, "phone_permission"

    invoke-virtual {p2}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 42
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    .line 43
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.READ_PHONE_STATE"

    aput-object v3, v1, v2

    invoke-virtual {p0, v1, v0}, Lcom/techno/technoui/main/ActivateActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 47
    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onResume()V
    .locals 7

    .prologue
    const v4, 0x7f05000a

    const v3, 0x7f050009

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 25
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 27
    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v5, "enabled_accessibility_services"

    invoke-static {v0, v5}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 29
    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    .line 31
    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "enabled_notification_listeners"

    invoke-static {v5, v6}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 33
    if-eqz v5, :cond_1

    invoke-virtual {p0}, Lcom/techno/technoui/main/ActivateActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 35
    :goto_1
    const-string v2, "accessibility"

    invoke-virtual {p0, v2}, Lcom/techno/technoui/main/ActivateActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    if-eqz v0, :cond_2

    move v0, v3

    :goto_2
    invoke-virtual {v2, v0}, Landroid/preference/Preference;->setSummary(I)V

    .line 36
    const-string v0, "notifications"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/main/ActivateActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v1, :cond_3

    :goto_3
    invoke-virtual {v0, v3}, Landroid/preference/Preference;->setSummary(I)V

    .line 37
    return-void

    :cond_0
    move v0, v2

    .line 29
    goto :goto_0

    :cond_1
    move v1, v2

    .line 33
    goto :goto_1

    :cond_2
    move v0, v4

    .line 35
    goto :goto_2

    :cond_3
    move v3, v4

    .line 36
    goto :goto_3
.end method
