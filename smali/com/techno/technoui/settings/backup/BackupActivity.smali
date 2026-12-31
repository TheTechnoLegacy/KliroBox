.class public Lcom/techno/technoui/settings/backup/BackupActivity;
.super Landroid/preference/PreferenceActivity;
.source "BackupActivity.java"

.field final static REQ_BACKUP:I = 71

.field final static REQ_RESTORE:I = 72

.field legacySkipped:I

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 32
    invoke-direct { p0 }, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method

.method static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .prologue
  .line 284
    const/16 v0, 8192
    new-array v0, v0, [B
  :L0
  .line 286
    invoke-virtual { p0, v0 }, Ljava/io/InputStream;->read([B)I
    move-result v1
    if-lez v1, :L1
  .line 287
    const/4 v2, 0
    invoke-virtual { p1, v0, v2, v1 }, Ljava/io/OutputStream;->write([BII)V
    goto :L0
  :L1
  .line 289
    return-void
.end method

.method backup(Ljava/io/OutputStream;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 12
  .prologue
  .line 92
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 93
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
  .line 94
    const-string v1, "format"
    const/4 v3, 1
    invoke-virtual { v2, v1, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  .line 95
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3 }, Lorg/json/JSONObject;-><init>()V
  .line 96
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 97
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
  .line 98
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
  .line 99
    instance-of v6, v1, Ljava/lang/Boolean;
    if-eqz v6, :L2
  .line 100
    const-string v6, "t"
    const-string v7, "b"
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 101
    const-string v6, "v"
    invoke-virtual { v5, v6, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L1
  .line 120
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v3, v0, v5 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L0
  :L2
  .line 102
    instance-of v6, v1, Ljava/lang/Integer;
    if-eqz v6, :L3
  .line 103
    const-string v6, "t"
    const-string v7, "i"
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 104
    const-string v6, "v"
    invoke-virtual { v5, v6, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L1
  :L3
  .line 105
    instance-of v6, v1, Ljava/lang/Long;
    if-eqz v6, :L4
  .line 106
    const-string v6, "t"
    const-string v7, "l"
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 107
    const-string v6, "v"
    invoke-virtual { v5, v6, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L1
  :L4
  .line 108
    instance-of v6, v1, Ljava/lang/Float;
    if-eqz v6, :L5
  .line 109
    const-string v6, "t"
    const-string v7, "f"
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 110
    const-string v6, "v"
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->doubleValue()D
    move-result-wide v8
    invoke-virtual { v5, v6, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    goto :L1
  :L5
  .line 111
    instance-of v6, v1, Ljava/lang/String;
    if-eqz v6, :L6
  .line 112
    const-string v6, "t"
    const-string v7, "s"
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 113
    const-string v6, "v"
    invoke-virtual { v5, v6, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L1
  :L6
  .line 114
    instance-of v6, v1, Ljava/util/Set;
    if-eqz v6, :L0
  .line 115
    const-string v6, "t"
    const-string v7, "ss"
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 116
    const-string v6, "v"
    new-instance v7, Lorg/json/JSONArray;
    check-cast v1, Ljava/util/Set;
    invoke-direct { v7, v1 }, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L1
  :L7
  .line 122
    const-string v0, "prefs"
    invoke-virtual { v2, v0, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 123
    new-instance v1, Ljava/util/zip/ZipOutputStream;
    invoke-direct { v1, p1 }, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
  .line 124
    new-instance v0, Ljava/util/zip/ZipEntry;
    const-string v4, "prefs.json"
    invoke-direct { v0, v4 }, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V
  .line 125
    invoke-virtual { v2 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "UTF-8"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/util/zip/ZipOutputStream;->write([B)V
  .line 126
    invoke-virtual { v1 }, Ljava/util/zip/ZipOutputStream;->closeEntry()V
  .line 127
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->getFilesDir()Ljava/io/File;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v2
  .line 128
    if-eqz v2, :L10
  .line 129
    array-length v4, v2
    const/4 v0, 0
  :L8
    if-ge v0, v4, :L10
    aget-object v5, v2, v0
  .line 130
    invoke-virtual { v5 }, Ljava/io/File;->isFile()Z
    move-result v6
    if-eqz v6, :L9
    invoke-virtual { v5 }, Ljava/io/File;->length()J
    move-result-wide v6
    const-wide/32 v8, 16777216
    cmp-long v6, v6, v8
    if-gez v6, :L9
  .line 131
    new-instance v6, Ljava/util/zip/ZipEntry;
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "files/"
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v5 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-direct { v6, v7 }, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v6 }, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V
  .line 132
    new-instance v6, Ljava/io/FileInputStream;
    invoke-direct { v6, v5 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  .line 133
    invoke-static { v6, v1 }, Lcom/techno/technoui/settings/backup/BackupActivity;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .line 134
    invoke-virtual { v6 }, Ljava/io/FileInputStream;->close()V
  .line 135
    invoke-virtual { v1 }, Ljava/util/zip/ZipOutputStream;->closeEntry()V
  :L9
  .line 129
    add-int/lit8 v0, v0, 1
    goto :L8
  :L10
  .line 139
    invoke-virtual { v1 }, Ljava/util/zip/ZipOutputStream;->finish()V
  .line 140
    invoke-virtual { v3 }, Lorg/json/JSONObject;->length()I
    move-result v0
    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .catch Ljava/lang/Throwable; { :L6 .. :L9 } :L4
  .registers 7
  .prologue
  .line 64
    invoke-super { p0, p1, p2, p3 }, Landroid/preference/PreferenceActivity;->onActivityResult(IILandroid/content/Intent;)V
  .line 65
    const/4 v0, -1
    if-ne p2, v0, :L0
    if-eqz p3, :L0
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-nez v0, :L1
  :L0
  .line 85
    return-void
  :L1
  .line 68
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
  .line 70
    const/16 v1, 71
    if-ne p1, v1, :L5
  :L2
  .line 71
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v0
  .line 72
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->backup(Ljava/io/OutputStream;)I
    move-result v1
  .line 73
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  .line 74
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Backup saved ("
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " settings)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->toast(Ljava/lang/String;)V
  :L3
    goto :L0
  :L4
  .line 82
    move-exception v0
  .line 83
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Failed: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L5
  .line 75
    const/16 v1, 72
    if-ne p1, v1, :L0
  :L6
  .line 76
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 77
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->restore(Ljava/io/InputStream;)I
    move-result v1
  .line 78
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  .line 79
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Restored "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " settings"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v0, p0, Lcom/techno/technoui/settings/backup/BackupActivity;->legacySkipped:I
    if-lez v0, :L8
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, " from the old TechnoUI backup ("
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lcom/techno/technoui/settings/backup/BackupActivity;->legacySkipped:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " old settings have no equivalent)"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L7
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ". Turn the accessibility service off and on to apply."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->toast(Ljava/lang/String;)V
    goto/16 :L0
  :L8
    const-string v0, ""
  :L9
    goto :L7
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 6
  .prologue
  .line 37
    invoke-super { p0, p1 }, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V
  .line 38
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "backup_preferences"
    const-string v2, "xml"
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->addPreferencesFromResource(I)V
  .line 39
    return-void
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
  .registers 7
  .prologue
    const/4 v0, 1
  .line 43
    invoke-virtual { p2 }, Landroid/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object v1
  .line 44
    const-string v2, "backup_now"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 45
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 46
    const-string v2, "android.intent.category.OPENABLE"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
  .line 47
    const-string v2, "application/zip"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
  .line 48
    const-string v2, "android.intent.extra.TITLE"
    const-string v3, "KliroBox-backup.zip"
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
  .line 49
    const/16 v2, 71
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/settings/backup/BackupActivity;->startActivityForResult(Landroid/content/Intent;I)V
  :L0
  .line 59
    return v0
  :L1
  .line 52
    const-string v2, "restore_now"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 53
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 54
    const-string v2, "android.intent.category.OPENABLE"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
  .line 55
    const-string v2, "*/*"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
  .line 56
    const/16 v2, 72
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/settings/backup/BackupActivity;->startActivityForResult(Landroid/content/Intent;I)V
    goto :L0
  :L2
  .line 59
    invoke-super { p0, p1, p2 }, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    move-result v0
    goto :L0
.end method

.method restore(Ljava/io/InputStream;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 12
  .prologue
    const/4 v7, 6
    const/4 v2, 0
  .line 144
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 145
    invoke-static { p1, v0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .line 146
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v0
  .line 147
    array-length v1, v0
    const/4 v3, 1
    if-le v1, v3, :L1
    aget-byte v1, v0, v2
    const/16 v3, 80
    if-eq v1, v3, :L1
  .line 148
    new-instance v1, Ljava/lang/String;
    const-string v2, "UTF-8"
    invoke-direct { v1, v0, v2 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/backup/BackupActivity;->restoreLegacy(Ljava/lang/String;)I
    move-result v1
  :L0
  .line 201
    return v1
  :L1
  .line 150
    new-instance v1, Ljava/io/ByteArrayInputStream;
    invoke-direct { v1, v0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
  .line 151
    new-instance v3, Ljava/util/zip/ZipInputStream;
    invoke-direct { v3, v1 }, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
  .line 153
    const/4 v0, 0
  :L2
  .line 154
    invoke-virtual { v3 }, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;
    move-result-object v1
    if-eqz v1, :L4
  .line 155
    invoke-virtual { v1 }, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;
    move-result-object v1
  .line 156
    const-string v4, "prefs.json"
    invoke-virtual { v1, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
  .line 157
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 158
    invoke-static { v3, v1 }, Lcom/techno/technoui/settings/backup/BackupActivity;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .line 159
    new-instance v0, Lorg/json/JSONObject;
    const-string v4, "UTF-8"
    invoke-virtual { v1, v4 }, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    goto :L2
  :L3
  .line 160
    const-string v4, "files/"
    invoke-virtual { v1, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L2
    const-string v4, ".."
    invoke-virtual { v1, v4 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v4
    if-gez v4, :L2
    const/16 v4, 47
    invoke-virtual { v1, v4, v7 }, Ljava/lang/String;->indexOf(II)I
    move-result v4
    if-gez v4, :L2
  .line 161
    new-instance v4, Ljava/io/FileOutputStream;
    new-instance v5, Ljava/io/File;
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/backup/BackupActivity;->getFilesDir()Ljava/io/File;
    move-result-object v6
    invoke-virtual { v1, v7 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v5, v6, v1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-direct { v4, v5 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  .line 162
    invoke-static { v3, v4 }, Lcom/techno/technoui/settings/backup/BackupActivity;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .line 163
    invoke-virtual { v4 }, Ljava/io/FileOutputStream;->close()V
    goto :L2
  :L4
  .line 166
    if-nez v0, :L5
  .line 167
    new-instance v0, Ljava/lang/Exception;
    const-string v1, "not a KliroBox backup"
    invoke-direct { v0, v1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw v0
  :L5
  .line 169
    const-string v1, "prefs"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v4
  .line 170
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v5
  .line 171
    invoke-interface { v5 }, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
  .line 173
    invoke-virtual { v4 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v6
    move v1, v2
  :L6
  .line 174
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L15
  .line 175
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 176
    invoke-virtual { v4, v0 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
  .line 177
    const-string v7, "t"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
  .line 178
    const-string v8, "b"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L8
  .line 179
    const-string v7, "v"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v3
    invoke-interface { v5, v0, v3 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  :L7
  .line 198
    add-int/lit8 v0, v1, 1
    move v1, v0
  .line 199
    goto :L6
  :L8
  .line 180
    const-string v8, "i"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L9
  .line 181
    const-string v7, "v"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-interface { v5, v0, v3 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    goto :L7
  :L9
  .line 182
    const-string v8, "l"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L10
  .line 183
    const-string v7, "v"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v8
    invoke-interface { v5, v0, v8, v9 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    goto :L7
  :L10
  .line 184
    const-string v8, "f"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L11
  .line 185
    const-string v7, "v"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v8
    double-to-float v3, v8
    invoke-interface { v5, v0, v3 }, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    goto :L7
  :L11
  .line 186
    const-string v8, "s"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L12
  .line 187
    const-string v7, "v"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v5, v0, v3 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :L7
  :L12
  .line 188
    const-string v8, "ss"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L6
  .line 189
    const-string v7, "v"
    invoke-virtual { v3, v7 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v7
  .line 190
    new-instance v8, Ljava/util/HashSet;
    invoke-direct { v8 }, Ljava/util/HashSet;-><init>()V
    move v3, v2
  :L13
  .line 191
    invoke-virtual { v7 }, Lorg/json/JSONArray;->length()I
    move-result v9
    if-ge v3, v9, :L14
  .line 192
    invoke-virtual { v7, v3 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v9
    invoke-interface { v8, v9 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 191
    add-int/lit8 v3, v3, 1
    goto :L13
  :L14
  .line 194
    invoke-interface { v5, v0, v8 }, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    goto :L7
  :L15
  .line 200
    invoke-interface { v5 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto/16 :L0
.end method

.method restoreLegacy(Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 15
  .prologue
    const/4 v12, 5
    const/4 v1, 2
    const/4 v2, 1
    const/4 v4, 0
  .line 209
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 210
    const-string v3, "TechnoUI"
    const-string v5, "app"
    invoke-virtual { v0, v5 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
  .line 211
    new-instance v0, Ljava/lang/Exception;
    const-string v1, "not a KliroBox / TechnoUI backup"
    invoke-direct { v0, v1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 213
    const-string v3, "prefs"
    invoke-virtual { v0, v3 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v5
  .line 214
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v6
  .line 217
    const-string v0, "android_32"
  .line 218
    const/4 v3, 6
    new-array v7, v3, [[Ljava/lang/String;
    new-array v3, v1, [Ljava/lang/String;
    const-string v8, "sooner_mode"
    aput-object v8, v3, v4
    const-string v8, "android_10_22"
    aput-object v8, v3, v2
    aput-object v3, v7, v4
    new-array v3, v1, [Ljava/lang/String;
    const-string v8, "svelte_mode"
    aput-object v8, v3, v4
    const-string v8, "android_44"
    aput-object v8, v3, v2
    aput-object v3, v7, v2
    new-array v3, v1, [Ljava/lang/String;
    const-string v8, "base_mode"
    aput-object v8, v3, v4
    const-string v8, "android_10_22"
    aput-object v8, v3, v2
    aput-object v3, v7, v1
    const/4 v3, 3
    new-array v8, v1, [Ljava/lang/String;
    const-string v9, "butter_mode"
    aput-object v9, v8, v4
    const-string v9, "android_41_43"
    aput-object v9, v8, v2
    aput-object v8, v7, v3
    const/4 v3, 4
    new-array v8, v1, [Ljava/lang/String;
    const-string v9, "convergence_mode"
    aput-object v9, v8, v4
    const-string v9, "android_40"
    aput-object v9, v8, v2
    aput-object v8, v7, v3
    new-array v3, v1, [Ljava/lang/String;
    const-string v8, "fallback_mode"
    aput-object v8, v3, v4
    const-string v8, "android_23"
    aput-object v8, v3, v2
    aput-object v3, v7, v12
  .line 220
    array-length v8, v7
    move v3, v4
  :L1
    if-ge v3, v8, :L2
    aget-object v9, v7, v3
  .line 221
    aget-object v10, v9, v4
    invoke-virtual { v5, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L16
    aget-object v10, v9, v4
    invoke-virtual { v5, v10 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v10
    const-string v11, "v"
    invoke-virtual { v10, v11 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L16
  .line 222
    aget-object v0, v9, v2
  :L2
  .line 226
    const-string v3, "theme"
    invoke-interface { v6, v3, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 228
    const-string v0, "battery_text"
    invoke-virtual { v5, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L19
  .line 229
    const-string v0, "battery_text"
    const-string v2, "battery_text"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v2
    invoke-interface { v6, v0, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move v0, v1
  :L3
  .line 232
    const-string v2, "volume_beep"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L4
  .line 233
    const-string v2, "use_volume_beep"
    const-string v3, "volume_beep"
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
    const-string v4, "v"
    invoke-virtual { v3, v4 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v3
    invoke-interface { v6, v2, v3 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 234
    add-int/lit8 v0, v0, 1
  :L4
  .line 236
    const-string v2, "ics_volume_panel"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
  .line 237
    const-string v2, "ics_volume_panel"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v2
  .line 238
    const-string v3, "use_volume_panel"
    invoke-interface { v6, v3, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 239
    if-eqz v2, :L5
  .line 240
    const-string v2, "volume_panel_style"
    const-string v3, "ics"
    invoke-interface { v6, v2, v3 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  :L5
  .line 242
    add-int/lit8 v0, v0, 1
  :L6
  .line 244
    const-string v2, "volume_default_stream"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L8
  .line 245
    const-string v2, "volume_default_stream"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
  .line 246
    const-string v3, "volume_default_stream"
    if-lt v2, v1, :L17
    if-gt v2, v12, :L17
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
  :L7
    invoke-interface { v6, v3, v1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 247
    add-int/lit8 v0, v0, 1
  :L8
  .line 249
    const-string v1, "low_battery_warning"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
  .line 250
    const-string v1, "use_low_battery"
    const-string v2, "low_battery_warning"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v2
    invoke-interface { v6, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 251
    add-int/lit8 v0, v0, 1
  :L9
  .line 253
    const-string v1, "notif_access"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L11
  .line 254
    const-string v1, "notif_access"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "v"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 255
    const-string v2, "notif_open_mode"
    const-string v3, "tap"
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L18
    const-string v1, "tap"
  :L10
    invoke-interface { v6, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 256
    add-int/lit8 v0, v0, 1
  :L11
  .line 258
    const-string v1, "block_native_shade"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L12
  .line 259
    const-string v1, "block_system_shade"
    const-string v2, "block_native_shade"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v2
    invoke-interface { v6, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 260
    add-int/lit8 v0, v0, 1
  :L12
  .line 262
    const-string v1, "fullscreen_detect"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L13
  .line 263
    const-string v1, "fullscreen_detect"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "v"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v1
  .line 264
    const-string v2, "status_bar_hide_fullscreen"
    invoke-interface { v6, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 265
    const-string v2, "nav_bar_hide_fullscreen"
    invoke-interface { v6, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 266
    add-int/lit8 v0, v0, 1
  :L13
  .line 268
    const-string v1, "status_bar_side_dp"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L14
  .line 269
    const-string v1, "status_bar_side_padding"
    const-string v2, "status_bar_side_dp"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-interface { v6, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  .line 270
    add-int/lit8 v0, v0, 1
  :L14
  .line 272
    const-string v1, "status_bar_extra_dp"
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L15
  .line 273
    const-string v1, "status_bar_thickness"
    const-string v2, "status_bar_extra_dp"
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "v"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    add-int/lit8 v2, v2, 25
    invoke-interface { v6, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  .line 274
    add-int/lit8 v0, v0, 1
  :L15
  .line 276
    invoke-interface { v6 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 277
    invoke-virtual { v5 }, Lorg/json/JSONObject;->length()I
    move-result v1
    sub-int/2addr v1, v0
    iput v1, p0, Lcom/techno/technoui/settings/backup/BackupActivity;->legacySkipped:I
  .line 278
    return v0
  :L16
  .line 220
    add-int/lit8 v3, v3, 1
    goto/16 :L1
  :L17
  .line 246
    const-string v1, "auto"
    goto/16 :L7
  :L18
  .line 255
    const-string v1, "drag"
    goto/16 :L10
  :L19
    move v0, v2
    goto/16 :L3
.end method

.method toast(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 88
    const/4 v0, 1
    invoke-static { p0, p1, v0 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  .line 89
    return-void
.end method
