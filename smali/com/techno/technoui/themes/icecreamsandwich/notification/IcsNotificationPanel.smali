.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;
.super Landroid/widget/FrameLayout;
.source "IcsNotificationPanel.java"

# interfaces
.implements Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow$Host;
.implements Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout$Listener;


# static fields
.field private static final ANIM_FRAME_DURATION:I = 0x10

.field private static final EXPANDED_FULL_OPEN:I = -0x2711

.field private static final EXPANDED_LEAVE_ALONE:I = -0x2710

.field private static final MATCH:I = -0x1

.field private static final WRAP:I = -0x2


# instance fields
.field private animAccel:F

.field private animLastTime:J

.field private animVel:F

.field private animY:F

.field private final animateRunnable:Ljava/lang/Runnable;

.field private animating:Z

.field private animatingReveal:Z

.field private final clearButton:Landroid/widget/ImageView;

.field private final collapseAccelPx:F

.field private final collapseMinDisplayFraction:F

.field private contentView:Landroid/view/View;

.field private curAnimationTime:J

.field private final date:Landroid/widget/TextView;

.field private final density:F

.field private final displayH:I

.field private final edgeBorder:I

.field private final expandAccelPx:F

.field private final expandMinDisplayFraction:F

.field private expanded:Z

.field private expandedVisible:Z

.field private final flingCollapseMinVelocityPx:F

.field private final flingExpandMinVelocityPx:F

.field private final flingGestureMaxXVelocityPx:F

.field private final handleH:I

.field private final handler:Landroid/os/Handler;

.field private final panelH:I

.field private final panelW:I

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private final pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

.field private postCollapseCleanup:Ljava/lang/Runnable;

.field private final revealRunnable:Ljava/lang/Runnable;

.field private final rows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;",
            ">;"
        }
    .end annotation
.end field

.field private final scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

.field private final selfCollapseVelocityPx:F

.field private final selfExpandVelocityPx:F

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final slider:Landroid/widget/FrameLayout;

.field private final statusBarH:I

.field private tab:Z

.field private tabBat:Landroid/widget/ImageView;

.field private tabBatTv:Landroid/widget/TextView;

.field private tabBox:Landroid/widget/LinearLayout;

.field private tabBtn:Landroid/widget/ImageView;

.field private tabClock:Landroid/widget/TextView;

.field private tabSet:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

.field private tabWifi:Landroid/widget/ImageView;

.field private tabWifiTv:Landroid/widget/TextView;

.field private tracking:Z

.field private trackingPosition:I

.field private velocityTracker:Landroid/view/VelocityTracker;

.field private viewDelta:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 10

    .prologue
    const/high16 v5, 0x44fa0000    # 2000.0f

    const/4 v9, -0x2

    const/4 v8, 0x1

    const/4 v1, 0x0

    const/4 v7, -0x1

    .line 107
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->rows:Ljava/util/HashMap;

    .line 84
    const v0, 0x3dcccccd    # 0.1f

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapseMinDisplayFraction:F

    .line 85
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandMinDisplayFraction:F

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    .line 99
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    .line 102
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$2;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    .line 108
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 109
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    .line 110
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    .line 112
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 114
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 115
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 116
    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    .line 117
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->statusBarThicknessPx(Landroid/content/Context;)I

    move-result v4

    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    .line 118
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 119
    if-eqz v3, :cond_1

    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p1, v8}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v4

    sub-int/2addr v0, v4

    :goto_0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    .line 120
    iget v0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    sub-int v2, v0, v2

    .line 121
    if-eqz v3, :cond_2

    move v0, v1

    :goto_1
    sub-int v0, v2, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    .line 127
    :goto_2
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    .line 128
    const/high16 v0, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->edgeBorder:I

    .line 130
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->selfExpandVelocityPx:F

    .line 131
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->selfCollapseVelocityPx:F

    .line 132
    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingExpandMinVelocityPx:F

    .line 133
    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingCollapseMinVelocityPx:F

    .line 134
    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingGestureMaxXVelocityPx:F

    .line 135
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandAccelPx:F

    .line 136
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapseAccelPx:F

    .line 138
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    neg-int v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackingPosition:I

    .line 139
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setVisibility(I)V

    .line 141
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 145
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f020073

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handleH:I

    .line 148
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 151
    const v3, 0x7f02001c

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 152
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 156
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 157
    const v3, 0x7f020073

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 158
    new-instance v3, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$3;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 164
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 170
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 171
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handleH:I

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 172
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->contentView:Landroid/view/View;

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 175
    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 176
    const/high16 v3, 0x40400000    # 3.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x40a00000    # 5.0f

    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 177
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42500000    # 52.0f

    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    .line 180
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    const/16 v4, 0x7d1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setId(I)V

    .line 181
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 182
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    const/16 v4, 0x13

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 183
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    const/high16 v4, 0x41800000    # 16.0f

    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 184
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    const/4 v4, 0x2

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 185
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    const v4, -0xcc4a1b

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 186
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v9, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 187
    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 188
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    const/high16 v3, 0x41000000    # 8.0f

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 191
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 192
    const v5, 0x7f020004

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 193
    invoke-virtual {v4, v3, v1, v3, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 194
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v9, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 195
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getId()I

    move-result v6

    invoke-virtual {v5, v8, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 196
    invoke-virtual {v2, v4, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    new-instance v5, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$4;

    invoke-direct {v5, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$4;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    .line 202
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const v5, 0x7f020001

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 203
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v4, v3, v1, v3, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 204
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v9, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 205
    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 206
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 208
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 209
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    new-instance v3, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$5;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$5;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 214
    const v3, 0x7f020074

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 215
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 218
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    invoke-direct {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    invoke-virtual {v0, v8}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setOverScrollMode(I)V

    .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    const/high16 v1, 0x42820000    # 65.0f

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->setListener(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout$Listener;)V

    .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 230
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 231
    const v1, 0x7f020075

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 232
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    invoke-static {p1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tab:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBuild()V

    :cond_0
    return-void

    .line 119
    :cond_1
    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    goto/16 :goto_0

    .line 121
    :cond_2
    invoke-static {p1, v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v0

    goto/16 :goto_1

    .line 124
    :cond_3
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    .line 125
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    goto/16 :goto_2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->doAnimation()V

    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->doRevealAnimation()V

    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->openSettings()V

    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearAll()V

    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    return-object v0
.end method

.method private clearAll()V
    .locals 10

    .prologue
    const/4 v1, 0x0

    .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->getChildCount()I

    move-result v2

    .line 672
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I

    move-result v3

    .line 673
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I

    move-result v0

    add-int v4, v3, v0

    .line 674
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    move v0, v1

    .line 675
    :goto_0
    if-ge v0, v2, :cond_1

    .line 676
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v6, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 677
    iget-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v7, v6}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v7

    if-le v7, v3, :cond_0

    .line 678
    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v7

    if-ge v7, v4, :cond_0

    .line 679
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 675
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 682
    :cond_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 683
    invoke-static {}, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V

    .line 684
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    .line 721
    :goto_1
    return-void

    .line 690
    :cond_2
    const/16 v2, 0x8c

    .line 693
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->setViewRemoval(Z)V

    .line 695
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$7;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$7;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    .line 702
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 703
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 704
    mul-int/lit8 v3, v0, 0x8

    .line 705
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 707
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;

    invoke-direct {v6, p0, v0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$8;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;Landroid/view/View;I)V

    int-to-long v8, v1

    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 712
    const/16 v0, 0x32

    add-int/lit8 v2, v2, -0xa

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 713
    add-int v0, v1, v2

    move v1, v0

    .line 714
    goto :goto_2

    .line 716
    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$9;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$9;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    add-int/lit16 v1, v1, 0xe1

    int-to-long v4, v1

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1
.end method

.method private doAnimation()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 341
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    if-eqz v0, :cond_0

    .line 342
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->incrementAnim()V

    .line 343
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 344
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    .line 345
    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 346
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->performExpand()V

    .line 357
    :cond_0
    :goto_0
    return-void

    .line 347
    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    .line 348
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    .line 349
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 350
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->performCollapse()V

    goto :goto_0

    .line 352
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 353
    iget-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private doRevealAnimation()V
    .locals 4

    .prologue
    .line 379
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handleH:I

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    add-int/2addr v0, v1

    .line 380
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animatingReveal:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 381
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->incrementAnim()V

    .line 382
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1

    .line 383
    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    .line 384
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 391
    :cond_0
    :goto_0
    return-void

    .line 386
    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 387
    iget-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private incrementAnim()V
    .locals 7

    .prologue
    .line 368
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 369
    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animLastTime:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 370
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    .line 371
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    .line 372
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animAccel:F

    .line 373
    mul-float v6, v4, v2

    add-float/2addr v3, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v5

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    add-float/2addr v3, v6

    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    .line 374
    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    .line 375
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animLastTime:J

    .line 376
    return-void
.end method

.method private makeExpandedVisible()V
    .locals 3

    .prologue
    .line 272
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    if-eqz v0, :cond_0

    .line 282
    :goto_0
    return-void

    .line 275
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    const/16 v0, -0x2710

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 279
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 281
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private openSettings()V
    .locals 2

    .prologue
    .line 724
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->intent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 725
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 726
    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v1, v0}, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 727
    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    .line 728
    return-void

    .line 726
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private performCollapse()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 321
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_1

    .line 338
    :cond_0
    :goto_0
    return-void

    .line 324
    :cond_1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    .line 325
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setVisibility(I)V

    .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 327
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 328
    :goto_1
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 330
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    .line 333
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 336
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    goto :goto_0

    .line 327
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private performExpand()V
    .locals 1

    .prologue
    .line 312
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    .line 318
    :goto_0
    return-void

    .line 315
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    .line 316
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->makeExpandedVisible()V

    .line 317
    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private performFling(IFZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 425
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animatingReveal:Z

    .line 427
    int-to-float v0, p1

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    .line 428
    iput p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    .line 430
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v0, :cond_3

    .line 431
    if-nez p3, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingCollapseMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_0

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingExpandMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2

    .line 437
    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animAccel:F

    .line 438
    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    .line 439
    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    .line 469
    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 470
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animLastTime:J

    .line 471
    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    .line 472
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    .line 473
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 475
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 476
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->stopTracking()V

    .line 477
    return-void

    .line 443
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animAccel:F

    .line 444
    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    .line 445
    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    goto :goto_0

    .line 449
    :cond_3
    if-nez p3, :cond_4

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingExpandMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_4

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingCollapseMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_5

    .line 455
    :cond_4
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animAccel:F

    .line 456
    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    .line 457
    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    goto :goto_0

    .line 462
    :cond_5
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animAccel:F

    .line 463
    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    .line 464
    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    goto :goto_0
.end method

.method private placeContent(I)V
    .locals 8

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->contentView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handleH:I

    sub-int/2addr v1, v2

    add-int/2addr v1, p1

    sub-int/2addr v1, v3

    const/4 v3, 0x2

    new-array v4, v3, [I

    new-array v5, v3, [I

    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationInWindow([I)V

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v3, v5}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v6, 0x1

    aget v7, v5, v6

    aget v6, v4, v6

    sub-int/2addr v7, v6

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v7, v3

    sub-int/2addr v1, v7

    if-le v1, v2, :cond_1

    move v1, v2

    :cond_1
    if-ge v1, p1, :cond_2

    move v1, p1

    :cond_2
    sub-int/2addr v1, p1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private prepareTracking(IZ)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 395
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 397
    :cond_0
    iput-boolean v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tracking:Z

    .line 398
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    .line 399
    if-eqz p2, :cond_1

    .line 400
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animAccel:F

    .line 401
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingExpandMinVelocityPx:F

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animVel:F

    .line 402
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    .line 403
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    .line 404
    iput-boolean v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    .line 405
    iput-boolean v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animatingReveal:Z

    .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 408
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 409
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animLastTime:J

    .line 410
    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    .line 411
    iput-boolean v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 413
    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->makeExpandedVisible()V

    .line 422
    :goto_0
    return-void

    .line 416
    :cond_1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    if-eqz v0, :cond_2

    .line 417
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 420
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->viewDelta:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private stopTracking()V
    .locals 1

    .prologue
    .line 360
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tracking:Z

    .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 363
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    .line 365
    :cond_0
    return-void
.end method

.method private tabAttach()V
    .locals 6

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    const/16 v3, 0x7f0

    const/16 v4, 0x318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v1, "IcsNotificationPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p0, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private tabBuild()V
    .locals 14

    iget-object v10, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v11, -0x2

    const/4 v12, -0x1

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$TabClose;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$TabClose;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    const/high16 v13, 0x43ef0000    # 478.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v3

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x55

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, v10}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0203be

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    const/high16 v13, 0x43600000    # 224.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v3

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v12, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x7f0203bf

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundResource(I)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v12, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x43320000    # 178.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBox:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabClock:Landroid/widget/TextView;

    const/16 v4, 0x7d2

    invoke-virtual {v3, v4}, Landroid/view/View;->setId(I)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    int-to-float v6, v6

    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    div-float/2addr v6, v7

    const/high16 v7, 0x43ef0000    # 478.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/high16 v5, 0x42b80000    # 92.0f

    mul-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "AndroidClock.ttf"

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xb

    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v13, 0x41800000    # 16.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x9

    invoke-virtual {v4, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v6, 0x8

    const/16 v7, 0x7d2

    invoke-virtual {v4, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v12, v11}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xc

    invoke-virtual {v4, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabWifi:Landroid/widget/ImageView;

    const v6, 0x7f020072

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabWifiTv:Landroid/widget/TextView;

    const v6, -0x666667

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v6, 0x2

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBat:Landroid/widget/ImageView;

    const v6, 0x7f020021

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {p0, v13}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBatTv:Landroid/widget/TextView;

    const v6, -0x666667

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v6, 0x2

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBtn:Landroid/widget/ImageView;

    const v6, 0x7f020004

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v6, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$4;

    invoke-direct {v6, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$4;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private tabCollapse()V
    .locals 4

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$TabEnd;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$TabEnd;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private tabDiag()V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->getForcedHeight()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "children="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " shown="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " forcedH="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v7, 0x1

    invoke-static {v6, v5, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private tabExpand()V
    .locals 4

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabRefresh()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p0, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tdp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private tabRefresh()V
    .locals 8

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    const-string v1, "EEEE\nMMMM d, yyyy"

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabWifi()V

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v1

    const-string v4, "h:mm"

    if-eqz v1, :cond_0

    const-string v4, "HH:mm"

    :cond_0
    new-instance v5, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-direct {v5, v4, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v5, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabClock:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v5, "level"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBat:Landroid/widget/ImageView;

    invoke-virtual {v6, v5}, Landroid/widget/ImageView;->setImageLevel(I)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "%"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBatTv:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1

    return-void
.end method

.method private tabRestore()V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabSet:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBox:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabSet:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBtn:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private tabWifi()V
    .locals 8

    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabWifi:Landroid/widget/ImageView;

    if-nez v3, :cond_0

    return-void

    :cond_0
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabWifiTv:Landroid/widget/TextView;

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v6

    if-ltz v6, :cond_5

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v6

    const/4 v7, 0x5

    invoke-static {v6, v7}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v6

    const v7, 0x7f02006a

    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    const v7, 0x7f02006c

    const/4 v5, 0x1

    if-eq v6, v5, :cond_2

    const v7, 0x7f02006e

    const/4 v5, 0x2

    if-eq v6, v5, :cond_2

    const v7, 0x7f020070

    const/4 v5, 0x3

    if-eq v6, v5, :cond_2

    const v7, 0x7f020072

    :cond_2
    :goto_0
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_3

    const-string v6, "Wi-Fi"

    :cond_3
    const-string v7, "\""

    const-string v5, ""

    invoke-virtual {v6, v7, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "<unknown ssid>"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v6, "Wi-Fi"

    :cond_4
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_5
    const/16 v6, 0x8

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private tdp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
    .locals 3

    .prologue
    .line 539
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 547
    :goto_0
    return-void

    .line 542
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 543
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    .line 544
    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 545
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 546
    neg-float v0, v0

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    goto :goto_0
.end method

.method private updateExpandedViewPos(I)V
    .locals 3

    .prologue
    .line 554
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    .line 555
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    .line 558
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    if-nez v2, :cond_0

    .line 559
    neg-int v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackingPosition:I

    .line 560
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 580
    :goto_0
    return-void

    .line 565
    :cond_0
    const/16 v2, -0x2711

    if-ne p1, v2, :cond_1

    move v0, v1

    .line 577
    :goto_1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackingPosition:I

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->placeContent(I)V

    .line 579
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->slider:Landroid/widget/FrameLayout;

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    goto :goto_0

    .line 567
    :cond_1
    const/16 v2, -0x2710

    if-ne p1, v2, :cond_2

    .line 568
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackingPosition:I

    goto :goto_1

    .line 570
    :cond_2
    if-gt p1, v0, :cond_3

    .line 575
    :goto_2
    sub-int/2addr v0, v1

    sub-int v0, p1, v0

    goto :goto_1

    :cond_3
    move p1, v0

    .line 573
    goto :goto_2
.end method


# virtual methods
.method public attach()V
    .locals 6

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tab:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabAttach()V

    return-void

    .prologue
    .line 238
    :cond_0
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    const/16 v3, 0x7f0

    const/16 v4, 0x318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "IcsNotificationPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    return-void
.end method

.method public collapse()V
    .locals 3

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tab:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabCollapse()V

    return-void

    .prologue
    :cond_0
    const/4 v2, 0x1

    .line 295
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_1

    .line 309
    :goto_0
    return-void

    .line 299
    :cond_1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    if-eqz v0, :cond_2

    .line 300
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animY:F

    float-to-int v0, v0

    .line 306
    :goto_1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    .line 307
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->prepareTracking(IZ)V

    .line 308
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->selfCollapseVelocityPx:F

    neg-float v1, v1

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->performFling(IFZ)V

    goto :goto_0

    .line 302
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method

.method public detach()V
    .locals 2

    .prologue
    .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 257
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    .line 259
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 260
    :goto_0
    return-void

    .line 259
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public expand()V
    .locals 3

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tab:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabExpand()V

    return-void

    .prologue
    :cond_0
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 286
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v0, :cond_1

    .line 291
    :goto_0
    return-void

    .line 289
    :cond_1
    invoke-direct {p0, v1, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->prepareTracking(IZ)V

    .line 290
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->selfExpandVelocityPx:F

    invoke-direct {p0, v1, v0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->performFling(IFZ)V

    goto :goto_0
.end method

.method public interceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/notification/TapOpen;->intercept(Ljava/lang/Object;Landroid/view/MotionEvent;)Z
    move-result v8
    if-eqz v8, :tap_go
    return v8
    :tap_go

    .prologue
    invoke-static {p1}, Lcom/techno/technoui/themes/common/notification/FastSwipe;->track(Landroid/view/MotionEvent;)V
    const/4 v6, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 484
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    .line 485
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->statusBarH:I

    .line 486
    mul-int/lit8 v4, v3, 0x2

    .line 487
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    float-to-int v5, v5

    .line 488
    if-nez v2, :cond_5

    .line 489
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-nez v2, :cond_3

    .line 490
    sub-int v2, v3, v5

    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->viewDelta:I

    .line 494
    :goto_0
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-nez v2, :cond_0

    if-lt v5, v4, :cond_1

    :cond_0
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->displayH:I

    sub-int/2addr v2, v4

    if-le v5, v2, :cond_2

    .line 497
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    .line 498
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->edgeBorder:I

    if-lt v2, v3, :cond_2

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelW:I

    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->edgeBorder:I

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_2

    .line 499
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-nez v2, :cond_4

    :goto_1
    invoke-direct {p0, v5, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->prepareTracking(IZ)V

    .line 500
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackMovement(Landroid/view/MotionEvent;)V

    .line 535
    :cond_2
    :goto_2
    return v1

    .line 492
    :cond_3
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackingPosition:I

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->panelH:I

    add-int/2addr v2, v3

    sub-int/2addr v2, v5

    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->viewDelta:I

    goto :goto_0

    :cond_4
    move v0, v1

    .line 499
    goto :goto_1

    .line 503
    :cond_5
    iget-boolean v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tracking:Z

    if-eqz v4, :cond_2

    .line 504
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->trackMovement(Landroid/view/MotionEvent;)V

    .line 505
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->handleH:I

    add-int/2addr v3, v4

    .line 506
    const/4 v4, 0x2

    if-ne v2, v4, :cond_7

    .line 507
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animatingReveal:Z

    if-eqz v0, :cond_6

    if-lt v5, v3, :cond_2

    .line 510
    :cond_6
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animatingReveal:Z

    .line 511
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->viewDelta:I

    add-int/2addr v0, v5

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_2

    .line 513
    :cond_7
    if-eq v2, v0, :cond_8

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    .line 514
    :cond_8
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 516
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    .line 517
    cmpg-float v2, v3, v6

    if-gez v2, :cond_b

    .line 519
    :goto_3
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    .line 520
    cmpg-float v4, v2, v6

    if-gez v4, :cond_9

    .line 521
    neg-float v2, v2

    .line 523
    :cond_9
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingGestureMaxXVelocityPx:F

    cmpl-float v4, v2, v4

    if-lez v4, :cond_a

    .line 524
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->flingGestureMaxXVelocityPx:F

    .line 527
    :cond_a
    float-to-double v6, v3

    float-to-double v2, v2

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 528
    if-eqz v0, :cond_c

    .line 529
    neg-float v0, v2

    .line 532
    :goto_4
    invoke-static {p1, v0}, Lcom/techno/technoui/themes/common/notification/FastSwipe;->adjust(Landroid/view/MotionEvent;F)F

    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->viewDelta:I

    add-int/2addr v2, v5

    invoke-direct {p0, v2, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->performFling(IFZ)V

    goto :goto_2

    :cond_b
    move v0, v1

    .line 517
    goto :goto_3

    :cond_c
    move v0, v2

    goto :goto_4
.end method

.method public isOpen()Z
    .locals 1

    .prologue
    .line 264
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    return v0
.end method

.method public onRowClicked(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    .line 654
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    .line 655
    if-eqz v0, :cond_0

    .line 656
    :try_start_0
    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    .line 658
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    .line 659
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget v0, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    .line 660
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V

    .line 662
    :cond_1
    return-void

    .line 656
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onRowDismissed(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;)V
    .locals 1

    .prologue
    .line 665
    invoke-virtual {p1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    .line 666
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V

    .line 667
    :cond_0
    return-void
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
    .locals 14

    .prologue
    const/4 v9, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 587
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    move v2, v3

    .line 590
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 591
    if-eqz p1, :cond_0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 592
    :cond_0
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$6;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel$6;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 601
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 602
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    move v2, v4

    .line 587
    goto :goto_0

    .line 605
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .line 606
    :cond_3
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 607
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 608
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 609
    iget-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v7, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->removeView(Landroid/view/View;)V

    .line 610
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    goto :goto_2

    .line 616
    :cond_4
    const/4 v0, 0x0

    .line 617
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object v6, v0

    move v5, v4

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/StatusBarNotification;

    .line 618
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v11

    .line 619
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v1, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;

    .line 620
    if-nez v1, :cond_7

    .line 621
    new-instance v7, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v7, v1, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow$Host;)V

    .line 622
    invoke-virtual {v7, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    .line 623
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v1, v11, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    iget-object v11, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    if-nez v6, :cond_6

    move v1, v4

    :goto_4
    invoke-virtual {v11, v7, v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->addView(Landroid/view/View;I)V

    move-object v1, v7

    .line 632
    :cond_5
    :goto_5
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v3

    :goto_6
    move-object v6, v1

    move v5, v0

    .line 633
    goto :goto_3

    .line 624
    :cond_6
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->pile:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;

    invoke-virtual {v1, v6}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRowLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 626
    :cond_7
    invoke-virtual {v1}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object v6

    .line 627
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v6

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v12

    cmp-long v6, v6, v12

    if-eqz v6, :cond_5

    .line 628
    :cond_8
    invoke-virtual {v1, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    goto :goto_5

    .line 636
    :cond_9
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 637
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v8

    if-nez v0, :cond_c

    move v0, v3

    :goto_7
    if-eq v5, v0, :cond_a

    .line 638
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const-string v6, "alpha"

    new-array v3, v3, [F

    if-eqz v5, :cond_d

    move v0, v8

    :goto_8
    aput v0, v3, v4

    invoke-static {v1, v6, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v6, 0xfa

    .line 639
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 640
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 645
    :cond_a
    :goto_9
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 648
    if-eqz v2, :cond_b

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->animating:Z

    if-nez v0, :cond_b

    .line 649
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    .line 651
    :cond_b
    return-void

    :cond_c
    move v0, v4

    .line 637
    goto :goto_7

    :cond_d
    move v0, v9

    .line 638
    goto :goto_8

    .line 643
    :cond_e
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->clearButton:Landroid/widget/ImageView;

    if-eqz v5, :cond_f

    :goto_a
    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_9

    :cond_f
    move v8, v9

    goto :goto_a

    :cond_10
    move v0, v5

    goto :goto_6
.end method

.method public tabCloseNow()V
    .locals 0

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabCollapse()V

    return-void
.end method

.method public tabFinish()V
    .locals 3

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabRestore()V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->expandedVisible:Z

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p0, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public tabSwap()V
    .locals 5

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tab:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabSet:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    return-void

    :cond_2
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v1, v2, p0}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;)V

    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabSet:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsSettingsView;

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->scroll:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v2, -0x2

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->tabBtn:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    return-void
.end method
