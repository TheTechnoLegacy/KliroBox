.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;
  }
.end annotation

.field public added:Z

.field private alarms:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;

.field private final bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;

.field private battery:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;

.field private final byKey:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;",
      ">;"
    }
  .end annotation
.end field

.field private clearing:Z

.field private final dismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;

.field private final emptyShade:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;

.field private list:[Landroid/service/notification/StatusBarNotification;

.field private open:Z

.field private final panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.field private final rows:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;

.field private final scrim:Landroid/view/View;

.field private final stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;

.field private final stamps:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private final sweep:Ljava/lang/Runnable;

.field private final themed:Landroid/content/Context;

.field private touching:Z

.field private final window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;

.field private final wm:Landroid/view/WindowManager;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 7
  .prologue
    const/4 v3, -1
    const/4 v4, 0
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 69
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
  .line 70
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stamps:Ljava/util/HashMap;
  .line 71
    new-array v0, v4, [Landroid/service/notification/StatusBarNotification;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->list:[Landroid/service/notification/StatusBarNotification;
  .line 78
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->sweep:Ljava/lang/Runnable;
  .line 88
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 89
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->wm:Landroid/view/WindowManager;
  .line 90
    new-instance v0, Landroid/view/ContextThemeWrapper;
    const v1, 16974372
    invoke-direct { v0, p1, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/R;->init(Landroid/content/Context;)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->density:F
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->status_bar_height:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->statusBarHeight:I
  .line 95
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    iput-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iput-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->window:Landroid/view/View;
  .line 98
    new-instance v0, Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->scrim:Landroid/view/View;
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->scrim:Landroid/view/View;
    const/high16 v1, 0xff000000
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->scrim:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->scrim:Landroid/view/View;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v3, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 103
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Lcom/techno/technoui/themes/lollipop/panel/P51Shade$1;)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_expanded:I
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    invoke-virtual { v0, v1, v2, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->addView(Landroid/view/View;)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setStatusBar(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;)V
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setBar(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;)V
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
    iput-object v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->listener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
  .line 128
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$3;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->rows:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->notification_stack_scroller:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setPhoneStatusBar(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;)V
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v1
  .line 138
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_notification_keyguard_overflow:I
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v0, v2, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;
  .line 140
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->setVisibility(I)V
  .line 141
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->addView(Landroid/view/View;)V
  .line 142
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_notification_speed_bump:I
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v0, v3, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setSpeedBumpView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;)V
  .line 143
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_no_notifications:I
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v0, v2, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->emptyShade:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->emptyShade:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setEmptyShadeView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;)V
  .line 145
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_notification_dismiss_all:I
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v0, v2, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->dismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->dismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setOnButtonClickListener(Landroid/view/View$OnClickListener;)V
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->dismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setDismissView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;)V
  .line 154
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->setUpHeader()V
  .line 155
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->setUpQs()V
  .line 156
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Z
  .registers 2
  .prologue
  .line 55
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->touching:Z
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 55
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->cancel(Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    return-object v0
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/util/HashMap;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
    return-object v0
.end method

.method static synthetic access$1300(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/util/HashMap;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stamps:Ljava/util/HashMap;
    return-object v0
.end method

.method static synthetic access$1402(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Z)Z
  .registers 2
  .prologue
  .line 55
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->clearing:Z
    return p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/view/View;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->scrim:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Z)Z
  .registers 2
  .prologue
  .line 55
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->open:Z
    return p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->sweep:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .registers 1
  .prologue
  .line 55
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->clearAll()V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)Landroid/accessibilityservice/AccessibilityService;
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    return-object v0
.end method

.method private attach()V
  .registers 7
  .prologue
    const/4 v1, -1
  .line 421
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-eqz v0, :L1
  :L0
  .line 433
    return-void
  :L1
  .line 424
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    move v2, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 428
    const/16 v1, 48
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 429
    const-string v1, "L51Shade"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 430
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->wm:Landroid/view/WindowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    invoke-interface { v1, v2, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 431
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
  .line 432
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->update()V
    goto :L0
.end method

.method private bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L8
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 313
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->expanded:I
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  :L0
  .line 316
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->rows:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
    invoke-virtual { v3, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->contracted(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v3
  .line 317
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->rows:Lcom/techno/technoui/themes/lollipop/panel/P51Rows;
    invoke-virtual { v4, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Rows;->expanded(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
  :L1
    move-result-object v4
  .line 322
    if-nez p3, :L2
  .line 323
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->reset(Z)V
  :L2
  .line 325
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setContractedChild(Landroid/view/View;)V
  .line 326
    if-eqz v4, :L3
  .line 327
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setExpandedChild(Landroid/view/View;)V
  :L3
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v3, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_min_height:I
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 330
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    sget v5, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_max_height:I
    invoke-virtual { v3, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v3
  .line 331
    invoke-virtual { p1, v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setHeightRange(II)V
  .line 332
    if-eqz v4, :L9
    move v0, v1
  :L4
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setExpandable(Z)V
  .line 333
    const/high16 v0, 0x40000
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setDescendantFocusability(I)V
  .line 334
    invoke-virtual { p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setStatusBarNotification(Landroid/service/notification/StatusBarNotification;)V
  .line 335
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-object v3, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
  .line 336
    if-nez v3, :L10
    const/4 v0, 0
  :L5
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 350
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->veto:I
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 351
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v3
    if-eqz v3, :L11
  :L6
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 352
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;
    invoke-direct { v2, p0, p2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$7;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)V
    invoke-virtual { v0, v2 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 361
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->notifyContentUpdated()V
  .line 362
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->requestLayout()V
  :L7
  .line 363
    return v1
  :L8
  .line 318
    move-exception v0
  .line 319
    const-string v1, "p51"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "row "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v1, v3, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    move v1, v2
  .line 320
    goto :L7
  :L9
    move v0, v2
  .line 332
    goto :L4
  :L10
  .line 336
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;
    invoke-direct { v0, p0, v3, p2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$6;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
    goto :L5
  :L11
  .line 351
    const/16 v2, 8
    goto :L6
.end method

.method private cancel(Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 368
    invoke-static { p1 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L1
  .line 372
    return-void
  :L2
  .line 369
    move-exception v0
    goto :L1
.end method

.method private clearAll()V
  .registers 11
  .prologue
    const/4 v6, 1
    const/4 v1, 0
  .line 376
    new-instance v9, Ljava/util/ArrayList;
    invoke-direct { v9 }, Ljava/util/ArrayList;-><init>()V
    move v0, v1
  :L0
  .line 377
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L2
  .line 378
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 379
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v3
    if-eqz v3, :L1
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v3
    if-nez v3, :L1
  .line 380
    invoke-virtual { v9, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L1
  .line 377
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 383
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 384
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->list:[Landroid/service/notification/StatusBarNotification;
    array-length v3, v2
  :L3
    if-ge v1, v3, :L5
    aget-object v4, v2, v1
  .line 385
    if-eqz v4, :L4
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v5
    if-eqz v5, :L4
  .line 386
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L4
  .line 384
    add-int/lit8 v1, v1, 1
    goto :L3
  :L5
  .line 389
    invoke-virtual { v9 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-eqz v1, :L7
  :L6
  .line 416
    return-void
  :L7
  .line 392
    iput-boolean v6, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->clearing:Z
  .line 393
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setDismissAllInProgress(Z)V
  .line 394
    new-instance v6, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;
    invoke-direct { v6, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$8;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Ljava/util/ArrayList;)V
  .line 410
    const/16 v1, 140
    const/16 v3, 180
  .line 411
    invoke-virtual { v9 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v7, v0
    move v8, v1
  :L8
    if-ltz v7, :L6
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v9, v7 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    if-nez v7, :L10
    move-object v2, v6
  :L9
    const-wide/16 v4, 260
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->dismissViewAnimated(Landroid/view/View;Ljava/lang/Runnable;IJ)V
  .line 413
    const/16 v0, 50
    add-int/lit8 v1, v8, -10
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 414
    add-int/2addr v3, v1
  .line 411
    add-int/lit8 v0, v7, -1
    move v7, v0
    move v8, v1
    goto :L8
  :L10
  .line 412
    const/4 v2, 0
    goto :L9
.end method

.method private setUpHeader()V
  .registers 9
  .prologue
    const/4 v4, -1
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->header:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
  .line 160
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->battery:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v2, v3 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;-><init>(Landroid/content/Context;)V
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 161
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->signal_cluster:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v2, v3 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;-><init>(Landroid/content/Context;)V
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 162
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setActivityStarter(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;)V
  .line 163
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->battery:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
  .line 164
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->alarms:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
  .line 165
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->battery:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setBatteryController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;)V
  .line 166
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->alarms:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setNextAlarmController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;)V
  .line 167
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;-><init>(Landroid/content/Context;)V
  .line 168
    const/4 v2, 0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    const-string v5, "l51_ic_qs_default_user"
    const-string v6, "drawable"
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
  .line 169
    invoke-virtual { v7 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
  .line 168
    invoke-virtual { v4, v5, v6, v7 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->set(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
  .line 170
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setUserInfoController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;)V
  .line 171
    return-void
.end method

.method private setUpQs()V
  .registers 5
  .prologue
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->quick_settings_panel:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
  .line 175
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v3
    invoke-direct { v1, v2, v3, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;)V
  .line 176
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;->addAll(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;)V
  .line 177
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setHost(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;)V
  .line 178
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->getTiles()Ljava/util/Collection;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setTiles(Ljava/util/Collection;)V
  .line 179
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$id;->header:I
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setQSPanel(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
  .line 180
    return-void
.end method

.method private update()V
  .registers 15
  .prologue
    const/4 v3, 1
    const/4 v4, 0
  .line 256
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct { v7 }, Ljava/util/ArrayList;-><init>()V
  .line 257
    new-instance v8, Ljava/util/HashMap;
    invoke-direct { v8 }, Ljava/util/HashMap;-><init>()V
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->list:[Landroid/service/notification/StatusBarNotification;
    array-length v0, v0
    add-int/lit8 v0, v0, -1
    move v6, v0
    move v5, v4
  :L0
    if-ltz v6, :L9
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->list:[Landroid/service/notification/StatusBarNotification;
    aget-object v9, v0, v6
  .line 261
    if-nez v9, :L2
    move v0, v5
  :L1
  .line 259
    add-int/lit8 v1, v6, -1
    move v6, v1
    move v5, v0
    goto :L0
  :L2
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 265
    if-nez v0, :L6
    move v2, v3
  :L3
  .line 266
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stamps:Ljava/util/HashMap;
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v1, v10 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Long;
  .line 267
    if-eqz v2, :L4
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v10, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->status_bar_notification_row:I
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 269
    invoke-virtual { v0, v10, v11, v4 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 270
    new-instance v10, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$5;
    invoke-direct { v10, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .line 274
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v11
  .line 270
    invoke-virtual { v0, v10, v11 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setExpansionLogger(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;Ljava/lang/String;)V
  :L4
  .line 276
    if-nez v2, :L5
    if-eqz v1, :L5
    invoke-virtual { v1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v10
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getPostTime()J
    move-result-wide v12
    cmp-long v1, v10, v12
    if-eqz v1, :L8
  :L5
  .line 277
    invoke-direct { p0, v0, v9, v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bind(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/service/notification/StatusBarNotification;Z)Z
    move-result v1
    if-nez v1, :L7
    move v0, v5
  .line 278
    goto :L1
  :L6
    move v2, v4
  .line 265
    goto :L3
  :L7
  .line 280
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stamps:Ljava/util/HashMap;
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getPostTime()J
    move-result-wide v10
    invoke-static { v10, v11 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v10
    invoke-virtual { v1, v2, v10 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
  .line 282
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v8, v1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 283
    invoke-virtual { v7, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 284
    invoke-virtual { v9 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v0
    or-int/2addr v0, v5
    goto :L1
  :L9
  .line 286
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
    invoke-virtual { v1 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L10
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 287
    invoke-virtual { v8, v0 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L10
  .line 288
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
    invoke-virtual { v1, v0 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    invoke-virtual { v6, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeView(Landroid/view/View;)V
  .line 289
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stamps:Ljava/util/HashMap;
    invoke-virtual { v1, v0 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    goto :L10
  :L11
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->byKey:Ljava/util/HashMap;
    invoke-virtual { v0, v8 }, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    move v1, v4
  :L12
  .line 294
    invoke-virtual { v7 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L17
  .line 295
    invoke-virtual { v7, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 296
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    if-nez v2, :L13
  .line 297
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->addView(Landroid/view/View;)V
  :L13
  .line 299
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->changeViewPosition(Landroid/view/View;I)V
  .line 300
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isUserLocked()Z
    move-result v2
    if-nez v2, :L15
  .line 301
    if-nez v1, :L16
    move v2, v3
  :L14
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setSystemExpanded(Z)V
  :L15
  .line 294
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L12
  :L16
    move v2, v4
  .line 301
    goto :L14
  :L17
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->emptyShade:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -2
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->changeViewPosition(Landroid/view/View;I)V
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->dismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->changeViewPosition(Landroid/view/View;I)V
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->bar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v7 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-nez v1, :L19
  :L18
    iput-boolean v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->activeNotifications:Z
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->stack:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateDismissView(Z)V
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v7 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setShadeEmpty(Z)V
  .line 310
    return-void
  :L19
    move v3, v4
  .line 307
    goto :L18
.end method

.method public collapse()V
  .registers 3
  .prologue
  .line 492
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-eqz v0, :L0
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->collapse(Z)V
  :L0
  .line 495
    return-void
.end method

.method public destroy()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 499
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->detach()V
  :L0
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->battery:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  .line 502
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->themed:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->alarms:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 506
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
  .line 507
    return-void
  :L2
  .line 503
    move-exception v0
    goto :L1
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 4
  .prologue
    const/4 v2, 0
  .line 510
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-nez v0, :L1
  :L0
  .line 523
    return-void
  :L1
  .line 514
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->resetViews()V
  .line 515
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->instantCollapse()V
  .line 516
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L2
  .line 520
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
  .line 521
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->open:Z
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->scrim:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
  :L3
  .line 517
    move-exception v0
    goto :L2
.end method

.method public expand()V
  .registers 3
  .prologue
  .line 473
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->attach()V
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$10;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->post(Ljava/lang/Runnable;)Z
  .line 489
    return-void
.end method

.method public isOpen()Z
  .registers 2
  .prologue
  .line 469
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->open:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onStatusBarTouch(Landroid/view/MotionEvent;)V
  .registers 6
  .prologue
    const/4 v0, 1
  .line 437
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-nez v1, :L0
  .line 438
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->attach()V
  :L0
  .line 440
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-nez v1, :L2
  :L1
  .line 466
    return-void
  :L2
  .line 443
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
  .line 444
    if-eq v1, v0, :L5
    const/4 v2, 3
    if-eq v1, v2, :L5
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->touching:Z
  .line 445
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->touching:Z
    if-nez v0, :L4
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->sweep:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->sweep:Ljava/lang/Runnable;
    const-wide/16 v2, 700
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->postDelayed(Ljava/lang/Runnable;J)Z
  :L4
  .line 449
    invoke-static { p1 }, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    move-result-object v0
  .line 450
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/view/MotionEvent;->setLocation(FF)V
  .line 451
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getHeight()I
    move-result v1
    if-lez v1, :L6
  .line 452
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->panel:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 453
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->recycle()V
    goto :L1
  :L5
  .line 444
    const/4 v0, 0
    goto :L3
  :L6
  .line 456
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->window:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$9;-><init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;Landroid/view/MotionEvent;)V
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->post(Ljava/lang/Runnable;)Z
    goto :L1
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 249
    if-nez p1, :L0
    const/4 v0, 0
    new-array p1, v0, [Landroid/service/notification/StatusBarNotification;
  :L0
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->list:[Landroid/service/notification/StatusBarNotification;
  .line 250
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->clearing:Z
    if-nez v0, :L1
  .line 251
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->update()V
  :L1
  .line 253
    return-void
.end method

.method public startActivity(Landroid/content/Intent;Z)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  :L0
  .prologue
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v1, 0x10000000
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 241
    if-eqz p2, :L2
  .line 242
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
  :L2
  .line 244
    return-void
  :L3
  .line 238
    move-exception v0
    goto :L1
.end method
