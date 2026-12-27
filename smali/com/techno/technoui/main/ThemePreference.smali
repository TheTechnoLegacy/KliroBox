.class public Lcom/techno/technoui/main/ThemePreference;
.super Landroid/preference/ListPreference;
.source "ThemePreference.java"

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 11
    invoke-direct { p0, p1, p2 }, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 12
    return-void
.end method

.method protected getPersistedString(Ljava/lang/String;)Ljava/lang/String;
  .registers 6
  .prologue
  .line 28
    invoke-super { p0, p1 }, Landroid/preference/ListPreference;->getPersistedString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 29
    const-string v0, "android_10_22"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 30
    invoke-virtual { p0 }, Lcom/techno/technoui/main/ThemePreference;->getSharedPreferences()Landroid/content/SharedPreferences;
    move-result-object v0
  .line 31
    if-nez v0, :L2
    const-string v0, "20"
  :L0
  .line 32
    const-string v2, "10"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
    const-string v0, "android_10_11"
  :L1
  .line 34
    return-object v0
  :L2
  .line 31
    const-string v2, "classic_era"
    const-string v3, "20"
    invoke-interface { v0, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 32
    const-string v2, "15"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "android_15_16"
    goto :L1
  :L4
    move-object v0, v1
    goto :L1
  :L5
    move-object v0, v1
  .line 34
    goto :L1
.end method

.method protected persistString(Ljava/lang/String;)Z
  .registers 5
  .prologue
  .line 16
    const-string v0, "android_10_11"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "10"
  :L0
  .line 18
    if-eqz v0, :L1
  .line 20
    invoke-virtual { p0 }, Lcom/techno/technoui/main/ThemePreference;->getSharedPreferences()Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface { v1 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "classic_era"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 21
    const-string p1, "android_10_22"
  :L1
  .line 23
    invoke-super { p0, p1 }, Landroid/preference/ListPreference;->persistString(Ljava/lang/String;)Z
    move-result v0
    return v0
  :L2
  .line 16
    const-string v0, "android_15_16"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "15"
    goto :L0
  :L3
  .line 17
    const-string v0, "android_10_22"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "20"
    goto :L0
  :L4
    const/4 v0, 0
    goto :L0
.end method
