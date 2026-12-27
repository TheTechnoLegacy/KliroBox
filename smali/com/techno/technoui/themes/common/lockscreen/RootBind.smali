.class public final Lcom/techno/technoui/themes/common/lockscreen/RootBind;
.super Ljava/lang/Object;
.source "RootBind.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static main([Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L9 } :L10
  .catch Ljava/lang/Throwable; { :L12 .. :L18 } :L10
  .registers 11
  .prologue
    const/4 v1, 0
  .line 16
    const/4 v0, 0
  :L0
    aget-object v0, p0, v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
  .line 17
    const/4 v0, 1
    aget-object v0, p0, v0
    invoke-static { v0 }, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;
    move-result-object v4
  .line 18
    const-string v0, "android.os.ServiceManager"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
  .line 19
    const-string v2, "getService"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Class;
    const/4 v6, 0
    const-class v7, Ljava/lang/String;
    aput-object v7, v5, v6
    invoke-virtual { v0, v2, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v2, 0
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Object;
    const/4 v6, 0
    const-string v7, "appwidget"
    aput-object v7, v5, v6
    invoke-virtual { v0, v2, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/IBinder;
  .line 20
    const-string v2, "com.android.internal.appwidget.IAppWidgetService$Stub"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
  .line 21
    const-string v5, "asInterface"
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Class;
    const/4 v7, 0
    const-class v8, Landroid/os/IBinder;
    aput-object v8, v6, v7
    invoke-virtual { v2, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    const/4 v5, 0
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    const/4 v7, 0
    aput-object v0, v6, v7
    invoke-virtual { v2, v5, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
  .line 22
    invoke-virtual { v5 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;
    move-result-object v2
    array-length v6, v2
    move v0, v1
  :L1
    if-ge v0, v6, :L17
    aget-object v7, v2, v0
  .line 23
    invoke-virtual { v7 }, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;
    move-result-object v8
    const-string v9, "bindAppWidgetId"
    invoke-virtual { v8, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :L2
  .line 22
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 26
    invoke-virtual { v7 }, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;
    move-result-object v6
  .line 27
    array-length v0, v6
    new-array v8, v0, [Ljava/lang/Object;
    move v2, v1
    move v0, v1
  :L3
  .line 29
    array-length v1, v6
    if-ge v2, v1, :L14
  .line 30
    aget-object v1, v6, v2
    const-class v9, Ljava/lang/String;
    if-ne v1, v9, :L5
  .line 31
    const-string v1, "android"
    aput-object v1, v8, v2
  :L4
  .line 29
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L3
  :L5
  .line 32
    aget-object v1, v6, v2
    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    if-ne v1, v9, :L8
  .line 33
    if-nez v0, :L7
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
  :L6
    aput-object v1, v8, v2
  .line 34
    add-int/lit8 v0, v0, 1
    goto :L4
  :L7
  .line 33
    const/4 v1, 0
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    goto :L6
  :L8
  .line 35
    aget-object v1, v6, v2
    const-class v9, Landroid/content/ComponentName;
    if-ne v1, v9, :L12
  .line 36
    aput-object v4, v8, v2
  :L9
    goto :L4
  :L10
  .line 52
    move-exception v0
  .line 53
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "ERR "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
  :L11
  .line 55
    return-void
  :L12
  .line 37
    aget-object v1, v6, v2
    const-class v9, Landroid/os/Bundle;
    if-ne v1, v9, :L13
  .line 38
    const/4 v1, 0
    aput-object v1, v8, v2
    goto :L4
  :L13
  .line 40
    const/4 v1, 0
    aput-object v1, v8, v2
    goto :L4
  :L14
  .line 43
    invoke-virtual { v7, v5, v8 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 44
    if-eqz v0, :L15
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-virtual { v1, v0 }, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L16
  :L15
  .line 45
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;
    const-string v1, "OK"
    invoke-virtual { v0, v1 }, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    goto :L11
  :L16
  .line 48
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;
    const-string v1, "DENIED"
    invoke-virtual { v0, v1 }, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    goto :L11
  :L17
  .line 51
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;
    const-string v1, "NOAPI"
    invoke-virtual { v0, v1 }, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
  :L18
    goto :L11
.end method
