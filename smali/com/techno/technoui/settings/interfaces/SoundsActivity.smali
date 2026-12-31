.class public Lcom/techno/technoui/settings/interfaces/SoundsActivity;
.super Landroid/preference/PreferenceActivity;
.source "SoundsActivity.java"

.field final static EV:[Ljava/lang/String;

.field pending:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 20
    const/4 v0, 6
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "tap"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "lock"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "unlock"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "plug"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "unplug"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "shot"
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->EV:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 19
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L5 } :L6
  .registers 13
  .prologue
    const/4 v8, 0
  .line 74
    const/16 v0, 91
    if-ne p1, v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->pending:Ljava/lang/String;
    if-nez v0, :L1
  :L0
  .line 105
    return-void
  :L1
  .line 77
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->pending:Ljava/lang/String;
  .line 78
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->pending:Ljava/lang/String;
  .line 79
    const/4 v0, -1
    if-ne p2, v0, :L0
    if-eqz p3, :L0
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L0
  :L2
  .line 83
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
  .line 84
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v3
  .line 85
    new-instance v0, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "snd_"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-direct { v0, v1, v4 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 86
    new-instance v4, Ljava/io/FileOutputStream;
    invoke-direct { v4, v0 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  .line 87
    const/16 v0, 8192
    new-array v5, v0, [B
  .line 89
    const-wide/16 v0, 0
  :L3
  .line 90
    invoke-virtual { v3, v5 }, Ljava/io/InputStream;->read([B)I
    move-result v6
    if-lez v6, :L4
  .line 91
    const/4 v7, 0
    invoke-virtual { v4, v5, v7, v6 }, Ljava/io/OutputStream;->write([BII)V
  .line 92
    int-to-long v6, v6
    add-long/2addr v0, v6
  .line 93
    const-wide/32 v6, 4194304
    cmp-long v6, v0, v6
    if-lez v6, :L3
  :L4
  .line 97
    invoke-virtual { v4 }, Ljava/io/OutputStream;->close()V
  .line 98
    invoke-virtual { v3 }, Ljava/io/InputStream;->close()V
  .line 99
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "snd_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
    check-cast v0, Landroid/preference/ListPreference;
  .line 100
    const-string v1, "custom"
    invoke-virtual { v0, v1 }, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V
  .line 101
    const-string v0, "custom"
    const/4 v1, 1
    invoke-static { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
  :L5
    goto/16 :L0
  :L6
  .line 102
    move-exception v0
  .line 103
    const-string v0, "Couldn't read that file"
    invoke-static { p0, v0, v8 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    goto/16 :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 6
  .prologue
  .line 25
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 26
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "sounds_preferences"
    const-string v2, "xml"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->addPreferencesFromResource(I)V
  .line 27
    const/4 v0, 0
  :L0
    sget-object v1, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->EV:[Ljava/lang/String;
    array-length v1, v1
    if-ge v0, v1, :L2
  .line 28
    sget-object v1, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->EV:[Ljava/lang/String;
    aget-object v1, v1, v0
  .line 29
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "snd_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v2
  .line 30
    if-eqz v2, :L1
  .line 31
    new-instance v3, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;
    invoke-direct { v3, p0, v1 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity$1;-><init>(Lcom/techno/technoui/settings/interfaces/SoundsActivity;Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V
  :L1
  .line 27
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 49
    const-string v0, "sounds_pack"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 50
    if-eqz v0, :L3
  .line 51
    new-instance v1, Lcom/techno/technoui/settings/interfaces/SoundsActivity$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity$2;-><init>(Lcom/techno/technoui/settings/interfaces/SoundsActivity;)V
    invoke-virtual { v0, v1 }, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V
  :L3
  .line 61
    return-void
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
  .registers 7
  .prologue
    const/4 v0, 1
  .line 65
    const-string v1, "snd_perm"
    invoke-virtual { p2 }, Landroid/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 66
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"
    aput-object v3, v1, v2
    const/16 v2, 92
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/settings/interfaces/SoundsActivity;->requestPermissions([Ljava/lang/String;I)V
  :L0
  .line 69
    return v0
  :L1
    invoke-super { p0, p1, p2 }, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    move-result v0
    goto :L0
.end method
