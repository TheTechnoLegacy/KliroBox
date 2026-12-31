.class public Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;
.super Landroid/widget/FrameLayout;
.source "JbNotificationPanel.java"

# interfaces
.implements Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;
.implements Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;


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

.field private contentLL:Landroid/widget/LinearLayout;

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

.field private pa:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

.field private final panelH:I

.field private final panelW:I

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private final pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

.field private postCollapseCleanup:Ljava/lang/Runnable;

.field private qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

.field private final revealRunnable:Ljava/lang/Runnable;

.field private final rows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;",
            ">;"
        }
    .end annotation
.end field

.field private sb:Landroid/widget/ImageView;

.field private final scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

.field private final selfCollapseVelocityPx:F

.field private final selfExpandVelocityPx:F

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private side:Z

.field private final slider:Landroid/widget/FrameLayout;

.field private final statusBarH:I

.field private tab:Z

.field private tabBottom:I

.field private tabM:I

.field private tabMinH:I

.field private tabW:I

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

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

    const v0, 0x3dcccccd    # 0.1f

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapseMinDisplayFraction:F

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandMinDisplayFraction:F

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$1;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$2;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$2;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    invoke-static {p1}, Lcom/techno/technoui/themes/jellybean/navigationbar/JbNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->statusBarThicknessPx(Landroid/content/Context;)I

    move-result v4

    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v3, :cond_0

    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p1, v8}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v4

    sub-int/2addr v0, v4

    :goto_0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    iget v0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    sub-int v2, v0, v2

    if-eqz v3, :cond_1

    move v0, v1

    :goto_1
    sub-int v0, v2, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelH:I

    :goto_2
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelH:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    invoke-static {p1}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->on(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :tabp_phone

    invoke-static {p1}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->pw(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    invoke-static {p1}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->ph(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelH:I

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    goto :tabp_done

    :tabp_phone
    invoke-static {}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->phone()V

    :tabp_done
    const/high16 v0, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->edgeBorder:I

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->selfExpandVelocityPx:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->selfCollapseVelocityPx:F

    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingExpandMinVelocityPx:F

    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingCollapseMinVelocityPx:F

    const/high16 v0, 0x43480000    # 200.0f

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingGestureMaxXVelocityPx:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandAccelPx:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, v5

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapseAccelPx:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    neg-int v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->trackingPosition:I

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->setVisibility(I)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleH:I

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    const v2, 0x7f0200eb

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundResource(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->contentLL:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->carrier:Landroid/widget/TextView;

    const/4 v4, 0x1

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v4, -0x666667

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v5

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x50

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleH:I

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, 0x7f0200f1

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundResource(I)V

    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handle:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleH:I

    invoke-direct {v4, v7, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x50

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clock:Landroid/widget/TextView;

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

    invoke-direct {p0, v10}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->date:Landroid/widget/TextView;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLines(I)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const v6, -0x333334

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setAllCaps(Z)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0x10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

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

    invoke-direct {p0, v4}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v4

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const v5, 0x7f020076

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v5, 0x7f0200ef

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    new-instance v5, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$5;

    invoke-direct {v5, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$5;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v6, 0x7f020079

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v6, 0x7f0200ef

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    new-instance v6, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$4;

    invoke-direct {v6, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$4;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->sb:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v6, 0x7f020369

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v6, 0x7f0200ef

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    new-instance v6, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$4;

    invoke-direct {v6, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$4;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->nb:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;

    invoke-direct {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setVerticalFadingEdgeEnabled(Z)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v0, v8}, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setOverScrollMode(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    const/high16 v1, 0x428c0000    # 70.0f

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->setListener(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$Close;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$Close;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;-><init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabInit(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->v41(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :n41

    move-object v1, p0

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->nb:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handle:Landroid/view/View;

    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->carrier:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->contentLL:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    invoke-static/range {v0 .. v8}, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->fix(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Object;)V

    :n41
    return-void

    :cond_0
    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    goto/16 :goto_0

    :cond_1
    invoke-static {p1, v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v0

    goto/16 :goto_1

    :cond_2
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelH:I

    goto/16 :goto_2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->doAnimation()V

    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->doRevealAnimation()V

    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->openSettings()V

    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearAll()V

    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    return-object v0
.end method

.method private applySide()V
    .locals 8

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabW:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabM:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->side:Z

    const/16 v2, 0x33

    if-eqz v3, :cond_1

    const/16 v2, 0x35

    :cond_1
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->sb:Landroid/widget/ImageView;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->nb:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->contentLL:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    iget-object v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v6, v2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v6, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v7, v2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v7, v2}, Landroid/view/View;->setAlpha(F)V

    if-eqz v3, :cond_2

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v7}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->refresh()V

    return-void

    :cond_2
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private clearAll()V
    .locals 10

    .prologue
    const/4 v1, 0x0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildCount()I

    move-result v2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I

    move-result v3

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I

    move-result v0

    add-int v4, v3, v0

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    move v0, v1

    :goto_0
    if-ge v0, v2, :cond_1

    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v6, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    iget-object v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v7, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v7

    if-le v7, v3, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v7

    if-ge v7, v4, :cond_0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V

    :goto_1
    return-void

    :cond_2
    const/16 v2, 0x8c

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->setViewRemoval(Z)V

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$7;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$7;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    mul-int/lit8 v3, v0, 0x8

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$8;

    invoke-direct {v6, p0, v0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$8;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;Landroid/view/View;I)V

    int-to-long v8, v1

    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/16 v0, 0x32

    add-int/lit8 v2, v2, -0xa

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int v0, v1, v2

    move v1, v0

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$9;

    invoke-direct {v2, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$9;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    add-int/lit16 v1, v1, 0xe1

    int-to-long v4, v1

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1
.end method

.method private doAnimation()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->incrementAnim()V

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->performExpand()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->performCollapse()V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    iget-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private doRevealAnimation()V
    .locals 4

    .prologue
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleH:I

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    add-int/2addr v0, v1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animatingReveal:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->incrementAnim()V

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    iget-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private dp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private flipCheck(Landroid/view/MotionEvent;)V
    .locals 8

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->v41(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :f41

    return-void

    :f41

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->getExpandedHeight()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->okFlip:Z

    return-void

    :cond_2
    const/4 v1, 0x5

    if-ne v0, v1, :cond_7

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->okFlip:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    move v3, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    const/4 v1, 0x1

    :goto_0
    if-ge v1, v4, :cond_5

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    cmpl-float v6, v5, v2

    if-gez v6, :cond_3

    move v2, v5

    :cond_3
    cmpl-float v6, v5, v3

    if-lez v6, :cond_4

    move v3, v5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    sub-float/2addr v3, v2

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleH:I

    int-to-float v2, v2

    cmpl-float v3, v3, v2

    if-gez v3, :cond_7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->okFlip:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->getExpandedHeight()F

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->nb:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->refresh()V

    cmpg-float v0, v0, v2

    if-gez v0, :cond_6

    invoke-static {v3, v1, v4, v5, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbFlip;->immediate(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateCarrier()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postRefits()V

    return-void

    :cond_6
    invoke-static {v3, v1, v4, v5, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbFlip;->toSettings(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateCarrier()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postRefits()V

    :cond_7
    return-void
.end method

.method private getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pa:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    if-nez v0, :cond_0

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pa:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    :cond_0
    return-object v0
.end method

.method private hasClearable()Z
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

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

    check-cast v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    invoke-virtual {v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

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
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animLastTime:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animAccel:F

    mul-float v6, v4, v2

    add-float/2addr v3, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v5

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    add-float/2addr v3, v6

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animLastTime:J

    return-void
.end method

.method private makeExpandedVisible()V
    .locals 6

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->resetQs()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusIcons(Z)V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    :try_start_0
    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateClock()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    const-string v2, "EEEE"

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-direct {v3, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "MMMMd"

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-direct {v3, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->date:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, -0x2710

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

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

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->nb:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->hasClearable()Z

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/techno/technoui/themes/jellybean/notification/JbFlip;->toNotifs(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateCarrier()V

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbCarrierUpd;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbCarrierUpd;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postRefits()V

    return-void

    :cond_0
    invoke-virtual {v2}, Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;->refresh()V

    invoke-static {v1, v2, v3, v4, v5}, Lcom/techno/technoui/themes/jellybean/notification/JbFlip;->toSettings(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateCarrier()V

    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbCarrierUpd;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbCarrierUpd;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postRefits()V

    return-void
.end method

.method private outsideTap(Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v4, v2, v4

    if-ltz v4, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-gtz v4, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v4, v3, v4

    if-ltz v4, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v3, v4

    if-lez v4, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private performCollapse()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusIcons(Z)V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expanded:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private performExpand()V
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expanded:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->makeExpandedVisible()V

    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private performFling(IFZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animatingReveal:Z

    int-to-float v0, p1

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    iput p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expanded:Z

    if-eqz v0, :cond_3

    if-nez p3, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingCollapseMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_0

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingExpandMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animAccel:F

    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animLastTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->stopTracking()V

    return-void

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animAccel:F

    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    goto :goto_0

    :cond_3
    if-nez p3, :cond_4

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingExpandMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_4

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingCollapseMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_5

    :cond_4
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animAccel:F

    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animAccel:F

    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    goto :goto_0
.end method

.method private pickSide(I)V
    .locals 4

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    int-to-float v1, v0

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v2

    if-ge v1, v2, :cond_1

    move v1, v2

    :cond_1
    sub-int/2addr v0, v1

    const/4 v3, 0x0

    if-le p1, v0, :cond_2

    const/4 v3, 0x1

    :cond_2
    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->side:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->applySide()V

    return-void
.end method

.method private prepareTracking(IZ)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    :cond_0
    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tracking:Z

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_1

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animAccel:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flingExpandMinVelocityPx:F

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animVel:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animatingReveal:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animLastTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->makeExpandedVisible()V

    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->viewDelta:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private postRefits()V
    .locals 4

    const/4 v3, 0x0

    :loop
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbRefit;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbRefit;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    if-nez v3, :a1

    const-wide/16 v1, 0x96

    goto :go

    :a1
    const/4 v2, 0x1

    if-ne v3, v2, :a2

    const-wide/16 v1, 0x190

    goto :go

    :a2
    const-wide/16 v1, 0x258

    :go
    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v3, v3, 0x1

    const/4 v0, 0x3

    if-lt v3, v0, :loop

    return-void
.end method

.method private resetQs()V
    .locals 4

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->sb:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->nb:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbFlip;->reset(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateCarrier()V

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->hasClearable()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cl_a

    const/4 v2, 0x0

    :cl_a
    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->applySide()V

    return-void
.end method

.method private statusIcons(Z)V
    .locals 2

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->side:Z

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    :cond_1
    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->panelSide(I)V

    return-void
.end method

.method private stopTracking()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tracking:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private tabInit(Landroid/content/Context;)V
    .locals 6

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v1, 0x258

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    invoke-static {p1}, Lcom/techno/technoui/themes/jellybean/navigationbar/JbNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/high16 v2, 0x42000000    # 32.0f

    goto :goto_0

    :cond_1
    const/high16 v3, 0x43400000    # 192.0f

    :goto_0
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v2

    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabM:I

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v3

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabBottom:I

    const/16 v4, 0x2d0

    const/high16 v3, 0x43ef0000    # 478.0f

    if-lt v0, v4, :cond_2

    const/high16 v3, 0x44000000    # 512.0f

    :cond_2
    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    mul-int/lit8 v5, v2, 0x2

    sub-int/2addr v4, v5

    if-le v3, v4, :cond_3

    move v3, v4

    :cond_3
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabW:I

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    int-to-float v3, v3

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabMinH:I

    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    const v4, 0x7f02037c

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundResource(I)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->applySide()V

    return-void
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
    .locals 3

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    neg-float v0, v0

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    goto :goto_0
.end method

.method private updateClock()V
    .locals 10

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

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
    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clock:Landroid/widget/TextView;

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

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbFull()F

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->fullH:I

    if-gtz v0, :cond_2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbFull()F

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->fullH:I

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
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->trackingPosition:I

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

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

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->setBackgroundColor(I)V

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

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method public attach()V
    .locals 6

    .prologue
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbCarrierUpd;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbCarrierUpd;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    const/16 v3, 0x7f0

    const/16 v4, 0x318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    invoke-static {v1}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->px(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "IcsNotificationPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    const/4 v1, 0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public collapse()V
    .locals 1

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->collapse()V

    return-void
.end method

.method public detach()V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public expand()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->side:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->expand()V

    return-void
.end method

.method public handleTouch(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->outsideTap(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flipCheck(Landroid/view/MotionEvent;)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->onTouch(Landroid/view/MotionEvent;)V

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

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->isTracking()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flipCheck(Landroid/view/MotionEvent;)V

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->onTouch(Landroid/view/MotionEvent;)V

    :cond_0
    return v4

    :cond_1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-nez v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    if-ge v2, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->edgeBorder:I

    if-lt v1, v2, :cond_0

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_0

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pickSide(I)V

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->flipCheck(Landroid/view/MotionEvent;)V

    invoke-virtual {v0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->onTouch(Landroid/view/MotionEvent;)V

    return v4
.end method

.method public isOpen()Z
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    return v0
.end method

.method public jbFull()F
    .locals 5

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->contentLL:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    int-to-float v0, v0

    return v0

    :cond_0
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->panelW:I

    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-eqz v3, :cond_1

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabW:I

    :cond_1
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/view/View;->measure(II)V

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    iget v2, v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->mNumRows:I

    invoke-virtual {v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->getForcedHeight()I

    move-result v1

    sub-int/2addr v2, v1

    add-int/2addr v0, v2

    const/high16 v1, 0x42000000    # 32.0f

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v1

    add-int/2addr v0, v1

    const/high16 v1, 0x0

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v1

    if-ge v0, v1, :cond_2

    move v0, v1

    :cond_2
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tab:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->side:Z

    if-nez v1, :cond_3

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabMinH:I

    if-ge v0, v1, :cond_3

    move v0, v1

    :cond_3
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tabBottom:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->statusBarH:I

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_6

    move v0, v1

    goto :goto_0

    :cond_4
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    :cond_5
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->displayH:I

    if-le v0, v1, :cond_6

    move v0, v1

    :cond_6
    :goto_0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->fullH:I

    int-to-float v0, v0

    return v0
.end method

.method public jbNotify(FFZ)V
    .locals 3

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->makeExpandedVisible()V

    :cond_0
    if-nez p3, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->performExpand()V

    return-void

    :cond_1
    if-nez p3, :cond_2

    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->performCollapse()V

    :cond_2
    return-void
.end method

.method public jbPress(Z)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handle:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/View;->setPressed(Z)V

    :cond_0
    return-void
.end method

.method public jbRefit()V
    .locals 3

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->expandedVisible:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->getPa()Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->idle()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->getExpandedHeight()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbFull()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->refit(F)V

    :cond_0
    return-void
.end method

.method public jbSet(F)V
    .locals 1

    float-to-int v0, p1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->updateExpandedViewPos(I)V

    return-void
.end method

.method public jbTrack(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->tracking:Z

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
    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V

    return-void
.end method

.method public onRowClicked(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .prologue
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget v0, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V

    :cond_1
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onRowDismissed(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;)V
    .locals 1

    .prologue
    invoke-virtual {p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleTouch(Landroid/view/MotionEvent;)Z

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

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    move v2, v3

    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_0
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$6;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$6;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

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

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v7, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->removeView(Landroid/view/View;)V

    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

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

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v11

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v1, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    if-nez v1, :cond_7

    new-instance v7, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v7, v1, p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;)V

    invoke-virtual {v7, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v1, v11, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v11, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    if-nez v6, :cond_6

    move v1, v4

    :goto_4
    invoke-virtual {v11, v7, v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->addView(Landroid/view/View;I)V

    move-object v1, v7

    :cond_5
    :goto_5
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v3

    :goto_6
    move-object v6, v1

    move v5, v0

    goto :goto_3

    :cond_6
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v1, v6}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_7
    invoke-virtual {v1}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object v6

    if-eqz v6, :cond_8

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v6

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v12

    cmp-long v6, v6, v12

    if-eqz v6, :cond_5

    :cond_8
    invoke-virtual {v1, v0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    goto :goto_5

    :cond_9
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v8

    if-nez v0, :cond_c

    move v0, v3

    :goto_7
    if-eq v5, v0, :cond_a

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    const-string v6, "alpha"

    new-array v3, v3, [F

    if-eqz v5, :cond_d

    move v0, v8

    :goto_8
    aput v0, v3, v4

    invoke-static {v1, v6, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v6, 0xfa

    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    :cond_a
    :goto_9
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setEnabled(Z)V

    if-eqz v2, :cond_b

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->animating:Z

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->collapse()V

    :cond_b
    return-void

    :cond_c
    move v0, v4

    goto :goto_7

    :cond_d
    move v0, v9

    goto :goto_8

    :cond_e
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->clearButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_e2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_e2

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

    invoke-virtual {p0}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->jbRefit()V

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->carrier:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    :try_start_0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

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

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/high16 v3, 0x42900000    # 72.0f

    invoke-direct {p0, v3}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->dp(F)I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleH:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->scroll:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    const/4 v3, 0x1

    :cond_2
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->qs:Lcom/techno/technoui/themes/jellybean/quicksettings/JbQuickSettings;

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
