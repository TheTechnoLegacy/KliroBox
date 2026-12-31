.class public Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;
.super Landroid/widget/FrameLayout;
.source "JbNotificationPanel.java"

# interfaces
.implements Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;
.implements Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout$Listener;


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

.field private final handleH:I

.field private final handler:Landroid/os/Handler;

.field private final panelH:I

.field private final panelW:I

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private final pile:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;

.field private postCollapseCleanup:Ljava/lang/Runnable;

.field private qs:Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;

.field private final revealRunnable:Ljava/lang/Runnable;

.field private final rows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;",
            ">;"
        }
    .end annotation
.end field

.field private final scroll:Landroid/widget/ScrollView;

.field private final selfCollapseVelocityPx:F

.field private final selfExpandVelocityPx:F

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final slider:Landroid/widget/FrameLayout;

.field private final statusBarH:I

.field private tracking:Z

.field private trackingPosition:I

.field private ui:Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;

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

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->rows:Ljava/util/HashMap;

    const v0, 0x3dcccccd    # 0.1f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapseMinDisplayFraction:F

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandMinDisplayFraction:F

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$1;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$1;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    new-instance v0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$2;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$2;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->density:F

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    invoke-static {p1}, Lcom/techno/technoui/themes/eclair/navigationbar/FyNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    invoke-static {p1}, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->heightPx(Landroid/content/Context;)I

    move-result v4

    iput v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v3, :cond_0

    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p1, v8}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v4

    sub-int/2addr v0, v4

    :goto_0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelW:I

    iget v0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    sub-int v2, v0, v2

    if-eqz v3, :cond_1

    move v0, v1

    :goto_1
    sub-int v0, v2, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    :goto_2
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    const/high16 v0, 0x40a00000    # 5.0f

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->density:F

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->edgeBorder:I

    const/high16 v0, 0x44fa0000    # 2000.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->selfExpandVelocityPx:F

    const/high16 v0, 0x44fa0000    # 2000.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->selfCollapseVelocityPx:F

    const/high16 v0, 0x43480000    # 200.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingExpandMinVelocityPx:F

    const/high16 v0, 0x43480000    # 200.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingCollapseMinVelocityPx:F

    const/high16 v0, 0x43160000    # 150.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingGestureMaxXVelocityPx:F

    const/high16 v0, 0x44fa0000    # 2000.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandAccelPx:F

    const/high16 v0, 0x44fa0000    # 2000.0f

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapseAccelPx:F

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    neg-int v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackingPosition:I

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->setVisibility(I)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f020373

    invoke-static {p1, v2}, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->res(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handleH:I

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v3, 0x7f020375

    invoke-static {p1, v3}, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->res(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v3, 0x7f020373

    invoke-static {p1, v3}, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->res(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v3, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$3;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$3;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handleH:I

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;

    invoke-direct {v2, p1}, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->ui:Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->clock:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->date:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->clearButton:Landroid/widget/ImageView;

    iget-object v3, v2, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;->scroll:Landroid/widget/ScrollView;

    iput-object v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v3, v2, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;->clear:Landroid/widget/TextView;

    new-instance v4, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$5;

    invoke-direct {v4, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$5;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;

    const/high16 v3, 0x428c0000    # 70.0f

    iget v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->density:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v0, p1, v3}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->pile:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;

    invoke-virtual {v0, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;->setListener(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout$Listener;)V

    new-instance v0, Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;

    new-instance v1, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$Close;

    invoke-direct {v1, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$Close;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V

    invoke-direct {v0, p1, v1}, Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;-><init>(Landroid/accessibilityservice/AccessibilityService;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->qs:Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v3, v2, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0}, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V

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

    iput v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelW:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    goto/16 :goto_2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->doAnimation()V

    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->doRevealAnimation()V

    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->openSettings()V

    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->clearAll()V

    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->pile:Lcom/techno/technoui/themes/eclair/notification/FyNotificationRowLayout;

    return-object v0
.end method

.method private clearAll()V
    .locals 0

    invoke-static {}, Lcom/techno/technoui/UiNotificationListener;->cancelAll()V

    invoke-virtual {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapse()V

    return-void
.end method

.method private doAnimation()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->incrementAnim()V

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->performExpand()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->performCollapse()V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    iget-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private doRevealAnimation()V
    .locals 4

    .prologue
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handleH:I

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    add-int/2addr v0, v1

    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animatingReveal:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->incrementAnim()V

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    int-to-float v2, v0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    iget-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private dp(F)I
    .locals 1

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private incrementAnim()V
    .locals 7

    .prologue
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animLastTime:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    iget v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    iget v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    iget v5, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animAccel:F

    mul-float v6, v4, v2

    add-float/2addr v3, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v5

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    add-float/2addr v3, v6

    iput v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animLastTime:J

    return-void
.end method

.method private makeExpandedVisible()V
    .locals 3

    .prologue
    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->resetQs()V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    invoke-static {v0}, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->expanded(Z)V

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateClock()V

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateCarrier()V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->date:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "EEEMMMd"

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    invoke-direct {v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/16 v0, -0x2710

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private openSettings()V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->qs:Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->scroll:Landroid/widget/ScrollView;

    if-nez v1, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;->refresh()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/16 v1, 0x8

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private performCollapse()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    invoke-static {v2}, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->expanded(Z)V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    invoke-direct {p0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->postCollapseCleanup:Ljava/lang/Runnable;

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private performExpand()V
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->makeExpandedVisible()V

    const/16 v0, -0x2711

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private performFling(IFZ)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animatingReveal:Z

    int-to-float v0, p1

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    iput p2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-eqz v0, :cond_3

    if-nez p3, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingCollapseMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_0

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    add-int/lit8 v1, v1, -0x19

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingExpandMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2

    :cond_0
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animAccel:F

    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animLastTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->stopTracking()V

    return-void

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animAccel:F

    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    goto :goto_0

    :cond_3
    if-nez p3, :cond_4

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingExpandMinVelocityPx:F

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_4

    int-to-float v0, p1

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingCollapseMinVelocityPx:F

    neg-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_5

    :cond_4
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animAccel:F

    cmpg-float v0, p2, v3

    if-gez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapseAccelPx:F

    neg-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animAccel:F

    cmpl-float v0, p2, v3

    if-lez v0, :cond_1

    iput v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    goto :goto_0
.end method

.method private prepareTracking(IZ)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    :cond_0
    iput-boolean v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->tracking:Z

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_1

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandAccelPx:F

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animAccel:F

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingExpandMinVelocityPx:F

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animVel:F

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    int-to-float v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    iput-boolean v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    iput-boolean v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animatingReveal:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animLastTime:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    iput-boolean v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->curAnimationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->makeExpandedVisible()V

    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->viewDelta:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_0
.end method

.method private resetQs()V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->qs:Lcom/techno/technoui/themes/eclair/quicksettings/FyQuickSettings;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private stopTracking()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->tracking:Z

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
    .locals 3

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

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

    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    neg-float v0, v0

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    goto :goto_0
.end method

.method private updateCarrier()V
    .locals 4

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->ui:Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;->plmn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v3, "phone"

    invoke-virtual {v2, v3}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "No service"

    :cond_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private updateClock()V
    .locals 10

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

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
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->clock:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateExpandedViewPos(I)V
    .locals 3

    .prologue
    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    if-nez v2, :cond_0

    neg-int v0, v0

    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackingPosition:I

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    :goto_0
    return-void

    :cond_0
    const/16 v2, -0x2711

    if-ne p1, v2, :cond_1

    move v0, v1

    :goto_1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackingPosition:I

    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->slider:Landroid/widget/FrameLayout;

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    goto :goto_0

    :cond_1
    const/16 v2, -0x2710

    if-ne p1, v2, :cond_2

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackingPosition:I

    goto :goto_1

    :cond_2
    if-gt p1, v0, :cond_3

    :goto_2
    sub-int/2addr v0, v1

    sub-int v0, p1, v0

    goto :goto_1

    :cond_3
    move p1, v0

    goto :goto_2
.end method


# virtual methods
.method public attach()V
    .locals 6

    .prologue
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelW:I

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    const/16 v3, 0x7f0

    const/16 v4, 0x318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "IcsNotificationPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public collapse()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animating:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animY:F

    float-to-int v0, v0

    :goto_1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->prepareTracking(IZ)V

    iget v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->selfCollapseVelocityPx:F

    neg-float v1, v1

    invoke-direct {p0, v0, v1, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->performFling(IFZ)V

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method

.method public detach()V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->revealRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->wm:Landroid/view/WindowManager;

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
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, v1, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->prepareTracking(IZ)V

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->selfExpandVelocityPx:F

    invoke-direct {p0, v1, v0, v2}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->performFling(IFZ)V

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

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    iget v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->statusBarH:I

    mul-int/lit8 v4, v3, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    float-to-int v5, v5

    if-nez v2, :cond_5

    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-nez v2, :cond_3

    sub-int v2, v3, v5

    iput v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->viewDelta:I

    :goto_0
    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-nez v2, :cond_0

    if-lt v5, v4, :cond_1

    :cond_0
    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->displayH:I

    sub-int/2addr v2, v4

    if-le v5, v2, :cond_2

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    iget v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->edgeBorder:I

    if-lt v2, v3, :cond_2

    iget v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelW:I

    iget v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->edgeBorder:I

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expanded:Z

    if-nez v2, :cond_4

    :goto_1
    invoke-direct {p0, v5, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->prepareTracking(IZ)V

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackMovement(Landroid/view/MotionEvent;)V

    :cond_2
    :goto_2
    return v1

    :cond_3
    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackingPosition:I

    iget v3, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->panelH:I

    add-int/2addr v2, v3

    sub-int/2addr v2, v5

    iput v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->viewDelta:I

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_1

    :cond_5
    iget-boolean v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->tracking:Z

    if-eqz v4, :cond_2

    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->trackMovement(Landroid/view/MotionEvent;)V

    iget v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->handleH:I

    add-int/2addr v3, v4

    const/4 v4, 0x2

    if-ne v2, v4, :cond_7

    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animatingReveal:Z

    if-eqz v0, :cond_6

    if-lt v5, v3, :cond_2

    :cond_6
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->animatingReveal:Z

    iget v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->viewDelta:I

    add-int/2addr v0, v5

    invoke-direct {p0, v0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->updateExpandedViewPos(I)V

    goto :goto_2

    :cond_7
    if-eq v2, v0, :cond_8

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    :cond_8
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    cmpg-float v2, v3, v6

    if-gez v2, :cond_b

    :goto_3
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    cmpg-float v4, v2, v6

    if-gez v4, :cond_9

    neg-float v2, v2

    :cond_9
    iget v4, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingGestureMaxXVelocityPx:F

    cmpl-float v4, v2, v4

    if-lez v4, :cond_a

    iget v2, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->flingGestureMaxXVelocityPx:F

    :cond_a
    float-to-double v6, v3

    float-to-double v2, v2

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    if-eqz v0, :cond_c

    neg-float v0, v2

    :goto_4
    invoke-static {p1, v0}, Lcom/techno/technoui/themes/common/notification/FastSwipe;->adjust(Landroid/view/MotionEvent;F)F

    move-result v0
    invoke-direct {p0, v5, v0, v1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->performFling(IFZ)V

    goto :goto_2

    :cond_b
    move v0, v1

    goto :goto_3

    :cond_c
    move v0, v2

    goto :goto_4
.end method

.method public isOpen()Z
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->expandedVisible:Z

    return v0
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
    invoke-virtual {p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->collapse()V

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

.method public onRowDismissed(Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;)V
    .locals 1

    .prologue
    invoke-virtual {p1}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
    .locals 12

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_0
    new-instance v0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$6;

    invoke-direct {v0, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel$6;-><init>(Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->ui:Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;

    iget-object v4, v0, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;->list:Lcom/techno/technoui/themes/eclair/notification/FyList;

    iget-object v5, v4, Lcom/techno/technoui/themes/eclair/notification/FyList;->ongoing:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v11, v4, Lcom/techno/technoui/themes/eclair/notification/FyList;->latest:Landroid/widget/LinearLayout;

    invoke-virtual {v11}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v6, 0x0

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v7}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;

    if-nez v9, :cond_5

    new-instance v9, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v9, v0, p0}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow$Host;)V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->rows:Ljava/util/HashMap;

    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-virtual {v9, v7}, Lcom/techno/technoui/themes/eclair/notification/FyNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V

    invoke-virtual {v7}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v10

    iget v10, v10, Landroid/app/Notification;->flags:I

    and-int/lit8 v10, v10, 0x2

    if-eqz v10, :cond_6

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    :cond_6
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_3
    invoke-virtual {v7}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v6, 0x1

    goto :goto_2

    :cond_7
    invoke-virtual {v4}, Lcom/techno/technoui/themes/eclair/notification/FyList;->refresh()V

    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/notification/FyNotificationPanel;->ui:Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;

    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/notification/FyExpandedUi;->clear:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    invoke-static {v0, v6}, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->clearable(Landroid/widget/TextView;Z)V

    return-void
.end method
