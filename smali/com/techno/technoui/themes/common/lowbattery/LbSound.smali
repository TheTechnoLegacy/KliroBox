.class public final Lcom/techno/technoui/themes/common/lowbattery/LbSound;
.super Ljava/lang/Object;
.source "LbSound.java"

.field public static force:Z

.field static lastLevel:I

.field static lastPlug:I

.field static low:Z

.method static constructor <clinit>()V
  .registers 1
  .prologue
    const/4 v0, 0
  .line 16
    sput v0, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->lastLevel:I
    sput v0, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->lastPlug:I
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    return-void
.end method

.method public static play(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L8 } :L9
  .registers 10
  .prologue
    const/4 v7, 0
    const/4 v6, 1
  :L0
  .line 41
    sget-boolean v0, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->force:Z
    if-nez v0, :L2
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "power_sounds_enabled"
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eq v0, v6, :L2
    move v0, v6
  :L1
  .line 77
    return v0
  :L2
  .line 44
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 45
    const-string v0, "low_battery_sound_choice"
    const-string v2, "auto"
    invoke-interface { v1, v0, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 46
    const-string v2, "system"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
    move v0, v7
  .line 47
    goto :L1
  :L3
  .line 49
    const-string v2, "none"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
    move v0, v6
  .line 50
    goto :L1
  :L4
  .line 52
    const-string v2, "auto"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L5
  .line 53
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads;->autoSound(Landroid/content/SharedPreferences;)Ljava/lang/String;
    move-result-object v0
  :L5
  .line 56
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "lb_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "raw"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v0, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 57
    if-nez v0, :L7
    move v0, v7
  .line 58
    goto :L1
  :L7
  .line 60
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;
    move-result-object v8
  .line 61
    new-instance v0, Landroid/media/MediaPlayer;
    invoke-direct { v0 }, Landroid/media/MediaPlayer;-><init>()V
  .line 62
    invoke-virtual { v8 }, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object v1
    invoke-virtual { v8 }, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J
    move-result-wide v2
    invoke-virtual { v8 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v4
    invoke-virtual/range { v0 .. v5 }, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
  .line 63
    invoke-virtual { v8 }, Landroid/content/res/AssetFileDescriptor;->close()V
  .line 64
    new-instance v1, Landroid/media/AudioAttributes$Builder;
    invoke-direct { v1 }, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/16 v2, 13
  .line 65
    invoke-virtual { v1, v2 }, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v1
    const/4 v2, 4
  .line 66
    invoke-virtual { v1, v2 }, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v1
  .line 64
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V
  .line 67
    new-instance v1, Lcom/techno/technoui/themes/common/lowbattery/LbSound$1;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/common/lowbattery/LbSound$1;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
  .line 73
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->prepare()V
  .line 74
    invoke-virtual { v0 }, Landroid/media/MediaPlayer;->start()V
  :L8
    move v0, v6
  .line 75
    goto/16 :L1
  :L9
  .line 76
    move-exception v0
    move v0, v7
  .line 77
    goto/16 :L1
.end method

.method public static step(II)I
  .registers 6
  .prologue
    const/16 v3, 15
    const/4 v0, 1
    const/4 v1, 0
  .line 24
  .line 25
    sget-boolean v2, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->low:Z
    if-nez v2, :L2
    if-nez p1, :L2
    if-ltz p0, :L2
    if-gt p0, v3, :L2
    sget v2, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->lastPlug:I
    if-nez v2, :L0
    sget v2, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->lastLevel:I
    if-le v2, v3, :L2
  :L0
  .line 26
    sput-boolean v0, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->low:Z
  :L1
  .line 32
    sput p0, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->lastLevel:I
  .line 33
    sput p1, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->lastPlug:I
  .line 34
    return v0
  :L2
  .line 28
    sget-boolean v0, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->low:Z
    if-eqz v0, :L4
    if-nez p1, :L3
    const/16 v0, 20
    if-lt p0, v0, :L4
  :L3
  .line 29
    sput-boolean v1, Lcom/techno/technoui/themes/common/lowbattery/LbSound;->low:Z
  .line 30
    const/4 v0, 2
    goto :L1
  :L4
    move v0, v1
    goto :L1
.end method
