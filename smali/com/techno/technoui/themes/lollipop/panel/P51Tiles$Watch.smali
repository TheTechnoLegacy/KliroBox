.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
.super Ljava/lang/Object;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Watch"
.end annotation

.field final c:Landroid/content/Context;

.field final changed:Ljava/lang/Runnable;

.field final obs:Landroid/database/ContentObserver;

.field on:Z

.field final rx:Landroid/content/BroadcastReceiver;

.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 58
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 45
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->rx:Landroid/content/BroadcastReceiver;
  .line 51
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$2;
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->obs:Landroid/database/ContentObserver;
  .line 59
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->c:Landroid/content/Context;
  .line 60
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->changed:Ljava/lang/Runnable;
  .line 61
    return-void
.end method

.method set(Z)V
  .catch Ljava/lang/Throwable; { :L2 .. :L5 } :L3
  .registers 6
  .prologue
  .line 64
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->on:Z
    if-ne p1, v0, :L1
  :L0
  .line 90
    return-void
  :L1
  .line 67
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->on:Z
  .line 69
    if-eqz p1, :L4
  :L2
  .line 70
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 71
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 72
    const-string v1, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 73
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 74
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 75
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 76
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 77
    const-string v1, "android.location.MODE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 78
    const-string v1, "android.location.PROVIDERS_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 79
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->c:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    sget-object v1, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;
    const/4 v2, 1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
  :L3
  .line 87
    move-exception v0
    goto :L0
  :L4
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->c:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->rx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->c:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->obs:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L5
    goto :L0
.end method
