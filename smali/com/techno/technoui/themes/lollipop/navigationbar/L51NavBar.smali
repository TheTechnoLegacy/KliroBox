.class public Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;
.super Landroid/widget/FrameLayout;
.source "L51NavBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;,
    Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  }
.end annotation

.field final back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;

.field final home:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;

.field final hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;

.field final recent:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;)V
  .registers 13
  .prologue
  .line 77
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 78
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 79
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
  .line 80
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v1, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
  .line 82
    const/16 v0, 360
    if-lt v1, v0, :L8
    const/high16 v0, 0x42a00000
  :L0
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
  .line 83
    const/16 v0, 400
    if-lt v1, v0, :L9
    const/high16 v0, 0x42480000
  :L1
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v7
  .line 84
    const/high16 v0, 0xff000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->setBackgroundColor(I)V
  .line 85
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isLandscape(Landroid/content/Context;)Z
    move-result v8
  .line 86
    new-instance v9, Landroid/widget/LinearLayout;
    invoke-direct { v9, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 87
    if-eqz v8, :L11
    const/4 v0, 1
  :L2
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 88
    const/4 v0, 0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->setClipChildren(Z)V
  .line 89
    const/4 v0, 0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
  .line 90
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    const/4 v3, 1
    if-eqz v8, :L12
    const-string v4, "ic_sysbar_back_land"
  :L3
    const-string v5, "ic_sysbar_back_ime"
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  .line 91
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    const/4 v3, 2
    if-eqz v8, :L13
    const-string v4, "ic_sysbar_home_land"
  :L4
    const/4 v5, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->home:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  .line 92
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    const/4 v3, 3
    if-eqz v8, :L14
    const-string v4, "ic_sysbar_recent_land"
  :L5
    const/4 v5, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->recent:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  .line 94
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavSwap(Landroid/content/Context;)Z
    move-result v0
  .line 95
    if-eq v8, v0, :L15
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->recent:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  :L6
  .line 96
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    if-ne v0, v1, :L16
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->recent:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  :L7
  .line 97
    const/4 v2, 0
    invoke-static { p1, v7, v2, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 98
    invoke-static { v6, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->keyParams(IZ)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v9, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 99
    const/4 v0, 0
    const/high16 v2, 0x3f800000
    invoke-static { p1, v0, v2, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->home:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    invoke-static { v6, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->keyParams(IZ)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v9, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 101
    const/4 v0, 0
    const/high16 v2, 0x3f800000
    invoke-static { p1, v0, v2, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 102
    invoke-static { v6, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->keyParams(IZ)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v9, v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 103
    const/4 v0, 0
    invoke-static { p1, v7, v0, v8 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IFZ)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 104
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -1
    invoke-direct { v0, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v9, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 105
    return-void
  :L8
  .line 82
    const/high16 v0, 0x428c0000
    goto/16 :L0
  :L9
  .line 83
    const/16 v0, 360
    if-lt v1, v0, :L10
    const/high16 v0, 0x42200000
    goto/16 :L1
  :L10
    const/high16 v0, 0x42100000
    goto/16 :L1
  :L11
  .line 87
    const/4 v0, 0
    goto/16 :L2
  :L12
  .line 90
    const-string v4, "ic_sysbar_back"
    goto/16 :L3
  :L13
  .line 91
    const-string v4, "ic_sysbar_home"
    goto/16 :L4
  :L14
  .line 92
    const-string v4, "ic_sysbar_recent"
    goto :L5
  :L15
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    goto :L6
  :L16
  .line 96
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    goto :L7
.end method

.method private static keyParams(IZ)Landroid/widget/LinearLayout$LayoutParams;
  .registers 5
  .prologue
    const/4 v2, -1
    const/4 v1, 0
  .line 108
    if-eqz p1, :L1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v2, p0, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  :L0
    return-object v0
  :L1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, p0, v2, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    goto :L0
.end method

.method private static spacer(Landroid/content/Context;IFZ)Landroid/view/View;
  .registers 7
  .prologue
    const/4 v2, -1
  .line 112
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 113
    if-eqz p3, :L1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v2, p1, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  :L0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 115
    const/4 v0, 4
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 116
    return-object v1
  :L1
  .line 114
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, p1, v2, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    goto :L0
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
  .registers 8
  .prologue
    const/4 v2, -1
  .line 124
    invoke-static { p0 }, Lcom/techno/technoui/themes/keylimepie/navigationbar/KkNavigationBar;->isLandscape(Landroid/content/Context;)Z
    move-result v6
  .line 125
    invoke-static { p0, v6 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
    move-result v3
  .line 126
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    if-eqz v6, :L3
    move v1, v3
  :L0
    if-eqz v6, :L4
  :L1
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 128
    if-eqz v6, :L5
    const/4 v1, 5
  :L2
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 129
    const-string v1, "L51NavigationBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 130
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navInset(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;)V
  .line 131
    return-object v0
  :L3
    move v1, v2
  .line 126
    goto :L0
  :L4
    move v2, v3
    goto :L1
  :L5
  .line 128
    const/16 v1, 80
    goto :L2
.end method

.method public setImeVisible(Z)V
  .registers 4
  .prologue
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    if-eqz p1, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isImeArrowEnabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setIme(Z)V
  .line 121
    return-void
  :L1
  .line 120
    const/4 v0, 0
    goto :L0
.end method
