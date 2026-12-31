.class public Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;
.super Landroid/widget/FrameLayout;
.source "JbNotificationPanel.java"

# interfaces
.implements Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow$Host;
.implements Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;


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

.field private carrier:Landroid/widget/TextView;

.field private final clearButton:Landroid/widget/ImageView;

.field private final clock:Landroid/widget/TextView;

.field private final collapseAccelPx:F

.field private final collapseMinDisplayFraction:F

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

.field private fullH:I

.field private handle:Landroid/view/View;

.field private final handleH:I

.field private final handler:Landroid/os/Handler;

.field private nb:Landroid/widget/ImageView;

.field private okFlip:Z

.field private pa:Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

.field private final panelH:I

.field private final panelW:I

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private final pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

.field private postCollapseCleanup:Ljava/lang/Runnable;

.field private qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

.field private final revealRunnable:Ljava/lang/Runnable;

.field private final rows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;",
            ">;"
        }
    .end annotation
.end field

.field private sb:Landroid/widget/ImageView;

.field private final scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

.field private final selfCollapseVelocityPx:F

.field private final selfExpandVelocityPx:F

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final slider:Landroid/widget/FrameLayout;

.field private final statusBarH:I

.field private tracking:Z

.field private trackingPosition:I

.field private velocityTracker:Landroid/view/VelocityTracker;

.field private viewDelta:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 14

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

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

    .line 84
    const v0, 0x3dcccccd    # 0.1f

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapseMinDisplayFraction:F

    .line 85
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandMinDisplayFraction:F

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    .line 99
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$1;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    .line 102
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$2;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$2;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    .line 108
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 109
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    .line 110
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    .line 112
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 114
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 115
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 116
    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    .line 117
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->statusBarThicknessPx(Landroid/content/Context;)I

    move-result v4

    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    .line 118
    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 119
    if-eqz v3, :cond_0

    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p1, v8}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v4

    sub-int/2addr v0, v4

    :goto_0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelW:I

    .line 120
    iget v0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    sub-int v2, v0, v2

    .line 121
    if-eqz v3, :cond_1

    move v0, v1

    :goto_1
    sub-int v0, v2, v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelH:I

    .line 127
    :goto_2
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelH:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    .line 128
    const/high16 v0, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->edgeBorder:I

    .line 130
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->selfExpandVelocityPx:F

    .line 131
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->selfCollapseVelocityPx:F

    .line 132
    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingExpandMinVelocityPx:F

    .line 133
    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingCollapseMinVelocityPx:F

    .line 134
    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingGestureMaxXVelocityPx:F

    .line 135
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandAccelPx:F

    .line 136
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapseAccelPx:F

    .line 138
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    neg-int v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->trackingPosition:I

    .line 139
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setVisibility(I)V

    .line 141
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    const v2, 0x7f0201cb

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 145
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f020211

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handleH:I

    .line 148
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 151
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
    const v3, 0x7f020212

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 158
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$3;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$3;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handle:Landroid/view/View;

    .line 164
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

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
    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 172
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->carrier:Landroid/widget/TextView;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v2, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const v4, -0x666667

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v4

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v7, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x50

    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handleH:I

    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clock:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v6, 0x42000000    # 32.0f

    invoke-virtual {v5, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v6, "sans-serif-light"

    invoke-static {v6, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const v6, -0x333334

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setAllCaps(Z)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x10

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setClickable(Z)V

    const/high16 v4, 0x42480000    # 50.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v4

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const v5, 0x7f0201af

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v5, 0x7f0201ad

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    new-instance v5, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$5;

    invoke-direct {v5, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$5;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v6, 0x7f020079

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v6, 0x7f0201ad

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    new-instance v6, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$4;

    invoke-direct {v6, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$4;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->sb:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v6, 0x7f0203a1

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v6, 0x7f0201ad

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    new-instance v6, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$4;

    invoke-direct {v6, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$4;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->nb:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 218
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkScroll;

    invoke-direct {v0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkScroll;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    invoke-virtual {v0, v8}, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setOverScrollMode(I)V

    .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    const/high16 v1, 0x428c0000    # 70.0f

    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->setListener(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$Listener;)V

    .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$Close;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$Close;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;-><init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    return-void

    .line 119
    :cond_0
    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    goto/16 :goto_0

    .line 121
    :cond_1
    invoke-static {p1, v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v0

    goto/16 :goto_1

    .line 124
    :cond_2
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelW:I

    .line 125
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelH:I

    goto/16 :goto_2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->doAnimation()V

    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->doRevealAnimation()V

    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->openSettings()V

    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearAll()V

    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    return-object v0
.end method

.method private clearAll()V
    .locals 10

    .prologue
    const/4 v1, 0x0

    .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildCount()I

    move-result v2

    .line 672
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I

    move-result v3

    .line 673
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I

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
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v6, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 677
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v7, v6}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->canChildBeDismissed(Landroid/view/View;)Z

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
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapse()V

    .line 721
    :goto_1
    return-void

    .line 690
    :cond_2
    const/16 v2, 0x8c

    .line 693
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->setViewRemoval(Z)V

    .line 695
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$7;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$7;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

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
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$8;

    invoke-direct {v6, p0, v0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$8;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;Landroid/view/View;I)V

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
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$9;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$9;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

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
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    if-eqz v0, :cond_0

    .line 342
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->incrementAnim()V

    .line 343
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 344
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    .line 345
    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 346
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->performExpand()V

    .line 357
    :cond_0
    :goto_0
    return-void

    .line 347
    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    .line 348
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    .line 349
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 350
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->performCollapse()V

    goto :goto_0

    .line 352
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 353
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private doRevealAnimation()V
    .locals 4

    .prologue
    .line 379
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handleH:I

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    add-int/2addr v0, v1

    .line 380
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animatingReveal:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 381
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->incrementAnim()V

    .line 382
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1

    .line 383
    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    .line 384
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 391
    :cond_0
    :goto_0
    return-void

    .line 386
    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 387
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private dp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private flipCheck(Landroid/view/MotionEvent;)V
    .locals 8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->getExpandedHeight()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->okFlip:Z

    return-void

    :cond_1
    const/4 v1, 0x5

    if-ne v0, v1, :cond_6

    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->okFlip:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    move v3, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    const/4 v1, 0x1

    :goto_0
    if-ge v1, v4, :cond_4

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    cmpl-float v6, v5, v2

    if-gez v6, :cond_2

    move v2, v5

    :cond_2
    cmpl-float v6, v5, v3

    if-lez v6, :cond_3

    move v3, v5

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    sub-float/2addr v3, v2

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handleH:I

    int-to-float v2, v2

    cmpl-float v3, v3, v2

    if-gez v3, :cond_6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->okFlip:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->getExpandedHeight()F

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->nb:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;->refresh()V

    cmpg-float v0, v0, v2

    if-gez v0, :cond_5

    invoke-static {v3, v1, v4, v5, v6}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->immediate(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    return-void

    :cond_5
    invoke-static {v3, v1, v4, v5, v6}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->toSettings(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    :cond_6
    return-void
.end method

.method private getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pa:Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    if-nez v0, :cond_0

    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pa:Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    :cond_0
    return-object v0
.end method

.method private hasClearable()Z
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    invoke-virtual {v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private incrementAnim()V
    .locals 7

    .prologue
    .line 368
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 369
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animLastTime:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 370
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    .line 371
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    .line 372
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animAccel:F

    .line 373
    mul-float v6, v4, v2

    add-float/2addr v3, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v5

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    add-float/2addr v3, v6

    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    .line 374
    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    .line 375
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animLastTime:J

    .line 376
    return-void
.end method

.method private makeExpandedVisible()V
    .locals 3

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->resetQs()V

    .line 272
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    if-eqz v0, :cond_0

    .line 282
    :goto_0
    return-void

    .line 275
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    :try_start_0
    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 276
    :catch_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateClock()V

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->date:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "EEEMMMMd"

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    invoke-direct {v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    .line 278
    const/16 v0, -0x2710

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 279
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 281
    :try_start_1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method private openSettings()V
    .locals 7

    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->nb:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->hasClearable()Z

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->toNotifs(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    return-void

    :cond_0
    invoke-virtual {v2}, Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;->refresh()V

    invoke-static {v1, v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->toSettings(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    return-void
.end method

.method private performCollapse()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 321
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_1

    .line 338
    :cond_0
    :goto_0
    return-void

    .line 324
    :cond_1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    .line 325
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setVisibility(I)V

    .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 327
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 328
    :goto_1
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 330
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    .line 333
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expanded:Z

    .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 336
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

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
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    .line 318
    :goto_0
    return-void

    .line 315
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expanded:Z

    .line 316
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->makeExpandedVisible()V

    .line 317
    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private performFling(IFZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 425
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animatingReveal:Z

    .line 427
    int-to-float v0, p1

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    .line 428
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    .line 430
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expanded:Z

    if-eqz v0, :cond_3

    .line 431
    if-nez p3, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingCollapseMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_0

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingExpandMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2

    .line 437
    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animAccel:F

    .line 438
    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    .line 439
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    .line 469
    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 470
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animLastTime:J

    .line 471
    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    .line 472
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    .line 473
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 475
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 476
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->stopTracking()V

    .line 477
    return-void

    .line 443
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animAccel:F

    .line 444
    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    .line 445
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    goto :goto_0

    .line 449
    :cond_3
    if-nez p3, :cond_4

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingExpandMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_4

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingCollapseMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_5

    .line 455
    :cond_4
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animAccel:F

    .line 456
    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    .line 457
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    goto :goto_0

    .line 462
    :cond_5
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animAccel:F

    .line 463
    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    .line 464
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    goto :goto_0
.end method

.method private prepareTracking(IZ)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 395
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 397
    :cond_0
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->tracking:Z

    .line 398
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    .line 399
    if-eqz p2, :cond_1

    .line 400
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animAccel:F

    .line 401
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flingExpandMinVelocityPx:F

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animVel:F

    .line 402
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    .line 403
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    .line 404
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    .line 405
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animatingReveal:Z

    .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 408
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 409
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animLastTime:J

    .line 410
    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    .line 411
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 413
    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->makeExpandedVisible()V

    .line 422
    :goto_0
    return-void

    .line 416
    :cond_1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    if-eqz v0, :cond_2

    .line 417
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 420
    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->viewDelta:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private resetQs()V
    .locals 4

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->nb:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->reset(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateCarrier()V

    :cond_0
    return-void
.end method

.method private scrim(I)V
    .locals 8

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    if-lez v0, :cond_5

    const/16 v2, -0x2710

    if-eq p1, v2, :cond_5

    const/16 v2, -0x2711

    if-ne p1, v2, :cond_0

    move p1, v0

    :cond_0
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    if-eqz v2, :cond_1

    if-gtz p1, :cond_2

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setBackgroundColor(I)V

    return-void

    :cond_2
    if-le p1, v0, :cond_3

    move p1, v0

    :cond_3
    int-to-float v2, p1

    int-to-float v3, v0

    div-float/2addr v2, v3

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    const v3, 0x3e4ccccd    # 0.2f

    sub-float/2addr v2, v3

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    if-gtz v4, :cond_4

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setBackgroundColor(I)V

    return-void

    :cond_4
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    mul-float/2addr v2, v2

    float-to-double v4, v2

    const-wide v6, 0x400921f9f01b866eL    # 3.14159

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v4

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    const-wide/high16 v6, 0x4066000000000000L    # 176.0

    mul-double/2addr v4, v6

    double-to-int v2, v4

    shl-int/lit8 v2, v2, 0x18

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setBackgroundColor(I)V

    :cond_5
    return-void
.end method

.method private stopTracking()V
    .locals 1

    .prologue
    .line 360
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->tracking:Z

    .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 363
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    .line 365
    :cond_0
    return-void
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
    .locals 3

    .prologue
    .line 539
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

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
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 546
    neg-float v0, v0

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    goto :goto_0
.end method

.method private updateClock()V
    .locals 10

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    if-eqz v1, :cond_0

    const-string v4, "HH:mm"

    goto :goto_0

    :cond_0
    const-string v4, "h:mm"

    :goto_0
    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/text/SpannableStringBuilder;

    invoke-direct {v5, v4}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    if-nez v1, :cond_1

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, " a"

    invoke-direct {v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v7, Landroid/text/style/RelativeSizeSpan;

    const v8, 0x3f333333    # 0.7f

    invoke-direct {v7, v8}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    const/16 v9, 0x21

    invoke-virtual {v5, v7, v6, v8, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_1
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clock:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateExpandedViewPos(I)V
    .locals 8

    const/16 v0, -0x2710

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/16 v0, -0x2711

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->jbFull()F

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->fullH:I

    if-gtz v0, :cond_2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->jbFull()F

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->fullH:I

    :cond_2
    const/16 v1, -0x2711

    if-ne p1, v1, :cond_3

    move p1, v0

    :cond_3
    if-gez p1, :cond_4

    const/4 p1, 0x0

    :cond_4
    if-le p1, v0, :cond_5

    move p1, v0

    :cond_5
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->trackingPosition:I

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    int-to-float v2, p1

    int-to-float v3, v0

    div-float/2addr v2, v3

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    const v3, 0x3e4ccccd    # 0.2f

    sub-float/2addr v2, v3

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    if-gtz v4, :cond_6

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setBackgroundColor(I)V

    invoke-static {v2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->scrim(I)V

    return-void

    :cond_6
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    mul-float/2addr v2, v2

    float-to-double v4, v2

    const-wide v6, 0x400921f9f01b866eL    # 3.14159

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v4

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    const-wide/high16 v6, 0x4066000000000000L    # 176.0

    mul-double/2addr v4, v6

    double-to-int v2, v4

    shl-int/lit8 v2, v2, 0x18

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->setBackgroundColor(I)V

    invoke-static {v2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->scrim(I)V

    return-void
.end method


# virtual methods
.method public attach()V
    .locals 6

    .prologue
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkCarrierUpd;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkCarrierUpd;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 238
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelW:I

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    const/16 v3, 0x7f0

    const/16 v4, 0x318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "IcsNotificationPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    return-void
.end method

.method public collapse()V
    .locals 1

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->collapse()V

    return-void
.end method

.method public detach()V
    .locals 2

    .prologue
    .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 257
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    .line 259
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->wm:Landroid/view/WindowManager;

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
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->expand()V

    return-void
.end method

.method public handleTouch(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flipCheck(Landroid/view/MotionEvent;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->onTouch(Landroid/view/MotionEvent;)V

    const/4 v0, 0x1

    return v0
.end method

.method public interceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/notification/TapOpen;->intercept(Ljava/lang/Object;Landroid/view/MotionEvent;)Z
    move-result v5
    if-eqz v5, :tap_go
    return v5
    :tap_go

    const/4 v4, 0x0

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->getPa()Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->isTracking()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flipCheck(Landroid/view/MotionEvent;)V

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->onTouch(Landroid/view/MotionEvent;)V

    :cond_0
    return v4

    :cond_1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    if-nez v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->statusBarH:I

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    if-ge v2, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->edgeBorder:I

    if-lt v1, v2, :cond_0

    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->panelW:I

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_0

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->flipCheck(Landroid/view/MotionEvent;)V

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkPanelAnim;->onTouch(Landroid/view/MotionEvent;)V

    return v4
.end method

.method public isOpen()Z
    .locals 1

    .prologue
    .line 264
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    return v0
.end method

.method public jbFull()F
    .locals 2

    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->displayH:I

    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->fullH:I

    int-to-float v0, v0

    return v0
.end method

.method public jbNotify(FFZ)V
    .locals 3

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->makeExpandedVisible()V

    :cond_0
    if-nez p3, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->performExpand()V

    return-void

    :cond_1
    if-nez p3, :cond_2

    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->expandedVisible:Z

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->performCollapse()V

    :cond_2
    return-void
.end method

.method public jbPress(Z)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handle:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/View;->setPressed(Z)V

    :cond_0
    return-void
.end method

.method public jbSet(F)V
    .locals 1

    float-to-int v0, p1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->updateExpandedViewPos(I)V

    return-void
.end method

.method public jbTrack(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->tracking:Z

    return-void
.end method

.method public onActionClicked(Landroid/service/notification/StatusBarNotification;Landroid/app/PendingIntent;)V
    .locals 1

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p2}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapse()V

    return-void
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
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapse()V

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

.method public onRowDismissed(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;)V
    .locals 1

    .prologue
    .line 665
    invoke-virtual {p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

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

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handleTouch(Landroid/view/MotionEvent;)Z

    const/4 v0, 0x1

    return v0
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
    .locals 14

    .prologue
    const/4 v9, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 587
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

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
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$6;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel$6;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;)V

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
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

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
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v7, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->removeView(Landroid/view/View;)V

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
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v1, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    .line 620
    if-nez v1, :cond_7

    .line 621
    new-instance v7, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v7, v1, p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow$Host;)V

    .line 622
    invoke-virtual {v7, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    .line 623
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v1, v11, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    iget-object v11, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    if-nez v6, :cond_6

    move v1, v4

    :goto_4
    invoke-virtual {v11, v7, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->addView(Landroid/view/View;I)V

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
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v1, v6}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 626
    :cond_7
    invoke-virtual {v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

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
    invoke-virtual {v1, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    goto :goto_5

    .line 636
    :cond_9
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 637
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v8

    if-nez v0, :cond_c

    move v0, v3

    :goto_7
    if-eq v5, v0, :cond_a

    .line 638
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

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
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 648
    if-eqz v2, :cond_b

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->animating:Z

    if-nez v0, :cond_b

    .line 649
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->collapse()V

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
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->clearButton:Landroid/widget/ImageView;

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

.method public updateCarrier()V
    .locals 8

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->carrier:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "phone"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    const-string v1, "No service"

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->pile:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/high16 v3, 0x42900000    # 72.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->dp(F)I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->handleH:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->scroll:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    const/4 v3, 0x1

    :cond_2
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationPanel;->qs:Lcom/techno/technoui/themes/keylimepie/quicksettings/KkQuickSettings;

    if-eqz v1, :qs_gone

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :qs_gone

    const/4 v3, 0x0

    :qs_gone
    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_3

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    const-wide/16 v6, 0x96

    invoke-virtual {v5, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    return-void
.end method
