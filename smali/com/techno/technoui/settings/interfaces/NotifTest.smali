.class public final Lcom/techno/technoui/settings/interfaces/NotifTest;
.super Ljava/lang/Object;
.source "NotifTest.java"

.field final static CHANNEL:Ljava/lang/String; = "techno_test_notification"

.field final static ID:I = 7101

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static post(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L5 } :L6
  .catch Ljava/lang/Throwable; { :L7 .. :L8 } :L6
  .registers 10
  .prologue
    const/4 v8, 1
  :L0
  .line 18
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 19
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 24
    if-lt v1, v2, :L2
    invoke-virtual { v0 }, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v1
    if-nez v1, :L2
  .line 20
    const-string v0, "Notifications are blocked for this app in Android settings"
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  :L1
  .line 56
    return-void
  :L2
  .line 24
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 26
    if-lt v1, v2, :L7
  .line 26
    const-string v1, "android.app.NotificationChannel"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
  .line 27
    const/4 v2, 3
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    const-class v4, Ljava/lang/String;
    aput-object v4, v2, v3
    const/4 v3, 1
    const-class v4, Ljava/lang/CharSequence;
    aput-object v4, v2, v3
    const/4 v3, 2
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v2, v3
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v2
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    const-string v5, "techno_test_notification"
    aput-object v5, v3, v4
    const/4 v4, 1
    const-string v5, "Test notification"
    aput-object v5, v3, v4
    const/4 v4, 2
    const/4 v5, 4
  .line 28
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v2, v3 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
  .line 29
    const-string v3, "enableVibration"
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Class;
    const/4 v5, 0
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v6, v4, v5
    invoke-virtual { v1, v3, v4 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v3
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v5, 0
    const/4 v6, 1
    invoke-static { v6 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v6
    aput-object v6, v4, v5
    invoke-virtual { v3, v2, v4 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 30
    const-class v3, Landroid/app/NotificationManager;
    const-string v4, "createNotificationChannel"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Class;
    const/4 v6, 0
    aput-object v1, v5, v6
    invoke-virtual { v3, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    aput-object v2, v3, v4
    invoke-virtual { v1, v0, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 31
    const-class v1, Landroid/app/Notification$Builder;
    const/4 v2, 2
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    const-class v4, Landroid/content/Context;
    aput-object v4, v2, v3
    const/4 v3, 1
    const-class v4, Ljava/lang/String;
    aput-object v4, v2, v3
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v1
    const/4 v2, 2
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0
    aput-object p0, v2, v3
    const/4 v3, 1
    const-string v4, "techno_test_notification"
    aput-object v4, v2, v3
    invoke-virtual { v1, v2 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/Notification$Builder;
    move-object v2, v1
  :L3
  .line 37
    new-instance v3, Landroid/content/Intent;
    const-class v1, Lcom/techno/technoui/settings/interfaces/NotificationSettingsActivity;
    invoke-direct { v3, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 38
    const/high16 v1, 0x10000000
    invoke-virtual { v3, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 39
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 23
    if-lt v1, v4, :L9
    const/high16 v1, 0xc000000
  :L4
  .line 41
    const/4 v4, 0
    invoke-static { p0, v4, v3, v1 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v1
  .line 42
    const-string v3, "This is a test notification. Swipe it away or tap it to open the notification settings."
  .line 43
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    const-string v5, "ic_launcher"
    const-string v6, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v4, v5, v6, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v2, v4 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
  .line 44
    const-string v4, "Test notification"
    invoke-virtual { v2, v4 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
  .line 45
    const-string v4, "This is a test notification."
    invoke-virtual { v2, v4 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
  .line 46
    const-string v4, "Test notification"
    invoke-virtual { v2, v4 }, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
  .line 47
    new-instance v4, Landroid/app/Notification$BigTextStyle;
    invoke-direct { v4 }, Landroid/app/Notification$BigTextStyle;-><init>()V
    invoke-virtual { v4, v3 }, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;
  .line 48
    invoke-virtual { v2, v1 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
  .line 49
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;
  .line 50
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;
  .line 51
    const v3, 17301577
    const-string v4, "Settings"
    invoke-virtual { v2, v3, v4, v1 }, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
  .line 52
    const/16 v1, 7101
    invoke-virtual { v2 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
  :L5
    goto/16 :L1
  :L6
  .line 53
    move-exception v0
  .line 54
    const-string v0, "Could not post the test notification"
    invoke-static { p0, v0, v8 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    goto/16 :L1
  :L7
  .line 33
    new-instance v1, Landroid/app/Notification$Builder;
    invoke-direct { v1, p0 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V
  .line 34
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;
  .line 35
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;
  :L8
    move-object v2, v1
    goto/16 :L3
  :L9
  .line 40
    const/high16 v1, 0x8000000
    goto :L4
.end method
