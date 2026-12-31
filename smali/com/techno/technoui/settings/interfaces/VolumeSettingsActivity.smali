.class public Lcom/techno/technoui/settings/interfaces/VolumeSettingsActivity;
.super Landroid/preference/PreferenceActivity;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030007

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/VolumeSettingsActivity;->addPreferencesFromResource(I)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/volume/VolumeUi;->trim(Landroid/preference/PreferenceActivity;)V

    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/VolumeSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    :cond_0
    return-void
.end method
