.class public Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;
.super Landroid/widget/LinearLayout;
.source "JbNavigationBar.java"


# static fields
# The attached nav bar, so KkNotificationPanel can push its scrim alpha here.
.field private static cur:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;


# instance fields
.field private backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

.field private backRes:I

# ARGB of the notification-panel scrim drawn behind the keys (0 = none)
.field private scrimColor:I


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton$Interceptor;)V
    .locals 12

    .prologue
    .line 24
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->setWillNotDraw(Z)V

    .line 25
    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v3

    .line 26
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v11, v0, Landroid/util/DisplayMetrics;->density:F

    .line 28
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->setClipChildren(Z)V

    .line 29
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->setClipToPadding(Z)V

    .line 30
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/techno/technoui/themes/common/systembar/SysBar;->bg(Landroid/view/View;Landroid/content/Context;Z)V

    const-string v0, "navTint"

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 31
    if-eqz v3, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->setOrientation(I)V

    .line 33
    if-eqz v3, :cond_2

    const v1, 0x7f0201bb

    .line 34
    :goto_1
    if-eqz v3, :cond_3

    const v0, 0x7f0201c0

    move v10, v0

    .line 35
    :goto_2
    if-eqz v3, :cond_4

    const v0, 0x7f0201c8

    move v9, v0

    .line 36
    :goto_3
    if-eqz v3, :cond_5

    const v2, 0x7f0201be

    .line 38
    :goto_4
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backRes:I

    .line 44
    if-nez v3, :cond_6

    .line 46
    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->outerDp(Landroid/content/Context;)F

    move-result v0

    mul-float/2addr v0, v11

    float-to-int v0, v0

    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->tabW(Landroid/content/Context;)F

    move-result v3

    const/4 v4, 0x0

    invoke-static {p1, v0, v3, v4}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 47
    const/4 v3, 0x1

    invoke-static {p1, v11}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->btnW(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    .line 48
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 49
    const/4 v0, 0x0

    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->midW(Landroid/content/Context;)F

    move-result v1

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v3}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 50
    const/4 v3, 0x2

    invoke-static {p1, v11}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->btnW(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p1

    move v1, v10

    invoke-static/range {v0 .. v5}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 51
    const/4 v0, 0x0

    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->midW(Landroid/content/Context;)F

    move-result v1

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v3}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 52
    const/4 v3, 0x3

    invoke-static {p1, v11}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->btnW(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p1

    move v1, v9

    invoke-static/range {v0 .. v5}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 53
    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->outerDp(Landroid/content/Context;)F

    move-result v0

    mul-float/2addr v0, v11

    float-to-int v0, v0

    invoke-static {p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->tabW(Landroid/content/Context;)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 66
    :goto_5
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->swapKeys(Landroid/content/Context;)V

    const/4 v0, 0x0

    move v1, v0

    :goto_6
    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_7

    .line 67
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 68
    instance-of v2, v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    if-eqz v2, :cond_0

    check-cast v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;->setInterceptor(Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton$Interceptor;)V

    .line 66
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    .line 31
    :cond_1
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 33
    :cond_2
    const v1, 0x7f0201b7

    goto/16 :goto_1

    .line 34
    :cond_3
    const v0, 0x7f0201bf

    move v10, v0

    goto/16 :goto_2

    .line 35
    :cond_4
    const v0, 0x7f0201c7

    move v9, v0

    goto/16 :goto_3

    .line 36
    :cond_5
    const v2, 0x7f0201bd

    goto/16 :goto_4

    .line 56
    :cond_6
    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr v0, v11

    float-to-int v0, v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {p1, v0, v3, v4}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 57
    const/4 v6, 0x3

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float/2addr v0, v11

    float-to-int v7, v0

    const/4 v8, 0x1

    move-object v3, p1

    move v4, v9

    move v5, v2

    invoke-static/range {v3 .. v8}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 58
    const/4 v0, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    invoke-static {p1, v0, v3, v4}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 59
    const/4 v6, 0x2

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float/2addr v0, v11

    float-to-int v7, v0

    const/4 v8, 0x1

    move-object v3, p1

    move v4, v10

    move v5, v2

    invoke-static/range {v3 .. v8}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 60
    const/4 v0, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    invoke-static {p1, v0, v3, v4}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 61
    const/4 v3, 0x1

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float/2addr v0, v11

    float-to-int v4, v0

    const/4 v5, 0x1

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    .line 63
    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr v0, v11

    float-to-int v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;)V

    goto/16 :goto_5

    .line 70
    :cond_7
    return-void
.end method

.method static btnW(Landroid/content/Context;F)I
    .locals 6

    invoke-static {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float/2addr v0, p1

    float-to-int v0, v0

    return v0

    :cond_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v1

    const/high16 v2, 0x43000000    # 128.0f

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    const/high16 v2, 0x43220000    # 162.0f

    :cond_1
    mul-float/2addr v2, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v4, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr v0, p1

    sub-float/2addr v4, v0

    const/high16 v0, 0x40400000    # 3.0f

    div-float/2addr v4, v0

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v0, v2

    return v0
.end method

.method public static isLandscape(Landroid/content/Context;)Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 96
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 97
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 98
    if-eq v0, v1, :cond_0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    :cond_0
    move v0, v1

    .line 99
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v3, 0x258

    if-ge v0, v3, :cond_2

    move v0, v1

    :goto_1
    return v0

    :cond_1
    move v0, v2

    .line 98
    goto :goto_0

    :cond_2
    move v0, v2

    .line 99
    goto :goto_1
.end method

.method static isTab(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v1, 0x258

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static key(Landroid/accessibilityservice/AccessibilityService;IIIIZ)Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;
    .locals 4

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 74
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;-><init>(Landroid/accessibilityservice/AccessibilityService;III)V

    .line 75
    if-eqz p5, :cond_0

    .line 76
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, p4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 75
    :goto_0
    invoke-virtual {v1, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    return-object v1

    .line 77
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_0
.end method

.method static midW(Landroid/content/Context;)F
    .locals 2

    invoke-static {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    :cond_0
    return v1
.end method

.method static outerDp(Landroid/content/Context;)F
    .locals 2

    invoke-static {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, 0x42200000    # 40.0f

    if-eqz v0, :cond_0

    const/high16 v1, 0x42480000    # 50.0f

    :cond_0
    return v1
.end method

.method private static spacer(Landroid/content/Context;IFZ)Landroid/view/View;
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 82
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 83
    if-eqz p3, :cond_0

    .line 84
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 83
    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    return-object v1

    .line 85
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_0
.end method

.method private swapKeys(Landroid/content/Context;)V
    .locals 8

    invoke-static {p1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavSwap(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->indexOfChild(Landroid/view/View;)I

    move-result v1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v1

    if-eq v1, v2, :cond_1

    if-lt v1, v2, :cond_0

    move v3, v1

    move v1, v2

    move v2, v3

    :cond_0
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {p0, v2}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->removeViewAt(I)V

    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->removeViewAt(I)V

    invoke-virtual {p0, v4, v1, v6}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v3, v2, v5}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method static tabW(Landroid/content/Context;)F
    .locals 2

    invoke-static {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_0
    return v1
.end method

.method public static scrim(I)V
    .locals 2

    # Called by KkNotificationPanel with the same ARGB it uses for its own scrim.
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->cur:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;

    if-eqz v0, :cond_0

    iget v1, v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->scrimColor:I

    if-eq v1, p0, :cond_0

    iput p0, v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->scrimColor:I

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .prologue
    const/4 v5, -0x1

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 104
    invoke-static {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isLandscape(Landroid/content/Context;)Z

    move-result v6

    .line 105
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    .line 106
    if-eqz v6, :cond_0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v1

    .line 107
    :goto_0
    if-eqz v6, :cond_1

    move v2, v5

    :goto_1
    const/16 v3, 0x7f0

    const v4, 0x1000328

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 114
    if-eqz v6, :cond_2

    const/4 v1, 0x5

    :goto_2
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 115
    const-string v1, "IcsNavigationBar"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 116
    invoke-static {p0, v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navInset(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;)V

    return-object v0

    :cond_0
    move v1, v5

    .line 106
    goto :goto_0

    .line 107
    :cond_1
    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I

    move-result v2

    goto :goto_1

    .line 114
    :cond_2
    const/16 v1, 0x50

    goto :goto_2
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    # Real KitKat: the notification panel's scrim also covers the navigation bar
    # area, and the keys are drawn above it. Draw the scrim here, after this
    # view's own background but before the children (the keys), so only the
    # bar background is dimmed and the buttons stay undimmed.
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->scrimColor:I

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    sput-object p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->cur:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    invoke-static {p0}, Lcom/techno/technoui/themes/common/assist/AssistHost;->detached(Landroid/widget/LinearLayout;)V

    sget-object v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->cur:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->cur:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;

    :cond_0
    return-void
.end method

.method public setImeVisible(Z)V
    .locals 2

    .prologue
    .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    if-nez v0, :cond_0

    .line 92
    :goto_0
    return-void

    .line 91
    :cond_0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backButton:Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isImeArrowEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0201b8

    :goto_1
    invoke-virtual {v1, v0}, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkKeyButton;->setImageResource(I)V

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->backRes:I

    goto :goto_1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/assist/AssistHost;->intercept(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    :cond_0
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/techno/technoui/themes/common/assist/AssistHost;->touch(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    :cond_0
    return v0
.end method
