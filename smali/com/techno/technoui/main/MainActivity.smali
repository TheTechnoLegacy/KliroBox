.class public Lcom/techno/technoui/main/MainActivity;
.super Landroid/preference/PreferenceActivity;
.source "MainActivity.java"


# instance fields
.field private shownTheme:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method private themeNow()Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/techno/technoui/main/MainActivity;->addPreferencesFromResource(I)V

    invoke-direct {p0}, Lcom/techno/technoui/main/MainActivity;->themeNow()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/main/MainActivity;->shownTheme:Ljava/lang/String;

    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "system_bar_x"

    invoke-virtual {p0, v0}, Lcom/techno/technoui/main/MainActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/main/MainActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    :cond_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/RcUi;->apply(Landroid/preference/PreferenceActivity;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    invoke-direct {p0}, Lcom/techno/technoui/main/MainActivity;->themeNow()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/main/MainActivity;->shownTheme:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/main/MainActivity;->recreate()V

    :cond_0
    return-void
.end method
