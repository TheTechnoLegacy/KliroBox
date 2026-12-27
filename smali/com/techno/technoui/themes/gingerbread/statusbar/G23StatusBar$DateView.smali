.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
.super Landroid/widget/TextView;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "DateView"
.end annotation

.field final rcv:Landroid/content/BroadcastReceiver;

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.field updating:Z

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 433
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
  .line 434
    invoke-direct { p0, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 426
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView$1;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->rcv:Landroid/content/BroadcastReceiver;
  .line 435
    return-void
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 2
  .prologue
  .line 439
    const/4 v0, 0
    return v0
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 467
    invoke-super { p0 }, Landroid/widget/TextView;->onDetachedFromWindow()V
  .line 468
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setUpdates(Z)V
  .line 469
    return-void
.end method

.method setUpdates(Z)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  .prologue
  .line 447
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->updating:Z
    if-eq p1, v0, :L0
  .line 448
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->updating:Z
  .line 449
    if-eqz p1, :L1
  .line 450
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 451
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 452
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 453
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v1, v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 454
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->updateDate()V
  :L0
  .line 463
    return-void
  :L1
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->rcv:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L2
    goto :L0
  :L3
  .line 458
    move-exception v0
    goto :L0
.end method

.method updateDate()V
  .registers 3
  .prologue
  .line 443
    const/4 v0, 1
    invoke-static { v0 }, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;
    move-result-object v0
    new-instance v1, Ljava/util/Date;
    invoke-direct { v1 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setText(Ljava/lang/CharSequence;)V
  .line 444
    return-void
.end method
