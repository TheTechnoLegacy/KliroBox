.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.super Landroid/widget/FrameLayout;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;,
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;,
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;,
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;,
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;,
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;,
    Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
  }
.end annotation

.field final static LONG_ANIM:I = 500

.field final static MEDIUM_ANIM:I = 400

.field static instance:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.field final advanceTicker:Ljava/lang/Runnable;

.field final alarmClock:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field final battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field final bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field btAdapter:Landroid/bluetooth/BluetoothAdapter;

.field cal:Ljava/util/Calendar;

.field final clock:Landroid/widget/TextView;

.field dataActivity:I

.field final dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field dataState:I

.field final date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;

.field final dateBg:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;

.field final density:F

.field expandedVisible:Z

.field gnss:Landroid/location/GnssStatus$Callback;

.field final gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field final handler:Landroid/os/Handler;

.field final iconNotifs:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/service/notification/StatusBarNotification;",
      ">;"
    }
  .end annotation
.end field

.field final iconSize:I

.field final icons:Landroid/widget/LinearLayout;

.field inet:I

.field lastWifiLevel:I

.field lm:Landroid/location/LocationManager;

.field netType:I

.field final notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;

.field phone:Landroid/telephony/TelephonyManager;

.field final phoneListener:Landroid/telephony/PhoneStateListener;

.field final phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field final policyReceiver:Landroid/content/BroadcastReceiver;

.field registered:Z

.field final segments:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;",
      ">;"
    }
  .end annotation
.end field

.field serviceState:Landroid/telephony/ServiceState;

.field signalStrength:Landroid/telephony/SignalStrength;

.field final statusIcons:Landroid/widget/LinearLayout;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field final ticker:Landroid/widget/LinearLayout;

.field final tickerIcon:Landroid/widget/ImageSwitcher;

.field final tickerText:Landroid/widget/TextSwitcher;

.field ticking:Z

.field touch:Landroid/view/View$OnTouchListener;

.field final volume:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field final wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;

.field wifiConnected:Z

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 13
  .prologue
    const/4 v10, 2
    const/4 v9, -2
    const/4 v8, 1
    const/4 v7, -1
    const/4 v0, 0
  .line 117
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 74
    new-instance v1, Landroid/os/Handler;
    invoke-direct { v1 }, Landroid/os/Handler;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->handler:Landroid/os/Handler;
  .line 691
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconNotifs:Ljava/util/ArrayList;
  .line 816
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
  .line 817
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->advanceTicker:Ljava/lang/Runnable;
  .line 932
    invoke-static { }, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;
    move-result-object v1
    invoke-static { v1 }, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->cal:Ljava/util/Calendar;
  .line 947
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataState:I
  .line 948
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataActivity:I
  .line 949
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->netType:I
  .line 952
    iput v7, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lastWifiLevel:I
  .line 956
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->policyReceiver:Landroid/content/BroadcastReceiver;
  .line 996
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$5;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneListener:Landroid/telephony/PhoneStateListener;
  .line 118
    sput-object p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->instance:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
  .line 119
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 120
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->density:F
  .line 121
    const/high16 v1, 0x41c80000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
  .line 122
    const-string v1, "statusbar_background"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 123
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setFocusable(Z)V
  .line 125
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
  .line 126
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 127
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 129
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
  .line 130
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    const/high16 v2, 0x40c00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2, v0, v0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->setPaddingRelative(IIII)V
  .line 131
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    const/high16 v2, 0x40c00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2, v0, v0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->setPadding(IIII)V
  .line 132
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    const/16 v2, 16
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->setGravity(I)V
  .line 133
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f800000
    invoke-direct { v3, v0, v7, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 135
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
  .line 136
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 137
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    const/high16 v2, 0x40c00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    invoke-virtual { v1, v0, v0, v2, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 138
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    const/16 v2, 16
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 139
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 141
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
  .line 142
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    const/high16 v2, 0x41600000
    invoke-virtual { v1, v10, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 143
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    invoke-virtual { v1, v2, v8 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 144
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    invoke-virtual { v1, v7 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 145
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    invoke-virtual { v1, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    const/high16 v2, 0x40c00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    invoke-virtual { v1, v0, v0, v2, v0 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 147
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    const/16 v2, 19
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 148
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 151
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
  .line 152
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 153
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const/high16 v2, 0x40c00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2, v0, v0, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 154
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 155
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 156
    new-instance v1, Landroid/widget/ImageSwitcher;
    invoke-direct { v1, p1 }, Landroid/widget/ImageSwitcher;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    move v1, v0
  :L0
  .line 157
    if-ge v1, v10, :L1
  .line 158
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    new-instance v3, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;
    invoke-direct { v3, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$AnimatedImageView;-><init>(Landroid/content/Context;)V
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    iget v6, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    invoke-direct { v4, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/ImageSwitcher;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 157
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 160
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 161
    const/high16 v2, 0x41000000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 162
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 163
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$1;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$1;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    move v1, v0
  :L2
  .line 170
    if-ge v1, v10, :L3
  .line 171
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 172
    const/high16 v3, 0x41600000
    invoke-virtual { v2, v10, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 173
    invoke-virtual { v2, v7 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 174
    invoke-virtual { v2, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 175
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v7, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v2, v4 }, Landroid/widget/TextSwitcher;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 170
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 177
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    const/high16 v2, 0x40000000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    const/high16 v3, 0x41200000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v3
    invoke-virtual { v1, v0, v2, v3, v0 }, Landroid/widget/TextSwitcher;->setPadding(IIII)V
  .line 178
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f800000
    invoke-direct { v3, v0, v9, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 179
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    const-string v2, "push_up_in"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V
  .line 180
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    const-string v2, "push_up_out"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V
  .line 181
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    const-string v2, "push_up_in"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V
  .line 182
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    const-string v2, "push_up_out"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V
  .line 185
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
  .line 186
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    const/high16 v2, 0x41600000
    invoke-virtual { v1, v10, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setTextSize(IF)V
  .line 187
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    invoke-virtual { v1, v2, v8 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 188
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v1, v7 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setTextColor(I)V
  .line 189
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v1, v8 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setSingleLine(Z)V
  .line 190
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    const/16 v2, 19
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setGravity(I)V
  .line 191
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    const/4 v2, 6
    const/4 v3, 6
    invoke-virtual { v1, v2, v0, v3, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setPadding(IIII)V
  .line 192
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;
    const-string v2, "statusbar_background"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;-><init>(Landroid/graphics/drawable/Drawable;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dateBg:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;
  .line 193
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dateBg:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;
    invoke-virtual { v1, v0, v0, v0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->setFixedBounds(IIII)V
  .line 194
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dateBg:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 195
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setVisibility(I)V
  .line 196
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 199
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "gps"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 200
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "bluetooth"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 201
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "volume"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->volume:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 202
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "wifi"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 203
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "data_connection"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 204
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "phone_signal"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 205
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "battery"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 206
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v2, "alarm_clock"
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->alarmClock:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
  .line 207
    const/16 v1, 8
    new-array v1, v1, [Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v2, v1, v0
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v2, v1, v8
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->volume:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v2, v1, v10
    const/4 v2, 3
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v3, v1, v2
    const/4 v2, 4
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v3, v1, v2
    const/4 v2, 5
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v3, v1, v2
    const/4 v2, 6
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v3, v1, v2
    const/4 v2, 7
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->alarmClock:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    aput-object v3, v1, v2
  .line 208
    array-length v2, v1
  :L4
    if-ge v0, v2, :L5
    aget-object v3, v1, v0
  .line 209
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    iget-object v3, v3, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->view:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    iget v6, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    iget v7, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    invoke-direct { v5, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v3, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 208
    add-int/lit8 v0, v0, 1
    goto :L4
  :L5
  .line 211
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->initPolicy()V
  .line 212
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 213
    return-void
.end method

.method public static heightPx(Landroid/content/Context;)I
  .registers 2
  .prologue
  .line 92
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->statusBarThicknessPx(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

.method public static panelVisible(Z)V
  .registers 4
  .prologue
    const/4 v2, 1
  .line 675
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->instance:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
  .line 676
    if-nez v0, :L1
  :L0
  .line 688
    return-void
  :L1
  .line 679
    iput-boolean p0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->expandedVisible:Z
  .line 680
    if-eqz p0, :L2
  .line 681
    iget-boolean v1, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticking:Z
    if-nez v1, :L0
  .line 682
    const-string v1, "fade_in"
    invoke-virtual { v0, v2, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setDateViewVisibility(ZLjava/lang/String;)V
    goto :L0
  :L2
  .line 685
    const-string v1, "fade_in"
    invoke-virtual { v0, v2, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setNotificationIconVisibility(ZLjava/lang/String;)V
  .line 686
    const/4 v1, 0
    const-string v2, "fade_out"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setDateViewVisibility(ZLjava/lang/String;)V
    goto :L0
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
    const/4 v1, -1
  .line 96
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    invoke-static { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->heightPx(Landroid/content/Context;)I
    move-result v2
    const/16 v3, 2032
    const/16 v4, 808
    move v5, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 97
    const/16 v1, 48
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 98
    const-string v1, "G23StatusBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 99
    return-object v0
.end method

.method anim(Ljava/lang/String;)Landroid/view/animation/Animation;
  .registers 12
  .prologue
  .line 629
    new-instance v9, Landroid/view/animation/AnimationSet;
    const/4 v0, 1
    invoke-direct { v9, v0 }, Landroid/view/animation/AnimationSet;-><init>(Z)V
  .line 631
    const-string v0, "push_up_in"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 632
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 2
    const/high16 v6, 0x3f800000
    const/4 v7, 2
    const/4 v8, 0
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 633
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  :L0
  .line 654
    const-wide/16 v0, 500
    invoke-virtual { v9, v0, v1 }, Landroid/view/animation/AnimationSet;->setDuration(J)V
    move-object v0, v9
  :L1
  .line 655
    return-object v0
  :L2
  .line 634
    const-string v0, "push_up_out"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 635
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 2
    const/4 v6, 0
    const/4 v7, 2
    const/high16 v8, 0xbf800000
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 636
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
    goto :L0
  :L3
  .line 637
    const-string v0, "push_down_in"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 638
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 2
    const/high16 v6, 0xbf800000
    const/4 v7, 2
    const/4 v8, 0
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 639
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
    goto :L0
  :L4
  .line 640
    const-string v0, "push_down_out"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 641
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 2
    const/4 v6, 0
    const/4 v7, 2
    const/high16 v8, 0x3f800000
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 642
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
    goto :L0
  :L5
  .line 643
    const-string v0, "fade_in"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 644
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 645
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 646
    const-wide/16 v2, 500
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/Animation;->setDuration(J)V
    goto/16 :L1
  :L6
  .line 649
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 650
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 651
    const-wide/16 v2, 400
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/Animation;->setDuration(J)V
    goto/16 :L1
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 103
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method emergencyOnly()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
    const/4 v1, 0
  :L0
  .line 1234
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->serviceState:Landroid/telephony/ServiceState;
    if-eqz v0, :L3
    const-class v0, Landroid/telephony/ServiceState;
    const-string v2, "isEmergencyOnly"
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->serviceState:Landroid/telephony/ServiceState;
    const/4 v3, 0
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
  :L1
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 1
  :L2
  .line 1236
    return v0
  :L3
    move v0, v1
  .line 1234
    goto :L2
  :L4
  .line 1235
    move-exception v0
    move v0, v1
  .line 1236
    goto :L2
.end method

.method getDateSize(Landroid/view/ViewGroup;II)I
  .registers 8
  .prologue
  .line 596
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
  .line 597
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 598
    invoke-virtual { p1, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 599
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v3
    add-int/2addr v3, p3
  .line 600
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v0
    add-int/2addr v0, p3
  .line 601
    if-lt p2, v3, :L2
    if-gt p2, v0, :L2
  :L1
  .line 605
    return v0
  :L2
  .line 597
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 605
    const/4 v0, -1
    goto :L1
.end method

.method public haltTicker()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 895
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->advanceTicker:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 896
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 897
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticking:Z
    if-eqz v0, :L0
  .line 898
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticking:Z
  .line 899
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 900
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 901
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    const-string v1, "fade_in"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 902
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const-string v1, "fade_out"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 903
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->expandedVisible:Z
    if-eqz v0, :L0
  .line 904
    const/4 v0, 1
    const-string v1, "fade_in"
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setDateViewVisibility(ZLjava/lang/String;)V
  :L0
  .line 907
    return-void
.end method

.method hasService()Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 1199
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->serviceState:Landroid/telephony/ServiceState;
    if-nez v2, :L1
  :L0
  .line 1203
    return v1
  :L1
  .line 1202
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->serviceState:Landroid/telephony/ServiceState;
    invoke-virtual { v2 }, Landroid/telephony/ServiceState;->getState()I
    move-result v2
  .line 1203
    if-eq v2, v0, :L3
    const/4 v3, 3
    if-eq v2, v3, :L3
  :L2
    move v1, v0
    goto :L0
  :L3
    move v0, v1
    goto :L2
.end method

.method initPolicy()V
  .registers 5
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 1025
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_battery_unknown"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1026
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1027
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_signal_null"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1028
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1029
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_data_connected_g"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1030
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_wifi_signal_1"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1031
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_data_bluetooth"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1032
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gps:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_gps_acquiring_anim"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1033
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->alarmClock:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_notify_alarm"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1034
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->volume:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_ringer_silent"
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1035
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateClock()V
  .line 1036
    return-void
.end method

.method offset(Landroid/view/View;)I
  .registers 4
  .prologue
  .line 587
    const/4 v0, 0
    move v1, v0
  :L0
  .line 588
    if-eq p1, p0, :L1
    if-eqz p1, :L1
  .line 589
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    add-int/2addr v1, v0
  .line 590
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    move-object p1, v0
    goto :L0
  :L1
  .line 592
    return v1
.end method

.method protected onAttachedToWindow()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L5
  .registers 4
  .prologue
  .line 1040
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 1041
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->registered:Z
    if-eqz v0, :L1
  :L0
  .line 1084
    return-void
  :L1
  .line 1044
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->registered:Z
  .line 1045
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 1046
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1047
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1048
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1049
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1050
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1051
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1052
    const-string v1, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1053
    const-string v1, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1054
    const-string v1, "android.intent.action.ALARM_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1055
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1056
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1057
    const-string v1, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1058
    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1059
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1060
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1061
    const-string v1, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1062
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 1063
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  :L2
  .line 1065
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->policyReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  :L3
  .line 1070
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
  .line 1071
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneListener:Landroid/telephony/PhoneStateListener;
    const/16 v2, 449
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L4
  .line 1076
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateClock()V
  .line 1077
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateVolume()V
  .line 1078
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateAlarm()V
  .line 1079
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateBluetooth()V
  .line 1080
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateConnectivity()V
  .line 1081
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateSignalStrength()V
  .line 1082
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateDataIcon()V
  .line 1083
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->startGps()V
    goto/16 :L0
  :L5
  .line 1073
    move-exception v0
    goto :L4
  :L6
  .line 1066
    move-exception v0
    goto :L3
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 4
  .prologue
    const/4 v2, 0
  .line 1088
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 1089
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->advanceTicker:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 1090
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->registered:Z
    if-eqz v0, :L3
  .line 1091
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->registered:Z
  :L0
  .line 1093
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->policyReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 1098
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneListener:Landroid/telephony/PhoneStateListener;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L2
  .line 1102
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->stopGps()V
  :L3
  .line 1104
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->instance:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    if-ne v0, p0, :L4
  .line 1105
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->instance:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
  :L4
  .line 1107
    return-void
  :L5
  .line 1099
    move-exception v0
    goto :L2
  :L6
  .line 1094
    move-exception v0
    goto :L1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
    const/4 v0, 1
  .line 623
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->touch:Landroid/view/View$OnTouchListener;
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->touch:Landroid/view/View$OnTouchListener;
    invoke-interface { v1, p0, p1 }, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v1
    if-eqz v1, :L2
    move v1, v0
  :L0
  .line 624
    if-eqz v1, :L3
  :L1
    return v0
  :L2
  .line 623
    const/4 v1, 0
    goto :L0
  :L3
  .line 624
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L1
.end method

.method protected onLayout(ZIIII)V
  .registers 11
  .prologue
  .line 563
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->getRight()I
    move-result v0
  .line 566
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->offset(Landroid/view/View;)I
    move-result v2
    invoke-virtual { p0, v1, v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->getDateSize(Landroid/view/ViewGroup;II)I
    move-result v1
  .line 567
    if-gez v1, :L3
  .line 568
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->offset(Landroid/view/View;)I
    move-result v1
  .line 569
    if-ge v0, v1, :L2
  :L0
  .line 578
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->getPaddingRight()I
    move-result v1
    sub-int v1, p4, v1
  .line 579
    if-le v0, v1, :L1
    move v0, v1
  :L1
  .line 582
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->getLeft()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->getTop()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->getBottom()I
    move-result v4
    invoke-virtual { v1, v2, v3, v0, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->layout(IIII)V
  .line 583
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dateBg:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->getLeft()I
    move-result v1
    neg-int v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->getTop()I
    move-result v2
    neg-int v2, v2
    sub-int v3, p4, p2
    sub-int v4, p5, p3
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$FixedSizeDrawable;->setFixedBounds(IIII)V
  .line 584
    return-void
  :L2
  .line 572
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->statusIcons:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->getDateSize(Landroid/view/ViewGroup;II)I
    move-result v0
  .line 573
    if-gez v0, :L0
    move v0, p4
  .line 574
    goto :L0
  :L3
    move v0, v1
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 615
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->touch:Landroid/view/View$OnTouchListener;
    if-eqz v0, :L0
  .line 616
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->touch:Landroid/view/View$OnTouchListener;
    invoke-interface { v0, p0, p1 }, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  :L0
  .line 618
    const/4 v0, 1
    return v0
.end method

.method public removeTickerEntry(Landroid/service/notification/StatusBarNotification;)V
  .registers 6
  .prologue
  .line 886
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L2
  .line 887
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
  .line 888
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getId()I
    move-result v2
    iget-object v3, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v3 }, Landroid/service/notification/StatusBarNotification;->getId()I
    move-result v3
    if-ne v2, v3, :L1
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 889
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L1
  .line 886
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 892
    return-void
.end method

.method res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 7
  .prologue
    const/4 v0, 0
  :L0
  .line 108
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "g23_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "drawable"
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v4 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 109
    if-nez v1, :L2
  :L1
  .line 111
    return-object v0
  :L2
  .line 109
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L3
    move-result-object v0
    goto :L1
  :L4
  .line 110
    move-exception v1
    goto :L1
.end method

.method setDateViewVisibility(ZLjava/lang/String;)V
  .registers 5
  .prologue
  .line 659
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setUpdates(Z)V
  .line 660
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    if-eqz p1, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->setVisibility(I)V
  .line 661
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->date:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$DateView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 662
    return-void
  :L1
  .line 660
    const/4 v0, 4
    goto :L0
.end method

.method setNotificationIconVisibility(ZLjava/lang/String;)V
  .registers 5
  .prologue
  .line 665
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getVisibility()I
    move-result v1
  .line 666
    if-eqz p1, :L2
    const/4 v0, 0
  :L0
  .line 667
    if-eq v1, v0, :L1
  .line 668
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->setVisibility(I)V
  .line 669
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->startAnimation(Landroid/view/animation/Animation;)V
  :L1
  .line 671
    return-void
  :L2
  .line 666
    const/4 v0, 4
    goto :L0
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 9
  .prologue
    const/4 v1, 1
    const/high16 v6, 0x40400000
  :L0
  .line 694
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getChildCount()I
    move-result v0
    if-le v0, v1, :L1
  .line 695
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->removeViewAt(I)V
    goto :L0
  :L1
  .line 697
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconNotifs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 698
    if-eqz p1, :L4
  .line 699
    array-length v1, p1
    const/4 v0, 0
  :L2
    if-ge v0, v1, :L4
    aget-object v2, p1, v0
  .line 700
    if-eqz v2, :L3
  .line 701
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconNotifs:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L3
  .line 699
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 706
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconNotifs:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$2;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
    invoke-static { v0, v1 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 713
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconNotifs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/service/notification/StatusBarNotification;
  .line 714
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 715
    if-eqz v2, :L5
  .line 718
    new-instance v3, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v3, p0, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
  .line 719
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 720
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->number:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->setTag(Ljava/lang/Object;)V
  .line 722
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v0
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v2
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v4
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dp(F)I
    move-result v5
    invoke-virtual { v3, v0, v2, v4, v5 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->setPadding(IIII)V
  .line 723
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->notificationIcons:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getChildCount()I
    move-result v2
    invoke-virtual { v0, v3, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->addIcon(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;I)V
    goto :L5
  :L6
  .line 725
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 726
    return-void
.end method

.method public setTouchListener(Landroid/view/View$OnTouchListener;)V
  .registers 2
  .prologue
  .line 609
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->touch:Landroid/view/View$OnTouchListener;
  .line 610
    return-void
.end method

.method smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 7
  .prologue
    const/4 v0, 0
  :L0
  .line 730
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v1
  .line 731
    if-nez v1, :L2
  :L1
  .line 737
    return-object v0
  :L2
  .line 734
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 2
    invoke-virtual { v2, v3, v4 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 735
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L3
    move-result-object v0
    goto :L1
  :L4
  .line 736
    move-exception v1
    goto :L1
.end method

.method startGps()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 1303
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v1, "location"
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/location/LocationManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lm:Landroid/location/LocationManager;
  .line 1304
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$6;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gnss:Landroid/location/GnssStatus$Callback;
  .line 1322
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lm:Landroid/location/LocationManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gnss:Landroid/location/GnssStatus$Callback;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->handler:Landroid/os/Handler;
    invoke-virtual { v0, v1, v2 }, Landroid/location/LocationManager;->registerGnssStatusCallback(Landroid/location/GnssStatus$Callback;Landroid/os/Handler;)Z
  :L1
  .line 1326
    return-void
  :L2
  .line 1323
    move-exception v0
  .line 1324
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gnss:Landroid/location/GnssStatus$Callback;
    goto :L1
.end method

.method stopGps()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 1330
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lm:Landroid/location/LocationManager;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gnss:Landroid/location/GnssStatus$Callback;
    if-eqz v0, :L1
  .line 1331
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lm:Landroid/location/LocationManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->gnss:Landroid/location/GnssStatus$Callback;
    invoke-virtual { v0, v1 }, Landroid/location/LocationManager;->unregisterGnssStatusCallback(Landroid/location/GnssStatus$Callback;)V
  :L1
  .line 1336
    return-void
  :L2
  .line 1333
    move-exception v0
    goto :L1
.end method

.method public tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
  .registers 10
  .prologue
    const/4 v2, 0
  .line 850
    if-eqz p1, :L0
    if-eqz p2, :L0
    invoke-interface { p2 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 883
    return-void
  :L1
  .line 853
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
  .line 854
    if-lez v3, :L2
  .line 855
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
  .line 856
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v1
    iget-object v4, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->text:Ljava/lang/CharSequence;
  .line 857
    invoke-static { v0, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  :L2
  .line 861
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 862
    new-instance v4, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
    invoke-direct { v4, p0, p1, v0, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/service/notification/StatusBarNotification;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
    move v1, v2
  :L3
  .line 863
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L5
  .line 864
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
  .line 865
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getId()I
    move-result v5
    iget-object v6, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v6 }, Landroid/service/notification/StatusBarNotification;->getId()I
    move-result v6
    if-ne v5, v6, :L4
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v5
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 866
    iget-object v5, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    add-int/lit8 v0, v1, -1
    invoke-virtual { v5, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move v1, v0
  :L4
  .line 863
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L3
  :L5
  .line 869
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 870
    if-nez v3, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 871
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
  .line 872
    iput-boolean v2, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->first:Z
  .line 873
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageSwitcher;->setAnimateFirstView(Z)V
  .line 874
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    invoke-virtual { v1 }, Landroid/widget/ImageSwitcher;->reset()V
  .line 875
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    iget-object v3, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v3 }, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 876
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v1, v2 }, Landroid/widget/TextSwitcher;->setAnimateFirstView(Z)V
  .line 877
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v1 }, Landroid/widget/TextSwitcher;->reset()V
  .line 878
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->getText()Ljava/lang/CharSequence;
    move-result-object v0
  .line 879
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    if-eqz v0, :L6
    move-object p2, v0
  :L6
    invoke-virtual { v1, p2 }, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V
  .line 880
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerStarting()V
  .line 881
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->advanceTicker:Ljava/lang/Runnable;
    const-wide/16 v2, 3000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto/16 :L0
.end method

.method tickerDone()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 921
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticking:Z
  .line 922
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 923
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 924
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    const-string v1, "push_down_in"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 925
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const-string v1, "push_down_out"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 926
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->expandedVisible:Z
    if-eqz v0, :L0
  .line 927
    const/4 v0, 1
    const-string v1, "push_down_in"
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setDateViewVisibility(ZLjava/lang/String;)V
  :L0
  .line 929
    return-void
.end method

.method tickerReflow()V
  .registers 3
  .prologue
  .line 841
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 842
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->getText()Ljava/lang/CharSequence;
    move-result-object v0
  .line 843
    if-eqz v0, :L0
  .line 844
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v1, v0 }, Landroid/widget/TextSwitcher;->setCurrentText(Ljava/lang/CharSequence;)V
  :L0
  .line 847
    return-void
.end method

.method tickerStarting()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 910
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticking:Z
  .line 911
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 912
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 913
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->ticker:Landroid/widget/LinearLayout;
    const-string v1, "push_up_in"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 914
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->icons:Landroid/widget/LinearLayout;
    const-string v1, "push_up_out"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->anim(Ljava/lang/String;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 915
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->expandedVisible:Z
    if-eqz v0, :L0
  .line 916
    const-string v0, "push_up_out"
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->setDateViewVisibility(ZLjava/lang/String;)V
  :L0
  .line 918
    return-void
.end method

.method updateAlarm()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 4
  .prologue
    const/4 v1, 0
  :L0
  .line 1117
  .line 1119
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "alarm"
    invoke-virtual { v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
  :L1
    move-result-object v0
    if-eqz v0, :L3
    const/4 v0, 1
  :L2
  .line 1123
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->alarmClock:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1124
    return-void
  :L3
    move v0, v1
  .line 1119
    goto :L2
  :L4
  .line 1120
    move-exception v0
    move v0, v1
    goto :L2
.end method

.method updateBattery(Landroid/content/Intent;)V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 1110
    const-string v2, "level"
    invoke-virtual { p1, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
  .line 1111
    const-string v3, "plugged"
    invoke-virtual { p1, v3, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    if-eqz v3, :L0
    move v0, v1
  :L0
  .line 1112
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    if-eqz v0, :L2
    const-string v0, "stat_sys_battery_charge"
  :L1
    invoke-virtual { v3, v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1113
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->battery:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1114
    return-void
  :L2
  .line 1112
    const-string v0, "stat_sys_battery"
    goto :L1
.end method

.method updateBluetooth()V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L14
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L11
  .catch Ljava/lang/Throwable; { :L6 .. :L13 } :L14
  .registers 7
  .prologue
    const/4 v5, 2
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 1142
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->btAdapter:Landroid/bluetooth/BluetoothAdapter;
    if-nez v2, :L1
  .line 1143
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->btAdapter:Landroid/bluetooth/BluetoothAdapter;
  :L1
  .line 1145
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->btAdapter:Landroid/bluetooth/BluetoothAdapter;
    if-eqz v2, :L9
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->btAdapter:Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual { v2 }, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
  :L2
    move-result v2
    if-eqz v2, :L9
    move v2, v0
  :L3
  .line 1147
    if-eqz v2, :L15
  :L4
  .line 1149
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->btAdapter:Landroid/bluetooth/BluetoothAdapter;
    const/4 v4, 1
    invoke-virtual { v3, v4 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v3
    if-eq v3, v5, :L6
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->btAdapter:Landroid/bluetooth/BluetoothAdapter;
    const/4 v4, 2
  .line 1150
    invoke-virtual { v3, v4 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
  :L5
    move-result v3
    if-ne v3, v5, :L10
  :L6
  .line 1155
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    if-eqz v0, :L12
    const-string v0, "stat_sys_data_bluetooth_connected"
  :L7
    const/4 v4, 0
    invoke-virtual { v3, v0, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1156
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  :L8
  .line 1160
    return-void
  :L9
    move v2, v1
  .line 1145
    goto :L3
  :L10
    move v0, v1
  .line 1150
    goto :L6
  :L11
  .line 1151
    move-exception v0
    move v0, v1
    goto :L6
  :L12
  .line 1155
    const-string v0, "stat_sys_data_bluetooth"
  :L13
    goto :L7
  :L14
  .line 1157
    move-exception v0
  .line 1158
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->bluetooth:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
    goto :L8
  :L15
    move v0, v1
    goto :L6
.end method

.method updateClock()V
  .registers 5
  .prologue
  .line 935
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->cal:Ljava/util/Calendar;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/util/Calendar;->setTimeInMillis(J)V
  .line 936
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
  .line 938
    new-instance v1, Ljava/text/SimpleDateFormat;
    if-eqz v0, :L1
    const-string v0, "H:mm"
  :L0
    invoke-direct { v1, v0 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
  .line 939
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->cal:Ljava/util/Calendar;
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
  .line 940
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->clock:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->cal:Ljava/util/Calendar;
    invoke-virtual { v2 }, Ljava/util/Calendar;->getTime()Ljava/util/Date;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 941
    return-void
  :L1
  .line 938
    const-string v0, "h:mm"
    goto :L0
.end method

.method updateConnectivity()V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L17
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L23
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L19
  .catch Ljava/lang/Throwable; { :L13 .. :L14 } :L17
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  :L0
  .line 1164
  .line 1167
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v3, "connectivity"
    invoke-virtual { v0, v3 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/ConnectivityManager;
  .line 1168
    invoke-virtual { v0 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v3
  .line 1169
    if-nez v3, :L13
    const/4 v0, 0
    move-object v4, v0
  :L1
  .line 1170
    if-eqz v4, :L24
  .line 1171
    const/16 v0, 16
    invoke-virtual { v4, v0 }, Landroid/net/NetworkCapabilities;->hasCapability(I)Z
  :L2
    move-result v0
    if-eqz v0, :L15
    move v0, v1
  :L3
    move v3, v0
  :L4
  .line 1173
    if-eqz v4, :L16
    const/4 v0, 1
  :L5
    invoke-virtual { v4, v0 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
  :L6
    move-result v0
    if-eqz v0, :L16
    move v0, v1
  :L7
  .line 1177
    iput v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->inet:I
  .line 1178
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifiConnected:Z
  .line 1179
    if-eqz v0, :L22
  :L8
  .line 1182
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "wifi"
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
  .line 1183
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v0
    const/4 v3, 4
    invoke-static { v0, v3 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
  :L9
    move-result v0
  :L10
  .line 1187
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lastWifiLevel:I
  .line 1188
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "stat_sys_wifi_signal_"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    add-int/lit8 v0, v0, 1
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->inet:I
    if-ne v0, v1, :L21
    const-string v0, "_fully"
  :L11
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  .line 1189
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  :L12
  .line 1194
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateSignalStrength()V
  .line 1195
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateDataIcon()V
  .line 1196
    return-void
  :L13
  .line 1169
    invoke-virtual { v0, v3 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
  :L14
    move-result-object v0
    move-object v4, v0
    goto :L1
  :L15
    move v0, v2
  .line 1171
    goto :L3
  :L16
    move v0, v2
  .line 1173
    goto :L7
  :L17
  .line 1174
    move-exception v0
    move v3, v2
  :L18
    move v0, v2
    goto :L7
  :L19
  .line 1184
    move-exception v0
  .line 1185
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lastWifiLevel:I
    if-gez v0, :L20
    move v0, v2
    goto :L10
  :L20
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lastWifiLevel:I
    goto :L10
  :L21
  .line 1188
    const-string v0, ""
    goto :L11
  :L22
  .line 1191
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->lastWifiLevel:I
  .line 1192
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->wifi:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
    goto :L12
  :L23
  .line 1174
    move-exception v0
    goto :L18
  :L24
    move v3, v2
    goto/16 :L4
.end method

.method updateDataIcon()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L19
  .catch Ljava/lang/Throwable; { :L9 .. :L10 } :L19
  .registers 8
  .prologue
    const/4 v3, 1
    const/4 v4, 0
  .line 1241
  .line 1243
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->netType:I
    packed-switch v0, :L20
  :L0
  .line 1263
    const-string v0, "g"
  :L1
  .line 1266
    const/4 v1, 5
  :L2
  .line 1268
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
  :L3
    if-nez v2, :L9
  :L4
  .line 1272
    if-ne v1, v3, :L11
  .line 1273
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    const-string v1, "stat_sys_no_sim"
    invoke-virtual { v0, v1, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
    move v0, v3
  :L5
  .line 1294
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  .line 1295
    return-void
  :L6
  .line 1245
    const-string v0, "e"
    goto :L1
  :L7
  .line 1256
    const-string v0, "3g"
    goto :L1
  :L8
  .line 1260
    const-string v0, "1x"
    goto :L1
  :L9
  .line 1268
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v2 }, Landroid/telephony/TelephonyManager;->getSimState()I
  :L10
    move-result v1
    goto :L4
  :L11
  .line 1274
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->hasService()Z
    move-result v1
    if-eqz v1, :L18
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataState:I
    const/4 v2, 2
    if-ne v1, v2, :L18
  .line 1276
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataActivity:I
    packed-switch v1, :L21
  .line 1287
    const-string v1, "connected"
  :L12
  .line 1290
    iget-object v5, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->dataConnection:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "stat_sys_data_"
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->inet:I
    if-ne v2, v3, :L17
    const-string v2, "fully_"
  :L13
    invoke-virtual { v6, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
    move v0, v3
  .line 1291
    goto :L5
  :L14
  .line 1278
    const-string v1, "in"
    goto :L12
  :L15
  .line 1281
    const-string v1, "out"
    goto :L12
  :L16
  .line 1284
    const-string v1, "inandout"
    goto :L12
  :L17
  .line 1290
    const-string v2, ""
    goto :L13
  :L18
    move v0, v4
  .line 1292
    goto :L5
  :L19
  .line 1269
    move-exception v2
    goto :L4
  .line 1243
  .line 1276
  :L20
  .packed-switch 2
    :L6
    :L7
    :L8
    :L7
    :L7
    :L8
    :L7
    :L7
    :L7
    :L0
    :L7
    :L7
    :L0
    :L7
  .end packed-switch
  :L21
  .packed-switch 1
    :L14
    :L15
    :L16
  .end packed-switch
.end method

.method updateSignalStrength()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L18
  .catch Ljava/lang/Throwable; { :L10 .. :L11 } :L20
  .catch Ljava/lang/Throwable; { :L16 .. :L17 } :L18
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 1207
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->serviceState:Landroid/telephony/ServiceState;
    if-eqz v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->hasService()Z
    move-result v2
    if-nez v2, :L8
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->emergencyOnly()Z
    move-result v2
    if-nez v2, :L8
  :L0
  .line 1210
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    const-string v3, "airplane_mode_on"
    const/4 v4, 0
    invoke-static { v2, v3, v4 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L1
    move-result v2
    if-ne v2, v0, :L5
  :L2
  .line 1214
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    if-eqz v0, :L7
    const-string v0, "stat_sys_signal_flightmode"
  :L3
    invoke-virtual { v2, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  :L4
  .line 1230
    return-void
  :L5
    move v0, v1
  .line 1210
    goto :L2
  :L6
  .line 1211
    move-exception v0
    move v0, v1
    goto :L2
  :L7
  .line 1214
    const-string v0, "stat_sys_signal_null"
    goto :L3
  :L8
  .line 1219
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->signalStrength:Landroid/telephony/SignalStrength;
  :L9
    if-nez v2, :L15
    move v2, v1
  :L10
  .line 1225
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
    if-eqz v3, :L19
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v3 }, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z
  :L11
    move-result v3
    if-eqz v3, :L19
    move v3, v0
  :L12
  .line 1229
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->phoneSignal:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v3, :L21
    const-string v3, "stat_sys_r_signal_"
  :L13
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->inet:I
    if-ne v3, v0, :L22
    const-string v0, "_fully"
  :L14
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
    goto :L4
  :L15
  .line 1219
    const/4 v2, 0
    const/4 v3, 4
  :L16
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->signalStrength:Landroid/telephony/SignalStrength;
    invoke-virtual { v4 }, Landroid/telephony/SignalStrength;->getLevel()I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->min(II)I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
  :L17
    move-result v2
    goto :L10
  :L18
  .line 1220
    move-exception v2
    move v2, v1
    goto :L10
  :L19
    move v3, v1
  .line 1225
    goto :L12
  :L20
  .line 1226
    move-exception v3
    move v3, v1
    goto :L12
  :L21
  .line 1229
    const-string v3, "stat_sys_signal_"
    goto :L13
  :L22
    const-string v0, ""
    goto :L14
.end method

.method updateVolume()V
  .catch Ljava/lang/Throwable; { :L0 .. :L7 } :L8
  .registers 5
  .prologue
    const/4 v1, 0
    const/4 v2, 1
  :L0
  .line 1128
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v3, "audio"
    invoke-virtual { v0, v3 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
  .line 1129
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
  .line 1130
    if-eqz v0, :L1
    if-ne v0, v2, :L2
  :L1
    move v1, v2
  :L2
  .line 1131
    if-eqz v1, :L4
  .line 1132
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->volume:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    if-ne v0, v2, :L6
    const-string v0, "stat_sys_ringer_vibrate"
  :L3
    const/4 v2, 0
    invoke-virtual { v3, v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->set(Ljava/lang/String;I)V
  :L4
  .line 1134
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->volume:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$SlotIcon;->visible(Z)V
  :L5
  .line 1138
    return-void
  :L6
  .line 1132
    const-string v0, "stat_sys_ringer_silent"
  :L7
    goto :L3
  :L8
  .line 1135
    move-exception v0
    goto :L5
.end method
