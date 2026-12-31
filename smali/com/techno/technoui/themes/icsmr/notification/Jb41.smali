.class public Lcom/techno/technoui/themes/icsmr/notification/Jb41;
.super Ljava/lang/Object;
.source "Jb41.java"

.field final static CLEAR:I = 2130838513

.field final static HEADER_BG:I = 2130838515

.field final static ROTATE:I = 2130838514

.field final static SETTINGS:I = 2130838512

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
  .registers 3
  .prologue
  .line 21
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public static fix(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Object;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L3
  .registers 18
  :L0
  .prologue
  .line 35
    invoke-virtual { p2 }, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
  .line 36
    invoke-virtual { p3 }, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
  .line 37
    const/4 v3, 0
    invoke-virtual { v1, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 39
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 40
    const v3, 2130838515
    invoke-virtual { v1, v3 }, Landroid/view/ViewGroup;->setBackgroundResource(I)V
  .line 42
    const/16 v3, 8
    invoke-virtual { p4, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 43
    const v3, 2130838512
    invoke-virtual { p3, v3 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 44
    const/4 v3, 0
    invoke-virtual { p3, v3 }, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 45
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p3, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 46
    new-instance v3, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;
    invoke-direct { v3, p0, p1 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;-><init>(Landroid/content/Context;Landroid/view/View;)V
    invoke-virtual { p3, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 59
    invoke-virtual { p3 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 60
    const/high16 v4, 0x42400000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 61
    const/high16 v4, 0x42400000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 62
    invoke-virtual { p3, v3 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 63
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 64
    const/high16 v4, 0x42400000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 65
    const/high16 v4, 0x42400000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 66
    invoke-virtual { v2, v3 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 68
    const v3, 2130838513
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 69
    const/4 v3, 0
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 70
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 71
    invoke-virtual { p2 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 72
    const/high16 v4, 0x42400000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 73
    const/high16 v4, 0x42400000
    invoke-static { p0, v4 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 74
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 76
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 77
    const v4, 2130838514
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 78
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 79
    const/4 v4, 1
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 80
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 0x42000000
    invoke-static { p0, v5 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 0x42000000
    invoke-static { p0, v6 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-direct { v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 81
    const/high16 v5, 0x41000000
    invoke-static { p0, v5 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 0x41000000
    invoke-static { p0, v6 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 0x41000000
    invoke-static { p0, v7 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 0x41000000
    invoke-static { p0, v8 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 82
    const/16 v5, 16
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 83
    invoke-static { p0 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->locked(Landroid/content/Context;)Z
    move-result v5
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setSelected(Z)V
  .line 84
    new-instance v5, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;
    move-object/from16 v0, p8
    invoke-direct { v5, v0, v3, p0 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;-><init>(Ljava/lang/Object;Landroid/widget/ImageView;Landroid/content/Context;)V
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 98
    const/4 v5, 1
    invoke-virtual { v1, v3, v5, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 99
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 100
    const/4 v4, 2
    invoke-virtual { v1, v2, v4 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
  .line 101
    new-instance v2, Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;
    invoke-direct { v2, v3, p0 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41$3;-><init>(Landroid/widget/ImageView;Landroid/content/Context;)V
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
  .line 110
    invoke-virtual { p5 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 111
    const/high16 v2, 0x42100000
    invoke-static { p0, v2 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 112
    invoke-virtual { p5, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 113
    invoke-virtual { p6 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 114
    instance-of v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v1, :L1
  .line 115
    move-object v0, v2
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
    move-object v1, v0
    const/high16 v3, 0x42100000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 116
    invoke-virtual { p6, v2 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 118
    invoke-virtual/range { p7 .. p7 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 119
    instance-of v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v1, :L2
  .line 120
    move-object v0, v2
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
    move-object v1, v0
    const/high16 v3, 0x42000000
    invoke-static { p0, v3 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 121
    move-object/from16 v0, p7
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 125
    return-void
  :L3
  .line 123
    move-exception v1
    goto :L2
.end method

.method static locked(Landroid/content/Context;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 26
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    const-string v3, "accelerometer_rotation"
    const/4 v4, 1
    invoke-static { v2, v3, v4 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L1
    move-result v2
    if-nez v2, :L3
  :L2
  .line 28
    return v0
  :L3
    move v0, v1
  .line 26
    goto :L2
  :L4
  .line 27
    move-exception v0
    move v0, v1
  .line 28
    goto :L2
.end method
