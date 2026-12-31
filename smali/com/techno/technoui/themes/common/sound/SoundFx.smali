.class public final Lcom/techno/technoui/themes/common/sound/SoundFx;
.super Ljava/lang/Object;
.source "SoundFx.java"

.field static ctx:Landroid/content/Context;

.field static lastShotId:J

.field static lastTap:J

.field static obs:Landroid/database/ContentObserver;

.field static rcv:Landroid/content/BroadcastReceiver;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 31
    const-wide/16 v0, -1
    sput-wide v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->lastShotId:J
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    return-void
.end method

.method static checkShot()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .catchall { :L0 .. :L1 } :L9
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L7
  .catchall { :L3 .. :L4 } :L9
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L13
  .catchall { :L5 .. :L6 } :L12
  .registers 10
  .prologue
    const/4 v6, 0
  :L0
  .line 106
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
  :L1
    move-result v0
    if-eqz v0, :L3
  .line 125
    if-eqz v6, :L2
  .line 126
    invoke-interface { v6 }, Landroid/database/Cursor;->close()V
  :L2
  .line 129
    return-void
  :L3
  .line 109
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 3
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    const-string v4, "_id"
    aput-object v4, v2, v3
    const/4 v3, 1
    const-string v4, "_display_name"
    aput-object v4, v2, v3
    const/4 v3, 2
    const-string v4, "date_added"
    aput-object v4, v2, v3
    const/4 v3, 0
    const/4 v4, 0
    const-string v5, "date_added DESC"
    invoke-virtual/range { v0 .. v5 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
  :L4
    move-result-object v0
  .line 113
    if-eqz v0, :L6
  :L5
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result v1
    if-eqz v1, :L6
  .line 114
    const/4 v1, 0
    invoke-interface { v0, v1 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v2
  .line 115
    const/4 v1, 1
    invoke-interface { v0, v1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v1
  .line 116
    const/4 v4, 2
    invoke-interface { v0, v4 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v4
  .line 117
    sget-wide v6, Lcom/techno/technoui/themes/common/sound/SoundFx;->lastShotId:J
    cmp-long v6, v2, v6
    if-eqz v6, :L6
    if-eqz v1, :L6
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    const-string v6, "screenshot"
    invoke-virtual { v1, v6 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L6
  .line 118
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    const-wide/16 v8, 1000
    div-long/2addr v6, v8
    sub-long v4, v6, v4
    const-wide/16 v6, 15
    cmp-long v1, v4, v6
    if-gez v1, :L6
  .line 119
    sput-wide v2, Lcom/techno/technoui/themes/common/sound/SoundFx;->lastShotId:J
  .line 120
    sget-object v1, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    const-string v2, "shot"
    const/4 v3, 0
    const/4 v4, 0
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
  :L6
  .line 125
    if-eqz v0, :L2
  .line 126
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
    goto :L2
  :L7
  .line 123
    move-exception v0
    move-object v0, v6
  :L8
  .line 125
    if-eqz v0, :L2
  .line 126
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
    goto :L2
  :L9
  .line 125
    move-exception v0
    move-object v1, v0
  :L10
    if-eqz v6, :L11
  .line 126
    invoke-interface { v6 }, Landroid/database/Cursor;->close()V
  :L11
  .line 128
    throw v1
  :L12
  .line 125
    move-exception v1
    move-object v6, v0
    goto :L10
  :L13
  .line 123
    move-exception v1
    goto :L8
.end method

.method public static onEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 7
  :L0
  .prologue
  .line 88
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    if-eqz v0, :L1
    invoke-virtual { p0 }, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 89
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0 }, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "android.widget.FrameLayout"
  .line 90
    invoke-virtual { p0 }, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 101
    return-void
  :L2
  .line 93
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 94
    sget-wide v2, Lcom/techno/technoui/themes/common/sound/SoundFx;->lastTap:J
    sub-long v2, v0, v2
    const-wide/16 v4, 120
    cmp-long v2, v2, v4
    if-lez v2, :L1
  .line 95
    sput-wide v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->lastTap:J
  .line 96
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    const-string v1, "tap"
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
  :L3
    goto :L1
  :L4
  .line 99
    move-exception v0
    goto :L1
.end method

.method public static play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
  .catch Ljava/lang/Throwable; { :L0 .. :L10 } :L6
  .registers 11
  :L0
  .prologue
  .line 134
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 135
    if-nez p3, :L2
    const-string v0, "sounds_enabled"
    const/4 v2, 0
    invoke-interface { v1, v0, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L2
  :L1
  .line 173
    return-void
  :L2
  .line 138
    if-nez p2, :L4
  .line 139
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "snd_"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v0, "tap"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
    const-string v0, "off"
  :L3
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  :L4
  .line 141
    const-string v0, "off"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 144
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct { v0 }, Landroid/media/MediaPlayer;-><init>()V
  .line 145
    new-instance v2, Ljava/io/File;
    invoke-virtual { p0 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "snd_"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-direct { v2, v3, v4 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 146
    const-string v3, "custom"
    invoke-virtual { v3, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L8
    invoke-virtual { v2 }, Ljava/io/File;->exists()Z
    move-result v3
    if-eqz v3, :L8
  .line 147
    invoke-virtual { v2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V
  :L5
  .line 160
    new-instance v1, Landroid/media/AudioAttributes$Builder;
    invoke-direct { v1 }, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/16 v2, 13
  .line 161
    invoke-virtual { v1, v2 }, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v1
    const/4 v2, 4
  .line 162
    invoke-virtual { v1, v2 }, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v1
  .line 160
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V
  .line 163
    new-instance v1, Lcom/techno/technoui/themes/common/sound/SoundFx$3;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/sound/SoundFx$3;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
  .line 169
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->prepare()V
  .line 170
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->start()V
    goto/16 :L1
  :L6
  .line 171
    move-exception v0
    goto/16 :L1
  :L7
  .line 139
    const-string v0, "default"
    goto :L3
  :L8
  .line 149
    const-string v2, "sounds_pack"
    const-string v3, "a44"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 150
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "snd_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 151
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "raw"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v1, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 152
    if-nez v1, :L9
  .line 153
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->release()V
    goto/16 :L1
  :L9
  .line 156
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;
    move-result-object v6
  .line 157
    invoke-virtual { v6 }, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object v1
    invoke-virtual { v6 }, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J
    move-result-wide v2
    invoke-virtual { v6 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v4
    invoke-virtual/range { v0 .. v5 }, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
  .line 158
    invoke-virtual { v6 }, Landroid/content/res/AssetFileDescriptor;->close()V
  :L10
    goto/16 :L5
.end method

.method public static start(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  .prologue
  .line 34
    invoke-static { }, Lcom/techno/technoui/themes/common/sound/SoundFx;->stop()V
  :L0
  .line 36
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
  .line 37
    new-instance v0, Lcom/techno/technoui/themes/common/sound/SoundFx$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/sound/SoundFx$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->rcv:Landroid/content/BroadcastReceiver;
  .line 52
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 53
    const-string v1, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 54
    const-string v1, "android.intent.action.USER_PRESENT"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 55
    const-string v1, "android.intent.action.ACTION_POWER_CONNECTED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 56
    const-string v1, "android.intent.action.ACTION_POWER_DISCONNECTED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 57
    sget-object v1, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    sget-object v2, Lcom/techno/technoui/themes/common/sound/SoundFx;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 58
    new-instance v0, Lcom/techno/technoui/themes/common/sound/SoundFx$2;
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/sound/SoundFx$2;-><init>(Landroid/os/Handler;)V
    sput-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->obs:Landroid/database/ContentObserver;
  .line 64
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    sget-object v3, Lcom/techno/technoui/themes/common/sound/SoundFx;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  :L1
  .line 67
    return-void
  :L2
  .line 65
    move-exception v0
    goto :L1
.end method

.method public static stop()V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L3
  .registers 3
  .prologue
    const/4 v2, 0
  :L0
  .line 71
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    if-eqz v0, :L2
  .line 72
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->rcv:Landroid/content/BroadcastReceiver;
    if-eqz v0, :L1
  .line 73
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    sget-object v1, Lcom/techno/technoui/themes/common/sound/SoundFx;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 75
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->obs:Landroid/database/ContentObserver;
    if-eqz v0, :L2
  .line 76
    sget-object v0, Lcom/techno/technoui/themes/common/sound/SoundFx;->ctx:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/common/sound/SoundFx;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L2
  .line 81
    sput-object v2, Lcom/techno/technoui/themes/common/sound/SoundFx;->rcv:Landroid/content/BroadcastReceiver;
  .line 82
    sput-object v2, Lcom/techno/technoui/themes/common/sound/SoundFx;->obs:Landroid/database/ContentObserver;
  .line 83
    return-void
  :L3
  .line 79
    move-exception v0
    goto :L2
.end method
