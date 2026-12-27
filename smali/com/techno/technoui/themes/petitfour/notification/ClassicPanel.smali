.class public final Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;
.super Ljava/lang/Object;
.source "ClassicPanel.java"

.field private static bar:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference",
      "<",
      "Landroid/widget/FrameLayout;",
      ">;"
    }
  .end annotation
.end field

.field private static date:Landroid/widget/TextView;

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 21
    return-void
.end method

.method public static apply(Landroid/widget/LinearLayout;)V
  .registers 11
  .prologue
    const/4 v9, 1
    const/high16 v8, 0xff000000
    const/high16 v2, 0x40400000
    const/4 v4, 0
  .line 28
    invoke-virtual { p0 }, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v6
  .line 29
    invoke-static { v6 }, Lcom/techno/technoui/themes/common/ClassicEra;->is10(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 61
    return-void
  :L1
  .line 32
    invoke-virtual { v6 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v7, v0, Landroid/util/DisplayMetrics;->density:F
  .line 33
    invoke-virtual { p0, v4 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
  .line 34
    const-string v1, "e10_status_bar_divider_shadow"
    invoke-static { v6, v1 }, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->drawable(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
  .line 35
    mul-float v1, v2, v7
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    mul-float/2addr v2, v7
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    const/high16 v3, 0x40a00000
    mul-float/2addr v3, v7
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    invoke-virtual { v0, v4, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 36
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/LinearLayout;
  .line 37
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-virtual { v1, v4, v4, v4, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 38
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    move v3, v4
  :L2
  .line 39
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    if-ge v3, v2, :L5
  .line 40
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 41
    const/high16 v5, 0x41900000
    invoke-virtual { v2, v5 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 42
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v2, v5 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 43
    invoke-virtual { v2, v8 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 44
    if-nez v3, :L4
    move v5, v4
  :L3
    invoke-virtual { v2, v4, v4, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 39
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L2
  :L4
  .line 44
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v5
    goto :L3
  :L5
  .line 46
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 47
    const-string v1, "e10_btn_default"
    invoke-static { v6, v1 }, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->drawable(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 48
    const/high16 v1, 0x41600000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 49
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 50
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 51
    invoke-virtual { v0 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 52
    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 53
    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 54
    invoke-virtual { p0, v9 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  :L6
  .line 55
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v4, v1, :L0
  .line 56
    invoke-virtual { v0, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 57
    instance-of v2, v1, Landroid/widget/ImageView;
    if-eqz v2, :L7
  .line 58
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/view/View;->setVisibility(I)V
  :L7
  .line 55
    add-int/lit8 v4, v4, 1
    goto :L6
.end method

.method public static clearable(Landroid/widget/TextView;Z)V
  .registers 3
  .prologue
  .line 86
    invoke-virtual { p0 }, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/ClassicEra;->is10(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
  .line 87
    if-eqz p1, :L2
    const/4 v0, 0
  :L0
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 89
    return-void
  :L2
  .line 87
    const/4 v0, 4
    goto :L0
.end method

.method private static drawable(Landroid/content/Context;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 24
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static expanded(Z)V
  .registers 8
  .prologue
    const/4 v3, 0
    const/high16 v6, 0x40c00000
    const/4 v1, 0
  .line 98
    sget-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->bar:Ljava/lang/ref/WeakReference;
    if-nez v0, :L2
    move-object v2, v3
  :L0
  .line 99
    if-eqz v2, :L1
    invoke-virtual { v2 }, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/ClassicEra;->is10(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L3
  :L1
  .line 122
    return-void
  :L2
  .line 98
    sget-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->bar:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    move-object v2, v0
    goto :L0
  :L3
  .line 102
    invoke-virtual { v2 }, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;
    move-result-object v4
  .line 103
    invoke-virtual { v2, v1 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 104
    sget-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    if-eqz v0, :L4
  .line 105
    sget-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
  .line 106
    sput-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
  :L4
  .line 108
    if-eqz p0, :L6
    const/4 v0, 4
  :L5
    invoke-virtual { v5, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 109
    if-eqz p0, :L1
  .line 112
    invoke-virtual { v4 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 113
    new-instance v3, Landroid/widget/TextView;
    invoke-direct { v3, v4 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    sput-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
  .line 114
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    invoke-static { v4 }, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v4
    new-instance v5, Ljava/util/Date;
    invoke-direct { v5 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v4, v5 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 115
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    const/high16 v4, 0x41800000
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 116
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 117
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    const/high16 v4, 0xff000000
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 118
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    const/4 v4, 1
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 119
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    const/16 v4, 16
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setGravity(I)V
  .line 120
    sget-object v3, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    mul-float v4, v6, v0
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    mul-float/2addr v0, v6
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-virtual { v3, v4, v1, v0, v1 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 121
    sget-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -2
    const/4 v4, -1
    invoke-direct { v1, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L1
  :L6
    move v0, v1
  .line 108
    goto :L5
.end method

.method public static res(Landroid/content/Context;I)I
  .registers 4
  .prologue
  .line 72
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/ClassicEra;->is10(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 73
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v0
  .line 74
    const-string v1, "fy_status_bar_close_on"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 75
    const-string v0, "e10_status_bar_close_on"
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->drawable(Landroid/content/Context;Ljava/lang/String;)I
    move-result p1
  :L0
  .line 81
    return p1
  :L1
  .line 77
    const-string v1, "fy_status_bar_tile"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 78
    const-string v0, "e10_status_bar_background"
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->drawable(Landroid/content/Context;Ljava/lang/String;)I
    move-result p1
    goto :L0
.end method

.method public static statusBar(Landroid/widget/FrameLayout;)V
  .registers 2
  .prologue
  .line 92
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->date:Landroid/widget/TextView;
  .line 93
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/techno/technoui/themes/petitfour/notification/ClassicPanel;->bar:Ljava/lang/ref/WeakReference;
  .line 94
    return-void
.end method

.method public static title(Landroid/widget/TextView;)V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 64
    invoke-virtual { p0 }, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/ClassicEra;->is10(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 65
    const v0, -7829368
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 66
    const/high16 v0, 0x40a00000
    invoke-virtual { p0 }, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-virtual { p0, v0, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  :L0
  .line 68
    return-void
.end method
