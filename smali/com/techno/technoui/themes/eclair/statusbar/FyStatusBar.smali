.class public Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
.super Landroid/widget/FrameLayout;
.source "FyStatusBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;
  }
.end annotation

.field private final battery:Landroid/view/View;

.field private final date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;

.field private final density:F

.field private downY:F

.field private fired:Z

.field private final iconSize:I

.field private final icons:Landroid/widget/LinearLayout;

.field private final notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;

.field private final policy:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;

.field private pullDownListener:Ljava/lang/Runnable;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final ticker:Landroid/widget/LinearLayout;

.field private final tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;

.field private final tickerTexts:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private ticking:Z

.field private touchListener:Landroid/view/View$OnTouchListener;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 15
  .prologue
  .line 61
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 53
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerTexts:Ljava/util/HashMap;
  .line 62
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->density:F
  .line 65
    const/16 v0, 25
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v0
    invoke-static { p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->heightPx(Landroid/content/Context;)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
  .line 66
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->sidePaddingPx(Landroid/content/Context;)I
    move-result v11
  .line 67
    const-string v0, "sb_statusbar_background"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->setBackgroundResource(I)V
  .line 69
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->icons:Landroid/widget/LinearLayout;
  .line 70
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    const/4 v1, 6
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v1
    add-int/2addr v1, v11
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->setPadding(IIII)V
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->setGravity(I)V
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->icons:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0
    const/4 v4, -1
    const/high16 v5, 0x3f800000
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 74
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 75
    const/4 v0, 0
    const/4 v2, 0
    const/4 v3, 6
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v3
    add-int/2addr v3, v11
    const/4 v4, 0
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 76
    const/16 v0, 16
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->icons:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->icons:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -1
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 80
    const/16 v0, 8
    new-array v9, v0, [Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 81
    const/4 v0, 0
  :L0
    array-length v2, v9
    if-ge v0, v2, :L1
  .line 82
    new-instance v2, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    invoke-direct { v2, p1, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;-><init>(Landroid/content/Context;I)V
    aput-object v2, v9, v0
  .line 83
    aget-object v2, v9, v0
    iget-object v2, v2, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 81
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 86
    invoke-static { p1 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "classic_era"
    const-string v3, "20"
  .line 87
    invoke-interface { v0, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 88
    const-string v2, "20"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 4
  :L2
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v12
  .line 89
    new-instance v10, Landroid/widget/TextView;
    invoke-direct { v10, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 90
    const/high16 v0, 0x41800000
    invoke-virtual { v10, v0 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 91
    const/high16 v0, 0xff000000
    invoke-virtual { v10, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 92
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v10, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 93
    const/16 v0, 19
    invoke-virtual { v10, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 94
    const/4 v0, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-virtual { v10, v12, v0, v2, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 95
    const/4 v0, 1
    invoke-virtual { v10, v0 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 96
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -2
    const/4 v3, -1
    invoke-direct { v0, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v10, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 97
    const/4 v0, 6
    aget-object v0, v9, v0
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->battery:Landroid/view/View;
  .line 98
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    const/4 v1, 0
    aget-object v2, v9, v1
    const/4 v1, 1
    aget-object v3, v9, v1
    const/4 v1, 2
    aget-object v4, v9, v1
    const/4 v1, 3
    aget-object v5, v9, v1
    const/4 v1, 4
    aget-object v6, v9, v1
    const/4 v1, 5
    aget-object v7, v9, v1
    const/4 v1, 6
    aget-object v8, v9, v1
    const/4 v1, 7
    aget-object v9, v9, v1
    move-object v1, p1
    invoke-direct/range { v0 .. v10 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Landroid/widget/TextView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->policy:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
  .line 101
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    const/4 v1, 6
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v1
    add-int/2addr v1, v11
    const/4 v2, 0
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v11, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setAnimationCacheEnabled(Z)V
  .line 104
    new-instance v0, Landroid/widget/ImageSwitcher;
    invoke-direct { v0, p1 }, Landroid/widget/ImageSwitcher;-><init>(Landroid/content/Context;)V
  .line 105
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerImage(Landroid/content/Context;)Landroid/widget/ImageView;
    move-result-object v1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    iget v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    const/16 v5, 16
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ImageSwitcher;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 106
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerImage(Landroid/content/Context;)Landroid/widget/ImageView;
    move-result-object v1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    iget v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    iget v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    const/16 v5, 16
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ImageSwitcher;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 107
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -2
    const/4 v3, -1
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 108
    const/16 v2, 8
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 109
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 110
    new-instance v1, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;
    invoke-direct { v1, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;-><init>(Landroid/content/Context;)V
  .line 111
    const/4 v2, 0
    const/4 v3, 2
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v3
    const/16 v4, 10
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->dp(I)I
    move-result v4
    const/4 v5, 0
    invoke-virtual { v1, v2, v3, v4, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->setPadding(IIII)V
  .line 112
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerLine(Landroid/content/Context;)Landroid/widget/TextView;
    move-result-object v2
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, -2
    invoke-direct { v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 113
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerLine(Landroid/content/Context;)Landroid/widget/TextView;
    move-result-object v2
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, -2
    invoke-direct { v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 114
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0
    const/4 v5, -2
    const/high16 v6, 0x3f800000
    invoke-direct { v3, v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v2, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 115
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    const/16 v3, 8
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 116
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, -1
    invoke-direct { v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 118
    new-instance v2, Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-direct { v2, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
  .line 119
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setSingleLine(Z)V
  .line 120
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    const/high16 v3, 0x41800000
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setTextSize(F)V
  .line 121
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 122
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    const/16 v3, 19
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setGravity(I)V
  .line 123
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    const/high16 v3, 0xff000000
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setTextColor(I)V
  .line 124
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    const-string v3, "sb_statusbar_background"
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->res(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setBackgroundResource(I)V
  .line 125
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    add-int v3, v12, v11
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v2, v3, v4, v12, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setPadding(IIII)V
  .line 126
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    const/4 v3, 4
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setVisibility(I)V
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -2
    const/4 v5, -1
    invoke-direct { v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 129
    new-instance v2, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;
    invoke-direct { v2, p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Landroid/widget/ImageSwitcher;Lcom/techno/technoui/themes/eclair/statusbar/TickerView;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
  .line 130
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    iput-object v2, v1, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->ticker:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
  .line 132
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushUpIn()Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageSwitcher;->setInAnimation(Landroid/view/animation/Animation;)V
  .line 133
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushUpOut()Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageSwitcher;->setOutAnimation(Landroid/view/animation/Animation;)V
  .line 134
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushUpIn()Landroid/view/animation/Animation;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->setInAnimation(Landroid/view/animation/Animation;)V
  .line 135
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushUpOut()Landroid/view/animation/Animation;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->setOutAnimation(Landroid/view/animation/Animation;)V
  .line 138
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;-><init>(Landroid/content/Context;I)V
  .line 139
    const-string v1, "sb_stat_notify_more"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 140
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    iput-object v0, v1, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->moreIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->addView(Landroid/view/View;)V
  .line 143
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 144
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle;->install(Landroid/view/View;)V
  .line 145
    invoke-static { p0 }, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->statusBar(Landroid/widget/FrameLayout;)V
  .line 146
    return-void
  :L3
  .line 88
    const/4 v0, 6
    goto/16 :L2
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Z)Z
  .registers 2
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticking:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->icons:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method static synthetic access$1000()Landroid/view/animation/Animation;
  .registers 1
  .prologue
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fadeIn()Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$1100()Landroid/view/animation/Animation;
  .registers 1
  .prologue
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fadeOut()Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticker:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method static synthetic access$300()Landroid/view/animation/Animation;
  .registers 1
  .prologue
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushUpIn()Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$400()Landroid/view/animation/Animation;
  .registers 1
  .prologue
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushUpOut()Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Z
  .registers 2
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->expanded()Z
    move-result v0
    return v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;ZLandroid/view/animation/Animation;)V
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->setDateViewVisibility(ZLandroid/view/animation/Animation;)V
    return-void
.end method

.method static synthetic access$700()Landroid/view/animation/Animation;
  .registers 1
  .prologue
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushDownIn()Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$800()Landroid/view/animation/Animation;
  .registers 1
  .prologue
  .line 41
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pushDownOut()Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickingDone(Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private dp(I)I
  .registers 4
  .prologue
  .line 153
    int-to-float v0, p1
    iget v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method private expanded()Z
  .registers 3
  .prologue
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->getVisibility()I
    move-result v0
    const/4 v1, 4
    if-ne v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private static fadeIn()Landroid/view/animation/Animation;
  .registers 4
  .prologue
  .line 361
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 362
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 363
    const-wide/16 v2, 500
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/AlphaAnimation;->setDuration(J)V
  .line 364
    return-object v0
.end method

.method private static fadeOut()Landroid/view/animation/Animation;
  .registers 4
  .prologue
  .line 368
    new-instance v0, Landroid/view/animation/AlphaAnimation;
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 369
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 370
    const-wide/16 v2, 400
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/AlphaAnimation;->setDuration(J)V
  .line 371
    return-object v0
.end method

.method private getDateSize(Landroid/view/ViewGroup;II)I
  .registers 8
  .prologue
  .line 232
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
  .line 233
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 234
    invoke-virtual { p1, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 235
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v3
    add-int/2addr v3, p3
  .line 236
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v0
    add-int/2addr v0, p3
  .line 237
    if-lt p2, v3, :L2
    if-gt p2, v0, :L2
  :L1
  .line 241
    return v0
  :L2
  .line 233
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 241
    const/4 v0, -1
    goto :L1
.end method

.method private getViewOffset(Landroid/view/View;)I
  .registers 4
  .prologue
  .line 222
    const/4 v0, 0
    move v1, v0
  :L0
  .line 223
    if-eq p1, p0, :L1
  .line 224
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    add-int/2addr v1, v0
  .line 225
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 226
    check-cast v0, Landroid/view/View;
    move-object p1, v0
  .line 227
    goto :L0
  :L1
  .line 228
    return v1
.end method

.method public static heightPx(Landroid/content/Context;)I
  .registers 2
  .prologue
  .line 172
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->statusBarThicknessPx(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

.method private notificationIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Exception; { :L0 .. :L5 } :L6
  .registers 7
  .prologue
    const/4 v0, 0
  :L0
  .line 379
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
  .line 380
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0
    invoke-virtual { v1, v3, v4 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v3
  .line 382
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 23
    if-lt v1, v4, :L7
    invoke-virtual { v2 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v1
    if-eqz v1, :L7
  .line 383
    invoke-virtual { v2 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v1
    invoke-virtual { v1, v3 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  :L1
  .line 385
    if-nez v1, :L2
    iget v4, v2, Landroid/app/Notification;->icon:I
    if-eqz v4, :L2
  .line 386
    invoke-virtual { v3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    iget v3, v2, Landroid/app/Notification;->icon:I
    invoke-virtual { v1, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  :L2
  .line 388
    if-nez v1, :L4
  :L3
  .line 396
    return-object v0
  :L4
  .line 391
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 392
    const v3, -12566464
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v1, v3, v4 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 393
    iget v2, v2, Landroid/app/Notification;->iconLevel:I
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
  :L5
    move-object v0, v1
  .line 394
    goto :L3
  :L6
  .line 395
    move-exception v1
    goto :L3
  :L7
    move-object v1, v0
    goto :L1
.end method

.method private static push(FFFF)Landroid/view/animation/Animation;
  .registers 16
  .prologue
    const-wide/16 v10, 500
    const/4 v5, 2
    const/4 v1, 0
    const/4 v2, 0
  .line 333
    new-instance v9, Landroid/view/animation/AnimationSet;
    const/4 v0, 1
    invoke-direct { v9, v0 }, Landroid/view/animation/AnimationSet;-><init>(Z)V
  .line 334
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    move v3, v1
    move v4, v2
    move v6, p0
    move v7, v5
    move v8, p1
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
  .line 336
    invoke-virtual { v0, v10, v11 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
  .line 337
    new-instance v1, Landroid/view/animation/AlphaAnimation;
    invoke-direct { v1, p2, p3 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 338
    invoke-virtual { v1, v10, v11 }, Landroid/view/animation/AlphaAnimation;->setDuration(J)V
  .line 339
    invoke-virtual { v9, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 340
    invoke-virtual { v9, v1 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 341
    return-object v9
.end method

.method private static pushDownIn()Landroid/view/animation/Animation;
  .registers 3
  .prologue
    const/4 v2, 0
  .line 353
    const/high16 v0, 0xbf800000
    const/high16 v1, 0x3f800000
    invoke-static { v0, v2, v2, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->push(FFFF)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private static pushDownOut()Landroid/view/animation/Animation;
  .registers 2
  .prologue
    const/high16 v1, 0x3f800000
    const/4 v0, 0
  .line 357
    invoke-static { v0, v1, v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->push(FFFF)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private static pushUpIn()Landroid/view/animation/Animation;
  .registers 2
  .prologue
    const/high16 v1, 0x3f800000
    const/4 v0, 0
  .line 345
    invoke-static { v1, v0, v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->push(FFFF)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private static pushUpOut()Landroid/view/animation/Animation;
  .registers 3
  .prologue
    const/4 v2, 0
  .line 349
    const/high16 v0, 0xbf800000
    const/high16 v1, 0x3f800000
    invoke-static { v2, v0, v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->push(FFFF)Landroid/view/animation/Animation;
    move-result-object v0
    return-object v0
.end method

.method private res(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 149
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private setDateViewVisibility(ZLandroid/view/animation/Animation;)V
  .registers 5
  .prologue
  .line 258
    if-nez p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getVisibility()I
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 264
    return-void
  :L1
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setUpdates(Z)V
  .line 262
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    if-eqz p1, :L3
    const/4 v0, 0
  :L2
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->setVisibility(I)V
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L0
  :L3
  .line 262
    const/4 v0, 4
    goto :L2
.end method

.method private styleNotificationImage(Landroid/widget/ImageView;)V
  .registers 3
  .prologue
    const/high16 v0, 0x3f400000
  .line 401
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setScaleX(F)V
  .line 402
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setScaleY(F)V
  .line 403
    return-void
.end method

.method private tickerImage(Landroid/content/Context;)Landroid/widget/ImageView;
  .registers 4
  .prologue
  .line 157
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 158
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 159
    return-object v0
.end method

.method private tickerLine(Landroid/content/Context;)Landroid/widget/TextView;
  .registers 4
  .prologue
  .line 163
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 164
    const/high16 v1, 0x41600000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 165
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 166
    const/high16 v1, 0xff000000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 167
    invoke-static { v0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 168
    return-object v0
.end method

.method private tickingDone(Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
  .registers 3
  .prologue
  .line 313
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$1;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)V
    invoke-virtual { p1, v0 }, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V
  .line 327
    return-object p1
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
    const/4 v1, -1
  .line 176
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    invoke-static { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->heightPx(Landroid/content/Context;)I
    move-result v2
    const/16 v3, 2032
    const/16 v4, 808
    move v5, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 177
    const/16 v1, 48
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 178
    const-string v1, "IcsStatusBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 179
    return-object v0
.end method

.method public haltTicker()V
  .registers 2
  .prologue
  .line 471
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->halt()V
  .line 472
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .prologue
  .line 184
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->policy:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->start()V
  .line 186
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->cancel()V
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->policy:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->stop()V
  .line 192
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 193
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 11
  .prologue
  .line 199
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getRight()I
    move-result v1
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getViewOffset(Landroid/view/View;)I
    move-result v2
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getDateSize(Landroid/view/ViewGroup;II)I
    move-result v0
  .line 202
    if-gez v0, :L0
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->icons:Landroid/widget/LinearLayout;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 204
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getViewOffset(Landroid/view/View;)I
    move-result v2
  .line 205
    if-ge v1, v2, :L2
    move v0, v1
  :L0
  .line 214
    sub-int v1, p4, p2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
  .line 215
    if-le v0, v1, :L1
    move v0, v1
  :L1
  .line 218
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getLeft()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getTop()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->date:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->getBottom()I
    move-result v4
    invoke-virtual { v1, v2, v3, v0, v4 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->layout(IIII)V
  .line 219
    return-void
  :L2
  .line 208
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getDateSize(Landroid/view/ViewGroup;II)I
    move-result v0
  .line 209
    if-gez v0, :L0
  .line 210
    sub-int v0, p4, p2
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v3, 1
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->touchListener:Landroid/view/View$OnTouchListener;
    if-eqz v0, :L1
  .line 487
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->touchListener:Landroid/view/View$OnTouchListener;
    invoke-interface { v0, p0, p1 }, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  :L0
  .line 501
    return v3
  :L1
  .line 490
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L2
  .line 491
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->downY:F
  .line 492
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fired:Z
    goto :L0
  :L2
  .line 493
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fired:Z
    if-nez v0, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->downY:F
    sub-float/2addr v0, v1
    const/high16 v1, 0x41800000
    iget v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->density:F
    mul-float/2addr v1, v2
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 494
    iput-boolean v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fired:Z
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pullDownListener:Ljava/lang/Runnable;
    if-eqz v0, :L3
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pullDownListener:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
  :L3
  .line 498
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    goto :L0
.end method

.method public removeTickerEntry(Landroid/service/notification/StatusBarNotification;)V
  .registers 4
  .prologue
  .line 466
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerTexts:Ljava/util/HashMap;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->removeEntry(Ljava/lang/String;)V
  .line 468
    return-void
.end method

.method public setExpanded(Z)V
  .registers 4
  .prologue
  .line 247
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    if-eqz p1, :L3
    const/4 v0, 4
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->setVisibility(I)V
  .line 248
    if-nez p1, :L1
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fadeIn()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->startAnimation(Landroid/view/animation/Animation;)V
  :L1
  .line 251
    if-eqz p1, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->ticking:Z
    if-eqz v0, :L4
  :L2
  .line 255
    return-void
  :L3
  .line 247
    const/4 v0, 0
    goto :L0
  :L4
  .line 254
    if-eqz p1, :L6
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fadeIn()Landroid/view/animation/Animation;
    move-result-object v0
  :L5
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->setDateViewVisibility(ZLandroid/view/animation/Animation;)V
    goto :L2
  :L6
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->fadeOut()Landroid/view/animation/Animation;
    move-result-object v0
    goto :L5
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 11
  .prologue
    const/4 v1, 1
  :L0
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->getChildCount()I
    move-result v0
    if-le v0, v1, :L1
  .line 408
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->removeViewAt(I)V
    goto :L0
  :L1
  .line 410
    if-nez p1, :L3
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerTexts:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  :L2
  .line 442
    return-void
  :L3
  .line 414
    invoke-virtual { p1 }, [Landroid/service/notification/StatusBarNotification;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/service/notification/StatusBarNotification;
  .line 415
    new-instance v1, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$2;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)V
    invoke-static { v0, v1 }, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V
  .line 428
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 429
    array-length v3, v0
    const/4 v1, 0
  :L4
    if-ge v1, v3, :L7
    aget-object v4, v0, v1
  .line 430
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 431
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v5
  .line 432
    if-nez v5, :L6
  :L5
  .line 429
    add-int/lit8 v1, v1, 1
    goto :L4
  :L6
  .line 435
    new-instance v6, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v7, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->service:Landroid/accessibilityservice/AccessibilityService;
    iget v8, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    invoke-direct { v6, v7, v8 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;-><init>(Landroid/content/Context;I)V
  .line 436
    invoke-virtual { v6, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 437
    iget-object v5, v6, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->styleNotificationImage(Landroid/widget/ImageView;)V
  .line 438
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v4
    iget v4, v4, Landroid/app/Notification;->number:I
    invoke-virtual { v6, v4 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->update(I)V
  .line 439
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcons:Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;
    iget-object v5, v6, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v4, v5 }, Lcom/techno/technoui/themes/eclair/statusbar/IconMerger;->addView(Landroid/view/View;)V
    goto :L5
  :L7
  .line 441
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerTexts:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0, v2 }, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z
    goto :L2
.end method

.method public setPullDownListener(Ljava/lang/Runnable;)V
  .registers 2
  .prologue
  .line 477
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->pullDownListener:Ljava/lang/Runnable;
  .line 478
    return-void
.end method

.method public setTouchListener(Landroid/view/View$OnTouchListener;)V
  .registers 2
  .prologue
  .line 481
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->touchListener:Landroid/view/View$OnTouchListener;
  .line 482
    return-void
.end method

.method public tick(Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 445
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-object v0, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
  .line 446
    return-void
.end method

.method public tick(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
  .registers 6
  .prologue
  .line 450
    if-eqz p2, :L0
    invoke-interface { p2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->getWindowToken()Landroid/os/IBinder;
    move-result-object v0
    if-nez v0, :L1
  :L0
  .line 463
    return-void
  :L1
  .line 453
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerTexts:Ljava/util/HashMap;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v1
    invoke-interface { p2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 454
    invoke-interface { p2 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 457
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->notificationIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 458
    if-eqz v0, :L0
  .line 460
    new-instance v1, Landroid/graphics/drawable/InsetDrawable;
    iget v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->iconSize:I
    div-int/lit8 v2, v2, 8
    invoke-direct { v1, v0, v2 }, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->tickerQueue:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2, v1, p2 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->addEntry(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
    goto :L0
.end method
