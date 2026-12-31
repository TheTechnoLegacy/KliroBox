.class public Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;
.super Landroid/widget/LinearLayout;
.source "JbSystemIcons.java"


# instance fields
.field private final alarm:Landroid/widget/ImageView;

.field private final bluetooth:Landroid/widget/ImageView;

.field private bluetoothConnected:Z

.field private bluetoothEnabled:Z

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final volume:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    .prologue
    .line 36
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    new-instance v0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons$1;-><init>(Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->receiver:Landroid/content/BroadcastReceiver;

    .line 37
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 38
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->setOrientation(I)V

    .line 39
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->setGravity(I)V

    .line 41
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->slot(Landroid/content/Context;I)Landroid/widget/ImageView;

    move-result-object v1

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetooth:Landroid/widget/ImageView;

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->slot(Landroid/content/Context;I)Landroid/widget/ImageView;

    move-result-object v1

    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->volume:Landroid/widget/ImageView;

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->slot(Landroid/content/Context;I)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->alarm:Landroid/widget/ImageView;

    .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->alarm:Landroid/widget/ImageView;

    const v1, 0x7f020095
    invoke-static {v1}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->m(I)I
    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 47
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->refreshAll()V

    .line 48
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;Z)Z
    .locals 0

    .prologue
    .line 28
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetoothEnabled:Z

    return p1
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;Z)Z
    .locals 0

    .prologue
    .line 28
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetoothConnected:Z

    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->updateBluetooth()V

    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->updateVolume()V

    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->updateAlarm()V

    return-void
.end method

.method private refreshAll()V
    .locals 6

    .prologue
    const/4 v0, 0x0

    const/4 v5, 0x2

    const/4 v1, 0x1

    .line 60
    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    .line 61
    if-eqz v3, :cond_2

    .line 62
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v2

    const/16 v4, 0xc

    if-ne v2, v4, :cond_3

    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetoothEnabled:Z

    .line 64
    const/4 v2, 0x1

    .line 65
    invoke-virtual {v3, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v2

    if-eq v2, v5, :cond_0

    const/4 v2, 0x2

    .line 67
    invoke-virtual {v3, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v2

    if-ne v2, v5, :cond_1

    :cond_0
    move v0, v1

    :cond_1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetoothConnected:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->updateBluetooth()V

    .line 74
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->updateVolume()V

    .line 75
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->updateAlarm()V

    .line 76
    return-void

    :cond_3
    move v2, v0

    .line 62
    goto :goto_0

    .line 70
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private slot(Landroid/content/Context;I)Landroid/widget/ImageView;
    .locals 2

    .prologue
    .line 51
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 52
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 53
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 54
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    return-object v0
.end method

.method private updateAlarm()V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 100
    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 103
    invoke-virtual {v0}, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 105
    :goto_0
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->alarm:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 106
    return-void

    :cond_0
    move v0, v1

    .line 103
    goto :goto_0

    .line 104
    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0

    .line 105
    :cond_1
    const/16 v1, 0x8

    goto :goto_1
.end method

.method private updateBluetooth()V
    .locals 2

    .prologue
    .line 79
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetooth:Landroid/widget/ImageView;

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetoothConnected:Z

    if-eqz v0, :cond_0

    .line 80
    const v0, 0x7f0200a9
    invoke-static {v0}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->m(I)I
    move-result v0

    .line 79
    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 81
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetooth:Landroid/widget/ImageView;

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->bluetoothEnabled:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    return-void

    .line 80
    :cond_0
    const v0, 0x7f0200a8
    invoke-static {v0}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->m(I)I
    move-result v0

    goto :goto_0

    .line 81
    :cond_1
    const/16 v0, 0x8

    goto :goto_1
.end method

.method private updateVolume()V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 86
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v3

    .line 87
    if-eqz v3, :cond_0

    if-ne v3, v1, :cond_2

    .line 89
    :cond_0
    :goto_0
    const v3, 0x7f0200c5
    invoke-static {v3}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->m(I)I
    move-result v3

    .line 91
    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->shouldVibrate(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-eqz v0, :cond_4

    .line 92
    const v0, 0x7f0200c6
    invoke-static {v0}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->m(I)I
    move-result v0

    .line 95
    :goto_1
    if-eqz v1, :cond_1

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->volume:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->volume:Landroid/widget/ImageView;

    if-eqz v1, :cond_3

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 97
    return-void

    :cond_2
    move v1, v2

    .line 87
    goto :goto_0

    .line 94
    :catch_0
    move-exception v0

    move v0, v3

    goto :goto_1

    .line 96
    :cond_3
    const/16 v2, 0x8

    goto :goto_2

    :cond_4
    move v0, v3

    goto :goto_1
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .prologue
    .line 133
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 134
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 135
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 136
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 137
    const-string v1, "android.media.RINGER_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 138
    const-string v1, "android.media.VIBRATE_SETTING_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 139
    const-string v1, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 140
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 141
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->refreshAll()V

    .line 142
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 146
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbSystemIcons;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    :goto_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 148
    return-void

    .line 146
    :catch_0
    move-exception v0

    goto :goto_0
.end method
