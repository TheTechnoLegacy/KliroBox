.class public Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "NotificationSettingsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;)V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->showReplaceDialog()V

    return-void
.end method

.method private showReplaceDialog()V
    .locals 3

    .prologue
    .line 33
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f05000c

    .line 34
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f05000d

    .line 35
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    const/4 v2, 0x0

    .line 36
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 38
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 39
    const v1, 0x102000b

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 40
    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 41
    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 15
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 16
    const v0, 0x7f030004

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->addPreferencesFromResource(I)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->hide(Landroid/preference/PreferenceActivity;)V

    invoke-direct {p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->hideHeadsUp()V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string p1, "android_40"

    aput-object p1, v0, v1

    const/4 v1, 0x1

    const-string p1, "android_41"

    aput-object p1, v0, v1

    invoke-static {p0, v0}, Lcom/techno/technoui/settings/interfaces/SettingsAppPreference;->keepFor(Landroid/preference/PreferenceActivity;[Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 18
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 21
    :cond_0
    const-string v0, "notifications_mode"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    new-instance v1, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$1;

    invoke-direct {v1, p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$1;-><init>(Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    const-string v0, "test_notification"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_tn

    new-instance v1, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$2;

    invoke-direct {v1, p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity$2;-><init>(Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    :cond_tn

    .line 30
    return-void
.end method

.method private hideHeadsUp()V
    .locals 3

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :done

    const-string v0, "l51_heads_up"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :done

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    :done
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 45
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 46
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;->finish()V

    .line 47
    const/4 v0, 0x1

    .line 49
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method
