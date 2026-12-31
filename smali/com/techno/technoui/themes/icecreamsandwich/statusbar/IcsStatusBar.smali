.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;
.super Landroid/widget/FrameLayout;
.source "IcsStatusBar.java"


# static fields
.field private static final CLOCK_COLOR:I = -0xcc4a1b

.field private static final TICKER_COLOR:I = -0x414142


# instance fields
.field private batTv:Landroid/widget/TextView;

.field private final battery:Landroid/widget/ImageView;

.field private final clock:Landroid/widget/TextView;

.field private final cluster:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

.field private final density:F

.field private downY:F

.field private fired:Z

.field private gpsState:I

.field private final iconArea:Landroid/widget/LinearLayout;

.field private icons:Landroid/widget/LinearLayout;

.field private lastList:[Landroid/service/notification/StatusBarNotification;

.field private pullDownListener:Ljava/lang/Runnable;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private tab:Z

.field private tap:Ljava/lang/Runnable;

.field private final ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

.field private tickerContainer:Landroid/widget/LinearLayout;

.field private final tickerListener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

.field private touchListener:Landroid/view/View$OnTouchListener;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 11

    .prologue
    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f400000    # 0.75f

    const/4 v8, -0x2

    const/4 v7, -0x1

    const/4 v6, 0x0

    .line 79
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerListener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

    .line 267
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->receiver:Landroid/content/BroadcastReceiver;

    .line 80
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 81
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    .line 82
    const/high16 v0, 0x40c00000    # 6.0f

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 83
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->sidePaddingPx(Landroid/content/Context;)I

    move-result v1

    .line 85
    const/high16 v2, -0x1000000

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setBackgroundColor(I)V

    .line 88
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    .line 89
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 91
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    add-int v3, v0, v1

    add-int v4, v0, v1

    invoke-virtual {v2, v3, v6, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    const/high16 v3, 0x41c00000    # 24.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 102
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 103
    const v5, 0x7f02001f

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 104
    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 105
    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 106
    const v5, 0x3f0ccccd    # 0.55f

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 107
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 108
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v5, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;

    invoke-direct {v5, p1, v3, v4}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;-><init>(Landroid/content/Context;ILandroid/view/View;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    .line 112
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 113
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 114
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v2, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-direct {v2, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    .line 119
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v2, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-direct {v2, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->cluster:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    .line 123
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->cluster:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    const v3, 0x7f020021

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 128
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->cluster:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    const/high16 v3, 0x40000000    # 2.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v2, v3, v6, v6, v6}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->setPadding(IIII)V

    .line 129
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    const/high16 v3, 0x40800000    # 4.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v2, v3, v6, v6, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 130
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->batTv:Landroid/widget/TextView;

    const v3, -0xcc4a1b

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x40800000    # 4.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v5

    invoke-virtual {v3, v2, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    .line 134
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    const v3, -0xcc4a1b

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 135
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    const/4 v3, 0x1

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 136
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 137
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    const/16 v3, 0x13

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    invoke-virtual {v2, v0, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 139
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    .line 144
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 145
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    add-int/2addr v0, v1

    invoke-virtual {v2, v0, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    const/high16 v0, 0x41c00000    # 24.0f

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    .line 150
    new-instance v2, Landroid/widget/ImageSwitcher;

    invoke-direct {v2, p1}, Landroid/widget/ImageSwitcher;-><init>(Landroid/content/Context;)V

    .line 151
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->newTickerIcon(Landroid/content/Context;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageSwitcher;->addView(Landroid/view/View;)V

    .line 152
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->newTickerIcon(Landroid/content/Context;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageSwitcher;->addView(Landroid/view/View;)V

    .line 153
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 154
    const/high16 v0, 0x40800000    # 4.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v0, v4

    float-to-int v0, v0

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTickerView;

    invoke-direct {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTickerView;-><init>(Landroid/content/Context;)V

    .line 158
    const/high16 v3, 0x40000000    # 2.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    add-int/2addr v1, v4

    invoke-virtual {v0, v6, v3, v1, v6}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTickerView;->setPadding(IIII)V

    .line 159
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->newTickerText(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTickerView;->addView(Landroid/view/View;)V

    .line 160
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->newTickerText(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTickerView;->addView(Landroid/view/View;)V

    .line 161
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerListener:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;

    invoke-direct {v1, p1, v2, v0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;-><init>(Landroid/content/Context;Landroid/widget/ImageSwitcher;Landroid/widget/TextSwitcher;Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker$Listener;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    .line 165
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTickerView;->setTicker(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;)V

    .line 167
    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tab:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {v1, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v5, "AndroidClock.ttf"

    invoke-static {v2, v5}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v4

    float-to-int v5, v5

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-virtual {v1, v5, v6, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v5, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3, v6, v2, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    const v2, 0x3ecccccd    # 0.4f

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    :cond_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->updateClock()V

    .line 168
    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/statusbar/BatStyle;->install(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->icons:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tickerContainer:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)Landroid/accessibilityservice/AccessibilityService;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)I
    .locals 1

    .prologue
    .line 33
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->gpsState:I

    return v0
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;I)I
    .locals 0

    .prologue
    .line 33
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->gpsState:I

    return p1
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)[Landroid/service/notification/StatusBarNotification;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->lastList:[Landroid/service/notification/StatusBarNotification;

    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->battery:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->updateClock()V

    return-void
.end method

.method private addGpsIcon()V
    .locals 5

    .prologue
    .line 224
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->gpsState:I

    if-nez v0, :cond_0

    .line 236
    :goto_0
    return-void

    .line 225
    :cond_0
    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 226
    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->styleNotificationIcon(Landroid/widget/ImageView;)V

    .line 227
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->gpsState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 228
    const v0, 0x7f02004e

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 234
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41c00000    # 24.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 230
    :cond_2
    const v0, 0x7f02004d

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 231
    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 232
    instance-of v2, v0, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    goto :goto_1
.end method

.method private newTickerIcon(Landroid/content/Context;)Landroid/widget/ImageView;
    .locals 2

    .prologue
    .line 171
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 172
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 173
    return-object v0
.end method

.method private newTickerText(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 4

    .prologue
    const/4 v2, 0x1

    .line 177
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 178
    const v1, -0xc0c0d

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 180
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 181
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    invoke-static {v0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-object v0
.end method

.method private styleNotificationIcon(Landroid/widget/ImageView;)V
    .locals 2

    .prologue
    const/high16 v1, 0x3f400000    # 0.75f

    .line 213
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 214
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 215
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 216
    const v0, 0x3f0ccccd    # 0.55f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 217
    return-void
.end method

.method private updateClock()V
    .locals 3

    .prologue
    .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "HH:mm"

    .line 206
    :goto_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->clock:Landroid/widget/TextView;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-static {v0, v2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    return-void

    .line 205
    :cond_0
    const-string v0, "h:mm"

    goto :goto_0
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .prologue
    const/4 v1, -0x1

    invoke-static {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v3, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x43aa0000    # 340.0f

    mul-float/2addr v4, v3

    float-to-int v1, v4

    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v2

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x7f0

    const/16 v4, 0x328

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v1, 0x55

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const-string v1, "IcsStatusBar"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    invoke-static {p0, v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navInset(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;)V

    return-object v0

    :cond_0
    invoke-static {p0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->statusBarThicknessPx(Landroid/content/Context;)I

    move-result v2

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x7f0

    const/16 v4, 0x328

    move v5, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v1, 0x30

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const-string v1, "IcsStatusBar"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method


# virtual methods
.method public batText(I)V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->batTv:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "battery_text_side"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public haltTicker()V
    .locals 1

    .prologue
    .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->halt()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .prologue
    .line 305
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 306
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 307
    const-string v1, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 308
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 309
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 310
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 311
    const-string v1, "android.location.GPS_ENABLED_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 312
    const-string v1, "android.location.GPS_FIX_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 313
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 314
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->cancel()V

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    :goto_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 321
    return-void

    .line 319
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tab:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tap:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->touchListener:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_2

    .line 328
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->touchListener:Landroid/view/View$OnTouchListener;

    invoke-interface {v0, p0, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 347
    :cond_1
    :goto_0
    return v3

    .line 331
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 333
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->downY:F

    .line 334
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->fired:Z

    goto :goto_0

    .line 337
    :pswitch_2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->fired:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->downY:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 338
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->fired:Z

    .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->pullDownListener:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->pullDownListener:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 342
    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    goto :goto_0

    .line 331
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public removeTickerEntry(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->removeEntry(Landroid/service/notification/StatusBarNotification;)V

    return-void
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 239
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->lastList:[Landroid/service/notification/StatusBarNotification;

    .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 241
    if-nez p1, :cond_1

    .line 265
    :cond_0
    return-void

    .line 242
    :cond_1
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->addGpsIcon()V

    .line 244
    invoke-virtual {p1}, [Landroid/service/notification/StatusBarNotification;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/service/notification/StatusBarNotification;

    .line 245
    new-instance v2, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$2;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)V

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 253
    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, v0, v1

    .line 254
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget v4, v4, Landroid/app/Notification;->icon:I

    if-nez v4, :cond_2

    .line 253
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 256
    :cond_2
    :try_start_0
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v4

    .line 257
    new-instance v5, Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 258
    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->styleNotificationIcon(Landroid/widget/ImageView;)V

    .line 259
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v6

    iget v6, v6, Landroid/app/Notification;->icon:I

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 260
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v3

    iget v3, v3, Landroid/app/Notification;->iconLevel:I

    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageLevel(I)V

    .line 261
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->iconArea:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41c00000    # 24.0f

    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->density:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    const/4 v7, -0x1

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 263
    :catch_0
    move-exception v3

    goto :goto_1
.end method

.method public setPullDownListener(Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 195
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->pullDownListener:Ljava/lang/Runnable;

    .line 196
    return-void
.end method

.method public setTapListener(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->tap:Ljava/lang/Runnable;

    return-void
.end method

.method public setTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .prologue
    .line 189
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->touchListener:Landroid/view/View$OnTouchListener;

    .line 190
    return-void
.end method

.method public tick(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->addEntry(Landroid/service/notification/StatusBarNotification;)V

    return-void
.end method

.method public tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->ticker:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;

    invoke-virtual {v0, p1, p2}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsTicker;->addEntry(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V

    return-void
.end method
