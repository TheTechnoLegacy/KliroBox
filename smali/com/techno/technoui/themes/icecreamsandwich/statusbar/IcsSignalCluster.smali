.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;
.super Landroid/widget/LinearLayout;
.source "IcsSignalCluster.java"


# static fields
.field private static final MOBILE_ACT:[I

.field private static final POLL_TRAFFIC_STATS_INTERVAL_MSECS:I = 0x3e8

.field private static final SIG:[I

.field private static final SIG_FULL:[I

.field private static final WIFI:[I

.field private static final WIFI_ACT:[I


# instance fields
.field private airplane:Z

.field private final cm:Landroid/net/ConnectivityManager;

.field private dataActivity:I

.field private final dataIv:Landroid/widget/ImageView;

.field private final handler:Landroid/os/Handler;

.field private final hasMobile:Z

.field private final mobAct:Landroid/widget/ImageView;

.field private final mobileFrame:Landroid/widget/FrameLayout;

.field private final pollTraffic:Ljava/lang/Runnable;

.field private final psl:Landroid/telephony/PhoneStateListener;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private rxPrev:J

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final sigIv:Landroid/widget/ImageView;

.field private sigLevel:I

.field private final spacer:Landroid/view/View;

.field private final tm:Landroid/telephony/TelephonyManager;

.field private txPrev:J

.field private final wifiAct:Landroid/widget/ImageView;

.field private final wifiCombo:Landroid/widget/FrameLayout;

.field private wifiDirection:I

.field private final wifiIv:Landroid/widget/ImageView;

.field private wifiPolling:Z

.field private final wm:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x4

    const/4 v1, 0x5

    .line 34
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->WIFI:[I

    .line 41
    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->SIG:[I

    .line 46
    new-array v0, v1, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->SIG_FULL:[I

    .line 53
    new-array v0, v2, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->WIFI_ACT:[I

    .line 57
    new-array v0, v2, [I

    fill-array-data v0, :array_4

    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->MOBILE_ACT:[I

    return-void

    .line 34
    :array_0
    .array-data 4
        0x7f02006a
        0x7f02006c
        0x7f02006e
        0x7f020070
        0x7f020072
    .end array-data

    .line 41
    :array_1
    .array-data 4
        0x7f020055
        0x7f020057
        0x7f020059
        0x7f02005b
        0x7f02005d
    .end array-data

    .line 46
    :array_2
    .array-data 4
        0x7f020056
        0x7f020058
        0x7f02005a
        0x7f02005c
        0x7f02005e
    .end array-data

    .line 53
    :array_3
    .array-data 4
        0x0
        0x7f020067
        0x7f020069
        0x7f020068
    .end array-data

    .line 57
    :array_4
    .array-data 4
        0x0
        0x7f020060
        0x7f020063
        0x7f020061
    .end array-data
.end method

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 10

    .prologue
    const-wide/16 v2, -0x1

    const/16 v9, 0x8

    const/4 v1, 0x0

    const/4 v8, -0x2

    .line 82
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->handler:Landroid/os/Handler;

    .line 73
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigLevel:I

    .line 76
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataActivity:I

    .line 77
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    .line 79
    iput-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->rxPrev:J

    iput-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->txPrev:J

    .line 236
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->pollTraffic:Ljava/lang/Runnable;

    .line 315
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$2;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->psl:Landroid/telephony/PhoneStateListener;

    .line 334
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$3;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->receiver:Landroid/content/BroadcastReceiver;

    .line 83
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 84
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    .line 85
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wm:Landroid/net/wifi/WifiManager;

    .line 86
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->cm:Landroid/net/ConnectivityManager;

    .line 89
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.telephony"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->hasMobile:Z

    .line 92
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->setOrientation(I)V

    .line 93
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->setGravity(I)V

    .line 95
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiIv:Landroid/widget/ImageView;

    .line 96
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    .line 97
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    .line 98
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    .line 99
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    .line 101
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 102
    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 106
    const/high16 v3, 0x419c0000    # 19.5f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 107
    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 108
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiIv:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 109
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 110
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 111
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 112
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 113
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 114
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 117
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiCombo:Landroid/widget/FrameLayout;

    .line 118
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiCombo:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiIv:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x15

    invoke-direct {v6, v3, v0, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiCombo:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x51

    invoke-direct {v6, v3, v0, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 123
    neg-int v5, v2

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 124
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiCombo:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v5, v4}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->spacer:Landroid/view/View;

    .line 128
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->spacer:Landroid/view/View;

    invoke-virtual {v4, v9}, Landroid/view/View;->setVisibility(I)V

    .line 129
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->spacer:Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 133
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x55

    invoke-direct {v6, v3, v0, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobileFrame:Landroid/widget/FrameLayout;

    .line 138
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 139
    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 140
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobileFrame:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobileFrame:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobileFrame:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "airplane_mode_on"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->airplane:Z

    .line 147
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->refresh()V

    .line 148
    return-void

    :cond_0
    move v0, v1

    .line 145
    goto :goto_0
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)J
    .locals 2

    .prologue
    .line 32
    iget-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->rxPrev:J

    return-wide v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;J)J
    .locals 1

    .prologue
    .line 32
    iput-wide p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->rxPrev:J

    return-wide p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)J
    .locals 2

    .prologue
    .line 32
    iget-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->txPrev:J

    return-wide v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;J)J
    .locals 1

    .prologue
    .line 32
    iput-wide p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->txPrev:J

    return-wide p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)I
    .locals 1

    .prologue
    .line 32
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    return v0
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;I)I
    .locals 0

    .prologue
    .line 32
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    return p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->refresh()V

    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)Z
    .locals 1

    .prologue
    .line 32
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiPolling:Z

    return v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;I)I
    .locals 0

    .prologue
    .line 32
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigLevel:I

    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;Landroid/telephony/SignalStrength;)I
    .locals 1

    .prologue
    .line 32
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->levelOf(Landroid/telephony/SignalStrength;)I

    move-result v0

    return v0
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;I)I
    .locals 0

    .prologue
    .line 32
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataActivity:I

    return p1
.end method

.method static synthetic access$902(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;Z)Z
    .locals 0

    .prologue
    .line 32
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->airplane:Z

    return p1
.end method

.method private dataIcon()I
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 274
    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkType()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/techno/technoui/themes/common/statusbar/MockSignal;->type(Landroid/content/Context;I)I

    move-result v1

    .line 275
    packed-switch v1, :pswitch_data_0

    .line 297
    :goto_0
    :pswitch_0
    return v0

    .line 277
    :pswitch_1
    const v0, 0x7f020040

    goto :goto_0

    .line 279
    :pswitch_2
    const v0, 0x7f02003f

    goto :goto_0

    .line 284
    :pswitch_3
    const v0, 0x7f020041

    goto :goto_0

    .line 287
    :pswitch_4
    const v0, 0x7f02003c

    goto :goto_0

    .line 289
    :pswitch_5
    const v0, 0x7f02003e

    goto :goto_0

    .line 295
    :pswitch_6
    const v0, 0x7f02003d

    goto :goto_0

    .line 274
    :catch_0
    move-exception v1

    goto :goto_0

    .line 275
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_6
        :pswitch_4
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_3
    .end packed-switch
.end method

.method private dataOnWifi()Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "data_icon_wifi"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private levelOf(Landroid/telephony/SignalStrength;)I
    .locals 6

    .prologue
    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 303
    :try_start_0
    const-class v0, Landroid/telephony/SignalStrength;

    const-string v4, "getLevel"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 304
    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 311
    :goto_0
    return v0

    .line 305
    :catch_0
    move-exception v0

    .line 306
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I

    move-result v0

    .line 307
    if-le v0, v2, :cond_0

    const/16 v4, 0x63

    if-ne v0, v4, :cond_1

    :cond_0
    move v0, v3

    goto :goto_0

    .line 308
    :cond_1
    const/16 v3, 0xc

    if-lt v0, v3, :cond_2

    move v0, v1

    goto :goto_0

    .line 309
    :cond_2
    const/16 v1, 0x8

    if-lt v0, v1, :cond_3

    const/4 v0, 0x3

    goto :goto_0

    .line 310
    :cond_3
    const/4 v1, 0x5

    if-lt v0, v1, :cond_4

    move v0, v2

    goto :goto_0

    .line 311
    :cond_4
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private refresh()V
    .locals 9

    .prologue
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2}, Lcom/techno/technoui/themes/common/statusbar/ColorInd;->apply(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    const/4 v3, 0x0

    const/4 v8, 0x5

    const/16 v4, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 152
    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->cm:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    move-object v6, v0

    .line 154
    :goto_0
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    .line 155
    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v5

    if-ne v5, v1, :cond_3

    move v5, v1

    .line 156
    :goto_2
    if-eqz v0, :cond_4

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    if-nez v0, :cond_4

    move v0, v1

    .line 160
    :goto_3
    if-eqz v5, :cond_0

    :try_start_1
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wm:Landroid/net/wifi/WifiManager;

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v3

    .line 161
    :cond_0
    :goto_4
    if-eqz v3, :cond_5

    move v5, v1

    .line 162
    :goto_5
    if-eqz v5, :cond_6

    .line 163
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    invoke-static {v3, v8}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v3

    .line 164
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiIv:Landroid/widget/ImageView;

    sget-object v7, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->WIFI:[I

    aget v3, v7, v3

    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 165
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiCombo:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 171
    :goto_6
    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->updateWifiPolling(Z)V

    .line 172
    if-eqz v5, :cond_7

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    if-lez v3, :cond_7

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    sget-object v6, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->WIFI_ACT:[I

    array-length v6, v6

    if-ge v3, v6, :cond_7

    .line 173
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    sget-object v6, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->WIFI_ACT:[I

    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    aget v6, v6, v7

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 174
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 180
    :goto_7
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataOnWifi()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v5, :cond_1

    move v0, v1

    :cond_1
    iget-boolean v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->hasMobile:Z

    .line 181
    iget-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobileFrame:Landroid/widget/FrameLayout;

    if-eqz v6, :cond_8

    move v3, v2

    :goto_8
    invoke-virtual {v7, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 183
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->airplane:Z

    if-eqz v3, :cond_9

    .line 184
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    const v7, 0x7f02005f

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 192
    :goto_9
    iget-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->spacer:Landroid/view/View;

    if-eqz v6, :cond_c

    if-eqz v5, :cond_c

    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->airplane:Z

    if-eqz v3, :cond_c

    .line 193
    const/4 v3, 0x4

    .line 192
    :goto_a
    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    .line 196
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->airplane:Z

    if-nez v3, :cond_d

    if-nez v5, :cond_d

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIcon()I

    move-result v0

    .line 197
    :goto_b
    if-eqz v0, :cond_e

    .line 198
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 206
    :goto_c
    :try_start_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDataState()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_f

    .line 208
    :goto_d
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataActivity:I

    .line 209
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->airplane:Z

    if-nez v3, :cond_10

    if-eqz v6, :cond_10

    if-eqz v1, :cond_10

    if-lez v0, :cond_10

    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->MOBILE_ACT:[I

    array-length v1, v1

    if-ge v0, v1, :cond_10

    .line 210
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->MOBILE_ACT:[I

    aget v0, v3, v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 215
    :goto_e
    return-void

    .line 153
    :catch_0
    move-exception v0

    move-object v6, v3

    goto/16 :goto_0

    :cond_2
    move v0, v2

    .line 154
    goto/16 :goto_1

    :cond_3
    move v5, v2

    .line 155
    goto/16 :goto_2

    :cond_4
    move v0, v2

    .line 156
    goto/16 :goto_3

    :cond_5
    move v5, v2

    .line 161
    goto/16 :goto_5

    .line 167
    :cond_6
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiCombo:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto/16 :goto_6

    .line 176
    :cond_7
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiAct:Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_7

    :cond_8
    move v3, v4

    .line 181
    goto :goto_8

    .line 185
    :cond_9
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v3

    if-eq v3, v8, :cond_a

    .line 186
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    const v7, 0x7f020062

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_9

    .line 188
    :cond_a
    iget-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigIv:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->SIG_FULL:[I

    :goto_f
    iget v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->sigLevel:I

    aget v3, v3, v8

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_9

    :cond_b
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->SIG:[I

    goto :goto_f

    :cond_c
    move v3, v4

    .line 193
    goto/16 :goto_a

    :cond_d
    move v0, v2

    .line 196
    goto :goto_b

    .line 201
    :cond_e
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->dataIv:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c

    :cond_f
    move v1, v2

    .line 206
    goto :goto_d

    .line 207
    :catch_1
    move-exception v0

    move v1, v2

    goto :goto_d

    .line 213
    :cond_10
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->mobAct:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_e

    .line 160
    :catch_2
    move-exception v5

    goto/16 :goto_4
.end method

.method private stopWifiPolling()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 231
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiPolling:Z

    .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->pollTraffic:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 233
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiDirection:I

    .line 234
    return-void
.end method

.method private updateWifiPolling(Z)V
    .locals 4

    .prologue
    const-wide/16 v2, -0x1

    .line 220
    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiPolling:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiPolling:Z

    .line 222
    iput-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->rxPrev:J

    .line 223
    iput-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->txPrev:J

    .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->pollTraffic:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 228
    :cond_0
    :goto_0
    return-void

    .line 225
    :cond_1
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->wifiPolling:Z

    if-eqz v0, :cond_0

    .line 226
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->stopWifiPolling()V

    goto :goto_0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .prologue
    .line 346
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 347
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 348
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 349
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 350
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 351
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 352
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 353
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 356
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->psl:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x1c0

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 363
    :goto_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->refresh()V

    .line 364
    return-void

    .line 359
    :catch_0
    move-exception v0

    .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->psl:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x100

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    goto :goto_0
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .prologue
    .line 368
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->stopWifiPolling()V

    .line 369
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 370
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->tm:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->psl:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 371
    :goto_1
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 372
    return-void

    .line 370
    :catch_0
    move-exception v0

    goto :goto_1

    .line 369
    :catch_1
    move-exception v0

    goto :goto_0
.end method
