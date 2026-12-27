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
  .registers 16
  .prologue
    const/16 v2, 360
    const/high16 v12, 0x3f800000
    const/4 v11, 0
    const/4 v10, -1
    const/4 v9, 0
  .line 74
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 75
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 76
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->hook:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
  .line 77
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v1, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I
  .line 79
    if-lt v1, v2, :L2
    const/high16 v0, 0x42a00000
  :L0
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
  .line 80
    const/16 v0, 400
    if-lt v1, v0, :L3
    const/high16 v0, 0x42480000
  :L1
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v7
  .line 81
    const/high16 v0, 0xff000000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->setBackgroundColor(I)V
  .line 82
    new-instance v8, Landroid/widget/LinearLayout;
    invoke-direct { v8, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 83
    invoke-virtual { v8, v11 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 84
    invoke-virtual { v8, v11 }, Landroid/widget/LinearLayout;->setClipChildren(Z)V
  .line 85
    invoke-virtual { v8, v11 }, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
  .line 86
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    const/4 v3, 1
    const-string v4, "ic_sysbar_back"
    const-string v5, "ic_sysbar_back_ime"
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  .line 87
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    const/4 v3, 2
    const-string v4, "ic_sysbar_home"
    const/4 v5, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->home:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  .line 88
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    const/4 v3, 3
    const-string v4, "ic_sysbar_recent"
    const/4 v5, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->recent:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
  .line 89
    invoke-static { p1, v7, v9 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IF)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v10, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v8, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 91
    invoke-static { p1, v11, v12 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IF)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->home:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v10, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v8, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 93
    invoke-static { p1, v11, v12 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IF)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->recent:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v10, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v8, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 95
    invoke-static { p1, v7, v9 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->spacer(Landroid/content/Context;IF)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 96
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v10, v10 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v8, v0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 97
    return-void
  :L2
  .line 79
    const/high16 v0, 0x428c0000
    goto/16 :L0
  :L3
  .line 80
    if-lt v1, v2, :L4
    const/high16 v0, 0x42200000
    goto/16 :L1
  :L4
    const/high16 v0, 0x42100000
    goto/16 :L1
.end method

.method private static spacer(Landroid/content/Context;IF)Landroid/view/View;
  .registers 6
  .prologue
  .line 100
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 101
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { v1, p1, v2, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 102
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 103
    return-object v0
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
  .line 111
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -1
    const/high16 v2, 0x42400000
    invoke-static { p0, v2 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 112
    const/16 v1, 80
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 113
    const-string v1, "L51NavigationBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 114
    return-object v0
.end method

.method public setImeVisible(Z)V
  .registers 3
  .prologue
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar;->back:Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Key;->setIme(Z)V
  .line 108
    return-void
.end method
