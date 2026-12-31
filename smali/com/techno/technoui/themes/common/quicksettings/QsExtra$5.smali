.class public Lcom/techno/technoui/themes/common/quicksettings/QsExtra$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->startRecording()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 233
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 8
  .prologue
    const/4 v6, 0
  :L0
  .line 236
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "/sdcard/Movies/ScreenRecord_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    new-instance v1, Ljava/text/SimpleDateFormat;
    const-string v2, "yyyyMMdd_HHmmss"
    invoke-direct { v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v1, v2 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".mp4"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 237
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1
    const/4 v2, 3
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    const-string v4, "su"
    aput-object v4, v2, v3
    const/4 v3, 1
    const-string v4, "-c"
    aput-object v4, v2, v3
    const/4 v3, 2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "mkdir -p /sdcard/Movies; screenrecord --time-limit 180 "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    aput-object v0, v2, v3
    invoke-virtual { v1, v2 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v0
  .line 238
    invoke-virtual { v0 }, Ljava/lang/Process;->waitFor()I
  :L1
  .line 241
    sput-boolean v6, Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->recording:Z
  .line 242
    return-void
  :L2
  .line 239
    move-exception v0
    goto :L1
.end method
