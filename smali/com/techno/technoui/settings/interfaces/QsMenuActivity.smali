.class public Lcom/techno/technoui/settings/interfaces/QsMenuActivity;
.super Landroid/preference/PreferenceActivity;
.source "QsMenuActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 11
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 12
    const v0, 0x7f03000c

    invoke-virtual {p0, v0}, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->addPreferencesFromResource(I)V

    .line 13
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 17
    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    .line 21
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 22
    invoke-virtual {p0}, Lcom/techno/technoui/settings/interfaces/QsMenuActivity;->finish()V

    .line 23
    const/4 v0, 0x1

    .line 25
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method
