.class public final Lcom/techno/technoui/themes/common/lockscreen/RootShell;
.super Ljava/lang/Object;
.source "RootShell.java"

.method constructor <init>()V
  .registers 1
  .prologue
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static bindWidget(Landroid/content/Context;ILandroid/content/ComponentName;)Z
  .registers 10
  .prologue
    const/4 v6, 3
    const/4 v5, 2
    const/4 v4, 0
    const/4 v0, 1
  .line 41
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CLASSPATH="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " app_process /system/bin com.techno.technoui.themes.common.lockscreen.RootBind "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 42
    invoke-virtual { p2 }, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 43
    const/4 v2, 4
    new-array v2, v2, [Ljava/lang/String;
    const-string v3, "su"
    aput-object v3, v2, v4
    const-string v3, "1000"
    aput-object v3, v2, v0
    const-string v3, "-c"
    aput-object v3, v2, v5
    aput-object v1, v2, v6
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell;->run([Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 44
    const-string v3, "OK"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 48
    return v0
  :L1
  .line 47
    new-array v2, v6, [Ljava/lang/String;
    const-string v3, "su"
    aput-object v3, v2, v4
    const-string v3, "-c"
    aput-object v3, v2, v0
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "su 1000 -c '"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "'"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    aput-object v0, v2, v5
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell;->run([Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 48
    const-string v1, "OK"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    goto :L0
.end method

.method static dismissKeyguard()V
  .registers 1
  .prologue
  .line 53
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/RootShell$2;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell$2;-><init>()V
  .line 58
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell$2;->start()V
  .line 59
    return-void
.end method

.method static run([Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L3
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L3
  .registers 7
  :L0
  .prologue
  .line 12
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v0
  .line 13
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/RootShell$1;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell$1;-><init>(Ljava/lang/Process;)V
  .line 24
    invoke-virtual { v1 }, Ljava/lang/Thread;->start()V
  .line 25
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/InputStreamReader;
    invoke-virtual { v0 }, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v4
    invoke-direct { v3, v4 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { v2, v3 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  .line 26
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
  :L1
  .line 28
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :L5
  .line 29
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v5, 10
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
    goto :L1
  :L3
  .line 34
    move-exception v0
  .line 35
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "ERR "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
    return-object v0
  :L5
  .line 31
    invoke-virtual { v0 }, Ljava/lang/Process;->waitFor()I
  .line 32
    invoke-virtual { v1 }, Ljava/lang/Thread;->interrupt()V
  .line 33
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
  :L6
    move-result-object v0
    goto :L4
.end method
