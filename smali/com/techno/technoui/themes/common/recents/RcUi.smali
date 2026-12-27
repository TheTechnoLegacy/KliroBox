.class public final Lcom/techno/technoui/themes/common/recents/RcUi;
.super Ljava/lang/Object;
.source "RcUi.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/preference/PreferenceActivity;)V
    .locals 3

    .prologue
    .line 9
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 10
    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 11
    :cond_0
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->jb(Ljava/lang/String;)Z

    move-result v0

    .line 12
    if-nez v0, :cond_1

    .line 13
    const-string v0, "recents"

    invoke-static {p0, v0}, Lcom/techno/technoui/themes/common/recents/RcUi;->remove(Landroid/preference/PreferenceActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    :cond_1
    :goto_0
    return-void

    .line 15
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static remove(Landroid/preference/PreferenceActivity;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 33
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 37
    :cond_0
    return-void
.end method

.method public static sysBar(Landroid/preference/PreferenceActivity;)V
    .locals 3

    .prologue
    .line 22
    :try_start_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme"

    const-string v2, "android_40"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :keep_auto

    const-string v2, "kk_auto_opaque"

    invoke-static {p0, v2}, Lcom/techno/technoui/themes/common/recents/RcUi;->remove(Landroid/preference/PreferenceActivity;Ljava/lang/String;)V

    :keep_auto
    .line 23
    const-string v1, "android_44"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android_51"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 24
    const-string v0, "system_bar_method"

    invoke-static {p0, v0}, Lcom/techno/technoui/themes/common/recents/RcUi;->remove(Landroid/preference/PreferenceActivity;Ljava/lang/String;)V

    .line 25
    const-string v0, "system_bar_transparent"

    invoke-static {p0, v0}, Lcom/techno/technoui/themes/common/recents/RcUi;->remove(Landroid/preference/PreferenceActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :cond_0
    :goto_0
    return-void

    .line 27
    :catch_0
    move-exception v0

    goto :goto_0
.end method
