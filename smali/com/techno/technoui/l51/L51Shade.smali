.class public Lcom/techno/technoui/l51/L51Shade;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/l51/L51Qs$Closer;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/l51/L51Shade$DismissButton;
  }
.end annotation

.field added:Z

.field final ampm:Landroid/widget/TextView;

.field anim:Landroid/animation/ValueAnimator;

.field final avatarBox:Landroid/widget/FrameLayout;

.field final bat:Lcom/techno/technoui/l51/L51Battery;

.field final batLevel:Landroid/widget/TextView;

.field final cardHost:Lcom/techno/technoui/l51/L51Card$Host;

.field final date:Landroid/widget/TextView;

.field final dateC:Landroid/widget/TextView;

.field final dismissAll:Landroid/view/View;

.field downY:F

.field final empty:Landroid/widget/TextView;

.field final header:Landroid/widget/RelativeLayout;

.field final known:Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field lastY:F

.field list:[Landroid/service/notification/StatusBarNotification;

.field open:Z

.field final panel:Landroid/widget/LinearLayout;

.field panelH:I

.field progress:F

.field final qs:Lcom/techno/technoui/l51/L51Qs;

.field qsAnim:Landroid/animation/ValueAnimator;

.field final qsBox:Landroid/widget/FrameLayout;

.field qsExpanded:Z

.field qsH:I

.field qsT:F

.field final scrim:Landroid/view/View;

.field final scroll:Landroid/widget/ScrollView;

.field final settingsBtn:Landroid/widget/ImageView;

.field final sig:Lcom/techno/technoui/l51/L51Signal;

.field final stack:Landroid/widget/LinearLayout;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field final sysSuper:Landroid/widget/LinearLayout;

.field sysSuperLp:Landroid/widget/RelativeLayout$LayoutParams;

.field final time:Landroid/widget/TextView;

.field vtr:Landroid/view/VelocityTracker;

.field final wm:Landroid/view/WindowManager;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 14
  .prologue
    const/4 v11, 2
    const/4 v10, 1
    const/4 v9, -1
    const/4 v8, 0
    const/4 v7, -2
  .line 73
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 70
    new-array v0, v8, [Landroid/service/notification/StatusBarNotification;
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->list:[Landroid/service/notification/StatusBarNotification;
  .line 278
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->known:Ljava/util/HashSet;
  .line 324
    new-instance v0, Lcom/techno/technoui/l51/L51Shade$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Shade$4;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->cardHost:Lcom/techno/technoui/l51/L51Card$Host;
  .line 74
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 75
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->wm:Landroid/view/WindowManager;
  .line 76
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scrim:Landroid/view/View;
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scrim:Landroid/view/View;
    const/high16 v1, 0xff000000
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scrim:Landroid/view/View;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v9, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/l51/L51Shade;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 80
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 48
    invoke-direct { v1, v9, v7, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/l51/L51Shade;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 85
    new-instance v0, Landroid/widget/RelativeLayout;
    invoke-direct { v0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;
    const v2, 872415231
  .line 87
    invoke-static { v2 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v2
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;
    const v4, -13090232
    invoke-direct { v3, v4 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 86
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    const/high16 v1, 0x41000000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 0x41000000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v8, v2, v8 }, Landroid/widget/RelativeLayout;->setPadding(IIII)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    const/high16 v1, 0x40800000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setElevation(F)V
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v10 }, Landroid/widget/RelativeLayout;->setClickable(Z)V
  .line 92
    const/high16 v0, 0x42700000
    invoke-static { p1, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 93
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
  .line 94
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    const/16 v2, 28929
    invoke-virtual { v1, v2 }, Landroid/widget/FrameLayout;->setId(I)V
  .line 95
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;
    const v3, 872415231
  .line 96
    invoke-static { v3 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    const/4 v4, 0
    const/4 v5, 0
    invoke-direct { v2, v3, v4, v5 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 95
    invoke-virtual { v1, v2 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 97
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 98
    const-string v2, "ic_qs_default_user"
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 99
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 100
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v3, 0x41c00000
    invoke-static { p1, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 0x41c00000
    invoke-static { p1, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    const/16 v5, 17
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 101
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    invoke-virtual { v3, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 102
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v2, 0x42080000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-direct { v1, v2, v0 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 103
    const/16 v2, 21
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 104
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 106
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
  .line 107
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    const/16 v2, 28930
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setId(I)V
  .line 108
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    const-string v2, "ic_settings"
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 109
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 110
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;
    const v3, 872415231
  .line 111
    invoke-static { v3 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    const/4 v4, 0
    const/4 v5, 0
    invoke-direct { v2, v3, v4, v5 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 110
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 112
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    invoke-virtual { v1, v10 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 113
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 114
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    new-instance v2, Lcom/techno/technoui/l51/L51Shade$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/l51/L51Shade$1;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 125
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v2, 0x42400000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-direct { v1, v2, v0 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 126
    const/16 v2, 16
    const/16 v3, 28929
    invoke-virtual { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 129
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
  .line 130
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
    const/16 v2, 28931
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setId(I)V
  .line 131
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
    const/high16 v2, 0x40800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v1, v8, v8, v2, v8 }, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V
  .line 132
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
  .line 133
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 134
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct { v3, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 135
    const/16 v4, 16
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 136
    new-instance v4, Lcom/techno/technoui/l51/L51Signal;
    invoke-direct { v4, p1 }, Lcom/techno/technoui/l51/L51Signal;-><init>(Landroid/content/Context;)V
    iput-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->sig:Lcom/techno/technoui/l51/L51Signal;
  .line 137
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v4, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 138
    const/high16 v5, 0x40200000
    mul-float/2addr v5, v1
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V
  .line 139
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Shade;->sig:Lcom/techno/technoui/l51/L51Signal;
    invoke-virtual { v3, v5, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 140
    new-instance v4, Lcom/techno/technoui/l51/L51Battery;
    invoke-direct { v4, p1 }, Lcom/techno/technoui/l51/L51Battery;-><init>(Landroid/content/Context;)V
    iput-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->bat:Lcom/techno/technoui/l51/L51Battery;
  .line 141
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 0x41180000
    mul-float/2addr v5, v1
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    const/high16 v6, 0x41680000
    mul-float/2addr v1, v6
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    invoke-direct { v4, v5, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 142
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->bat:Lcom/techno/technoui/l51/L51Battery;
    invoke-virtual { v3, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 143
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v4, 0x41c80000
    invoke-static { p1, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    const/16 v5, 16
    invoke-direct { v1, v7, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v2, v3, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 144
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x41800000
    invoke-direct { v3, v7, v7, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 145
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    invoke-virtual { v1, v9 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 147
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    const/high16 v2, 0x41400000
    invoke-virtual { v1, v11, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 148
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    const/high16 v2, 0x40000000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v1, v8, v8, v2, v8 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 149
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 150
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x41800000
    invoke-direct { v1, v7, v7, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 151
    const/high16 v2, 0x40c00000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V
  .line 152
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 153
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v1, v7, v0 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 154
    const/16 v2, 16
    const/16 v3, 28929
    invoke-virtual { v1, v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 155
    const/high16 v2, 0x41800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V
  .line 156
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 157
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuperLp:Landroid/widget/RelativeLayout$LayoutParams;
  .line 160
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
  .line 161
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    const/16 v2, 28932
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 162
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    const v2, -1291845633
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 163
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    const/high16 v2, 0x41600000
    invoke-virtual { v1, v11, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 164
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v10 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 165
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 166
    const/16 v2, 12
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 167
    const/high16 v2, 0x41800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V
  .line 168
    const/high16 v2, 0x41200000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 169
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 171
    new-instance v1, Landroid/widget/TextView;
    invoke-direct { v1, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
  .line 172
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
    const v2, -1291845633
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 173
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
    const/high16 v2, 0x41600000
    invoke-virtual { v1, v11, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 174
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
    invoke-virtual { v1, v10 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 175
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 176
    const/16 v2, 12
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 177
    const/high16 v2, 0x41800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V
  .line 178
    const/high16 v2, 0x41200000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 179
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 180
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 181
    invoke-virtual { v1, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 182
    const/16 v2, 80
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 183
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
  .line 184
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    invoke-virtual { v2, v9 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 185
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    const-string v3, "sans-serif-medium"
    invoke-static { v3, v8 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 186
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    invoke-virtual { v2, v10 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 187
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
  .line 188
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
    invoke-virtual { v2, v9 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 189
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
    const-string v3, "sans-serif-medium"
    invoke-static { v3, v8 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 190
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
    const/high16 v3, 0x41600000
    invoke-virtual { v2, v11, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 191
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
    invoke-virtual { v2, v10 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 192
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 193
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 194
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 195
    const/16 v3, 28932
    invoke-virtual { v2, v11, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 196
    const/high16 v3, 0x41800000
    invoke-static { p1, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V
  .line 197
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v3, v1, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 198
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    new-instance v2, Lcom/techno/technoui/l51/L51Shade$2;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/l51/L51Shade$2;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { v1, v2 }, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 204
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v9, v0 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 206
    new-instance v0, Lcom/techno/technoui/l51/L51Qs;
    invoke-direct { v0, p1, p0 }, Lcom/techno/technoui/l51/L51Qs;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/l51/L51Qs$Closer;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
  .line 207
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
  .line 208
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 209
    const v1, -14273992
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 210
    const/high16 v1, 0x40000000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 211
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    const/high16 v1, 0x41000000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 0x41000000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v8, v1, v8, v2 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    const/high16 v1, 0x40000000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setElevation(F)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 216
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 217
    const/high16 v1, 0x41000000
    invoke-static { p1, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 0x41000000
    invoke-static { p1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v8, v2, v8 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 218
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 221
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0, v11 }, Landroid/widget/ScrollView;->setOverScrollMode(I)V
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0, v8 }, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V
  .line 224
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
  .line 225
    new-instance v0, Landroid/animation/LayoutTransition;
    invoke-direct { v0 }, Landroid/animation/LayoutTransition;-><init>()V
  .line 226
    invoke-virtual { v0, v11 }, Landroid/animation/LayoutTransition;->disableTransitionType(I)V
  .line 227
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Landroid/animation/LayoutTransition;->disableTransitionType(I)V
  .line 228
    invoke-virtual { v0, v8 }, Landroid/animation/LayoutTransition;->disableTransitionType(I)V
  .line 229
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/animation/LayoutTransition;->disableTransitionType(I)V
  .line 230
    const-wide/16 v2, 360
    invoke-virtual { v0, v10, v2, v3 }, Landroid/animation/LayoutTransition;->setDuration(IJ)V
  .line 231
    const-wide/16 v2, 0
    invoke-virtual { v0, v10, v2, v3 }, Landroid/animation/LayoutTransition;->setStartDelay(IJ)V
  .line 232
    const v1, 17563661
    invoke-static { p1, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v1
    invoke-virtual { v0, v10, v1 }, Landroid/animation/LayoutTransition;->setInterpolator(ILandroid/animation/TimeInterpolator;)V
  .line 233
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 235
    const/high16 v0, 0x41000000
    invoke-static { p1, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 236
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0, v0, v0, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setClipChildren(Z)V
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0, v8 }, Landroid/widget/ScrollView;->setClipChildren(Z)V
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0, v8 }, Landroid/widget/ScrollView;->setClipToPadding(Z)V
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 241
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->empty:Landroid/widget/TextView;
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->empty:Landroid/widget/TextView;
    const-string v1, "No notifications"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->empty:Landroid/widget/TextView;
    const v1, -1291845633
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->empty:Landroid/widget/TextView;
    const/high16 v1, 0x41600000
    invoke-virtual { v0, v11, v1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->empty:Landroid/widget/TextView;
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 246
    new-instance v0, Lcom/techno/technoui/l51/L51Shade$DismissButton;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/l51/L51Shade$DismissButton;-><init>(Lcom/techno/technoui/l51/L51Shade;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->dismissAll:Landroid/view/View;
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->dismissAll:Landroid/view/View;
    new-instance v1, Lcom/techno/technoui/l51/L51Shade$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Shade$3;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 254
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->setQsFraction(F)V
  .line 255
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/l51/L51Shade;->setClipChildren(Z)V
  .line 256
    return-void
.end method

.method animateTo(F)V
  .registers 8
  .prologue
  .line 625
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 626
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 628
    const/4 v0, 2
    new-array v0, v0, [F
    const/4 v1, 0
    iget v2, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    aput v2, v0, v1
    const/4 v1, 1
    aput p1, v0, v1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
  .line 629
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 150
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    sub-float v0, p1, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    cmpl-float v0, p1, v0
    if-lez v0, :L3
    const/16 v0, 360
  :L1
    int-to-float v0, v0
    mul-float/2addr v0, v4
    float-to-long v4, v0
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 630
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    cmpl-float v0, p1, v0
    if-lez v0, :L4
    const v0, 17563661
  :L2
    invoke-static { v2, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/l51/L51Shade$9;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Shade$9;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 638
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/l51/L51Shade$10;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/l51/L51Shade$10;-><init>(Lcom/techno/technoui/l51/L51Shade;F)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 657
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 658
    return-void
  :L3
  .line 629
    const/16 v0, 300
    goto :L1
  :L4
  .line 630
    const v0, 17563663
    goto :L2
.end method

.method appLabel(Ljava/lang/String;)Ljava/lang/CharSequence;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  :L0
  .prologue
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, p1, v2 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
  :L1
    move-result-object p1
  :L2
  .line 379
    return-object p1
  :L3
  .line 378
    move-exception v0
    goto :L2
.end method

.method apply()V
  .registers 7
  .prologue
    const/4 v1, 0
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scrim:Landroid/view/View;
    const v2, 1058977874
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    mul-float/2addr v2, v3
    invoke-virtual { v0, v2 }, Landroid/view/View;->setAlpha(F)V
  .line 523
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setTranslationY(F)V
  .line 524
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getWidth()I
    move-result v0
    if-lez v0, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getWidth()I
    move-result v0
  :L0
  .line 525
    iget v2, p0, Lcom/techno/technoui/l51/L51Shade;->panelH:I
    const/4 v3, 1
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 526
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    int-to-float v2, v2
    mul-float/2addr v2, v3
  .line 527
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    const/high16 v4, 0x3f800000
    cmpl-float v3, v3, v4
    if-ltz v3, :L3
  .line 528
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setClipBounds(Landroid/graphics/Rect;)V
  .line 529
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->resetRiders()V
  :L1
  .line 542
    return-void
  :L2
  .line 524
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    goto :L0
  :L3
  .line 532
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    new-instance v4, Landroid/graphics/Rect;
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v5
    invoke-direct { v4, v1, v1, v0, v5 }, Landroid/graphics/Rect;-><init>(IIII)V
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setClipBounds(Landroid/graphics/Rect;)V
  .line 533
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v3 }, Landroid/widget/RelativeLayout;->getBottom()I
    move-result v3
    invoke-virtual { p0, v0, v3, v2 }, Lcom/techno/technoui/l51/L51Shade;->ride(Landroid/view/View;IF)V
  .line 534
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getVisibility()I
    move-result v0
    if-nez v0, :L4
  .line 535
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v3 }, Landroid/widget/FrameLayout;->getBottom()I
    move-result v3
    invoke-virtual { p0, v0, v3, v2 }, Lcom/techno/technoui/l51/L51Shade;->ride(Landroid/view/View;IF)V
  :L4
  .line 537
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0 }, Landroid/widget/ScrollView;->getTop()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v3 }, Landroid/widget/ScrollView;->getScrollY()I
    move-result v3
    sub-int v3, v0, v3
    move v0, v1
  :L5
  .line 538
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L1
  .line 539
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 540
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v4 }, Landroid/widget/LinearLayout;->getTop()I
    move-result v4
    add-int/2addr v4, v3
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v5
    add-int/2addr v4, v5
    invoke-virtual { p0, v1, v4, v2 }, Lcom/techno/technoui/l51/L51Shade;->ride(Landroid/view/View;IF)V
  .line 538
    add-int/lit8 v0, v0, 1
    goto :L5
.end method

.method cardLp()Landroid/widget/LinearLayout$LayoutParams;
  .registers 4
  .prologue
  .line 319
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 320
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x40800000
    invoke-static { v1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 321
    return-object v0
.end method

.method clearAll()V
  .registers 13
  .prologue
  .line 356
    const-wide/16 v10, 0
    const-wide/16 v4, 140
  .line 357
    const/4 v1, 0
  .line 358
    const/4 v0, 0
    move v7, v0
    move v2, v1
    move-wide v8, v4
  :L0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-ge v7, v0, :L2
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 360
    instance-of v0, v1, Lcom/techno/technoui/l51/L51Card;
    if-eqz v0, :L5
    move-object v0, v1
    check-cast v0, Lcom/techno/technoui/l51/L51Card;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v0
    if-eqz v0, :L5
    move-object v0, v1
  .line 361
    check-cast v0, Lcom/techno/technoui/l51/L51Card;
    const/4 v1, 0
    const-wide/16 v2, 180
    add-long/2addr v2, v10
    const/4 v4, 1
    const-wide/16 v5, 260
    invoke-virtual/range { v0 .. v6 }, Lcom/techno/technoui/l51/L51Card;->dismiss(FJZJ)V
  .line 362
    add-long/2addr v10, v8
  .line 363
    const-wide/16 v0, 50
    const-wide/16 v2, 10
    sub-long v2, v8, v2
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v8
  .line 364
    const/4 v2, 1
    move v1, v2
    move-wide v4, v8
  :L1
  .line 358
    add-int/lit8 v0, v7, 1
    move v7, v0
    move v2, v1
    move-wide v8, v4
    goto :L0
  :L2
  .line 367
    new-instance v3, Lcom/techno/technoui/l51/L51Shade$5;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/l51/L51Shade$5;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
  .line 372
    if-eqz v2, :L4
    const-wide/16 v0, 180
    add-long/2addr v0, v10
    const-wide/16 v4, 260
    add-long/2addr v0, v4
  :L3
  .line 367
    invoke-virtual { p0, v3, v0, v1 }, Lcom/techno/technoui/l51/L51Shade;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 373
    return-void
  :L4
  .line 372
    const-wide/16 v0, 0
    goto :L3
  :L5
    move v1, v2
    move-wide v4, v8
    goto :L1
.end method

.method public close()V
  .registers 1
  .prologue
  .line 615
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->collapse()V
  .line 616
    return-void
.end method

.method public collapse()V
  .registers 2
  .prologue
  .line 619
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-eqz v0, :L0
  .line 620
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->animateTo(F)V
  :L0
  .line 622
    return-void
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  .prologue
    const/4 v1, 0
  .line 661
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-eqz v0, :L2
  :L0
  .line 663
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L1
  .line 667
    iput-boolean v1, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
  .line 668
    iput-boolean v1, p0, Lcom/techno/technoui/l51/L51Shade;->open:Z
  .line 669
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
  .line 670
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsExpanded:Z
    if-eqz v0, :L2
  .line 671
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Shade;->setQsExpanded(Z)V
  :L2
  .line 674
    return-void
  :L3
  .line 664
    move-exception v0
    goto :L1
.end method

.method public dragEnd(F)V
  .registers 4
  .prologue
  .line 600
    const/high16 v0, 0x44480000
    cmpl-float v0, p1, v0
    if-gtz v0, :L0
    const/high16 v0, 0xc4480000
    cmpl-float v0, p1, v0
    if-lez v0, :L3
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    const v1, 1051931443
    cmpl-float v0, v0, v1
    if-lez v0, :L3
  :L0
    const/4 v0, 1
  :L1
  .line 601
    if-eqz v0, :L4
    const/high16 v0, 0x3f800000
  :L2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->animateTo(F)V
  .line 602
    return-void
  :L3
  .line 600
    const/4 v0, 0
    goto :L1
  :L4
  .line 601
    const/4 v0, 0
    goto :L2
.end method

.method public dragStart()V
  .registers 7
  .prologue
    const/4 v1, -1
  .line 558
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-nez v0, :L1
  .line 559
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 560
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 562
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->updateHeader()V
  .line 563
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->rebuild()V
  .line 564
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    move v2, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 565
    const/16 v1, 48
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 566
    const/high16 v1, 0x1030000
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
  .line 567
    const-string v1, "L51Shade"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 568
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, p0, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 569
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
  .line 570
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
  .line 571
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0 }, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    const/4 v1, -2
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 572
    new-instance v0, Lcom/techno/technoui/l51/L51Shade$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Shade$8;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->post(Ljava/lang/Runnable;)Z
  .line 586
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->apply()V
  :L1
  .line 588
    return-void
.end method

.method public dragTo(F)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 591
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-nez v0, :L0
  .line 592
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->dragStart()V
  :L0
  .line 594
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->panelH:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v1, v1
    const/high16 v2, 0x40400000
    div-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 595
    const/high16 v1, 0x3f800000
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x41c80000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    sub-float v2, p1, v2
    div-float v0, v2, v0
    add-float/2addr v0, v4
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
  .line 596
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->apply()V
  .line 597
    return-void
.end method

.method public expand()V
  .registers 2
  .prologue
  .line 609
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->dragStart()V
  .line 610
    const/high16 v0, 0x3f800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->animateTo(F)V
  .line 611
    return-void
.end method

.method public isOpen()Z
  .registers 2
  .prologue
  .line 605
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->open:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method largeIcon(Landroid/content/Context;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 385
    invoke-virtual { p2 }, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
  .line 386
    if-eqz v0, :L4
  .line 387
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 392
    return-object v0
  :L3
  .line 389
    move-exception v0
  :L4
  .line 392
    const/4 v0, 0
    goto :L2
.end method

.method maxPanelHeight()I
  .registers 4
  .prologue
  .line 507
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x41c80000
    invoke-static { v1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    sub-int/2addr v0, v1
    return v0
.end method

.method measureAndPlace()V
  .registers 3
  .prologue
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/techno/technoui/l51/L51Shade$7;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Shade$7;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z
  .line 518
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 681
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v2
  .line 682
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
    packed-switch v3, :L5
  :L0
  .line 693
    return v0
  :L1
  .line 684
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/l51/L51Shade;->lastY:F
    iput v1, p0, Lcom/techno/technoui/l51/L51Shade;->downY:F
    goto :L0
  :L2
  .line 687
    iget-boolean v3, p0, Lcom/techno/technoui/l51/L51Shade;->open:Z
    if-eqz v3, :L3
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->downY:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    sub-float/2addr v3, v4
    mul-int/lit8 v4, v2, 2
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-lez v3, :L3
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v3, v1 }, Landroid/widget/ScrollView;->canScrollVertically(I)Z
    move-result v3
    if-eqz v3, :L4
  :L3
    iget-boolean v3, p0, Lcom/techno/technoui/l51/L51Shade;->open:Z
    if-eqz v3, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/l51/L51Shade;->panelH:I
    int-to-float v4, v4
    cmpl-float v3, v3, v4
    if-lez v3, :L0
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->downY:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    sub-float/2addr v3, v4
    int-to-float v2, v2
    cmpl-float v2, v3, v2
    if-lez v2, :L0
  :L4
  .line 688
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    move v0, v1
  .line 689
    goto :L0
  .line 682
  :L5
  .packed-switch 0
    :L1
    :L0
    :L2
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v1, 0
    const/high16 v0, 0x3f800000
    const/4 v4, 1
  .line 699
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    if-nez v2, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    if-nez v2, :L1
  :L0
  .line 725
    return v4
  :L1
  .line 702
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    if-nez v2, :L2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    if-ne v2, v4, :L2
    iget-boolean v2, p0, Lcom/techno/technoui/l51/L51Shade;->open:Z
    if-eqz v2, :L2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->panelH:I
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-lez v2, :L2
  .line 703
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->collapse()V
    goto :L0
  :L2
  .line 706
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    if-eqz v2, :L0
  .line 707
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    invoke-virtual { v2, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 708
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L7
    goto :L0
  :L3
  .line 715
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    const/16 v3, 1000
    invoke-virtual { v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 716
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v2
  .line 717
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
    invoke-virtual { v3 }, Landroid/view/VelocityTracker;->recycle()V
  .line 718
    const/4 v3, 0
    iput-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->vtr:Landroid/view/VelocityTracker;
  .line 719
    const/high16 v3, 0xc4480000
    cmpg-float v3, v2, v3
    if-ltz v3, :L4
    const/high16 v3, 0x44480000
    cmpg-float v2, v2, v3
    if-gez v2, :L5
    iget v2, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    const v3, 1059481190
    cmpg-float v2, v2, v3
    if-gez v2, :L5
  :L4
    move v0, v1
  :L5
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->animateTo(F)V
    goto :L0
  :L6
  .line 710
    iget v2, p0, Lcom/techno/technoui/l51/L51Shade;->downY:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    sub-float/2addr v2, v3
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->panelH:I
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v2, v3
    sub-float v2, v0, v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
  .line 711
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->apply()V
    goto :L0
  .line 708
  :L7
  .packed-switch 1
    :L3
    :L6
    :L3
  .end packed-switch
.end method

.method rebuild()V
  .registers 16
  .prologue
    const/high16 v14, 0x42400000
    const/4 v13, 0
    const/4 v1, 1
    const/high16 v12, 0x3f800000
    const/4 v2, 0
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->open:Z
    if-eqz v0, :L3
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->progress:F
    cmpl-float v0, v0, v12
    if-ltz v0, :L3
    move v0, v1
  :L0
  .line 282
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 285
    new-instance v7, Ljava/util/HashSet;
    invoke-direct { v7 }, Ljava/util/HashSet;-><init>()V
  .line 286
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->list:[Landroid/service/notification/StatusBarNotification;
    array-length v3, v3
    add-int/lit8 v3, v3, -1
    move v6, v3
    move v4, v2
    move v5, v2
  :L1
    if-ltz v6, :L8
  .line 287
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->list:[Landroid/service/notification/StatusBarNotification;
    aget-object v8, v3, v6
  .line 288
    if-nez v8, :L4
    move v3, v4
  :L2
  .line 286
    add-int/lit8 v6, v6, -1
    move v4, v3
    goto :L1
  :L3
    move v0, v2
  .line 281
    goto :L0
  :L4
  .line 291
    new-instance v9, Lcom/techno/technoui/l51/L51Card;
    iget-object v10, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v11, p0, Lcom/techno/technoui/l51/L51Shade;->cardHost:Lcom/techno/technoui/l51/L51Card$Host;
    if-nez v5, :L7
    move v3, v1
  :L5
    invoke-direct { v9, v10, v8, v11, v3 }, Lcom/techno/technoui/l51/L51Card;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/l51/L51Card$Host;Z)V
  .line 292
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->cardLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
    invoke-virtual { v3, v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 293
    if-eqz v0, :L6
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->known:Ljava/util/HashSet;
    invoke-virtual { v8 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v3, v10 }, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L6
  .line 295
    invoke-virtual { v9, v13 }, Lcom/techno/technoui/l51/L51Card;->setAlpha(F)V
  .line 296
    const v3, 1063675494
    invoke-virtual { v9, v3 }, Lcom/techno/technoui/l51/L51Card;->setScaleY(F)V
  .line 297
    invoke-virtual { v9, v13 }, Lcom/techno/technoui/l51/L51Card;->setPivotY(F)V
  .line 298
    invoke-virtual { v9 }, Lcom/techno/technoui/l51/L51Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v12 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3, v12 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    const-wide/16 v10, 464
    invoke-virtual { v3, v10, v11 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    iget-object v9, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const v10, 17563661
  .line 299
    invoke-static { v9, v10 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v9
    invoke-virtual { v3, v9 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L6
  .line 301
    invoke-virtual { v8 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v7, v3 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 302
    add-int/lit8 v5, v5, 1
  .line 303
    invoke-virtual { v8 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v3
    if-eqz v3, :L11
    move v3, v1
  .line 304
    goto :L2
  :L7
    move v3, v2
  .line 291
    goto :L5
  :L8
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->known:Ljava/util/HashSet;
    invoke-virtual { v0 }, Ljava/util/HashSet;->clear()V
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->known:Ljava/util/HashSet;
    invoke-virtual { v0, v7 }, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z
  .line 309
    if-nez v5, :L10
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->empty:Landroid/widget/TextView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -1
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v5, 0x42c00000
    invoke-static { v4, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L9
  .line 316
    return-void
  :L10
  .line 311
    if-eqz v4, :L9
  .line 312
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v14 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v14 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 313
    const v1, 8388613
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 314
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->dismissAll:Landroid/view/View;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L9
  :L11
    move v3, v4
    goto/16 :L2
.end method

.method resetRiders()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 549
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setTranslationY(F)V
  .line 550
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  .line 551
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L1
  .line 552
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->stack:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v2 }, Landroid/view/View;->setTranslationY(F)V
  .line 551
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 554
    return-void
.end method

.method ride(Landroid/view/View;IF)V
  .registers 6
  .prologue
  .line 545
    const/4 v0, 0
    int-to-float v1, p2
    sub-float v1, p3, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setTranslationY(F)V
  .line 546
    return-void
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 3
  .prologue
  .line 272
    if-nez p1, :L0
    const/4 v0, 0
    new-array p1, v0, [Landroid/service/notification/StatusBarNotification;
  :L0
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade;->list:[Landroid/service/notification/StatusBarNotification;
  .line 273
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-eqz v0, :L1
  .line 274
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->rebuild()V
  :L1
  .line 276
    return-void
.end method

.method setQsExpanded(Z)V
  .registers 10
  .prologue
    const/4 v7, 1
    const/high16 v6, 0x41000000
    const/high16 v0, 0x3f800000
    const/4 v1, 0
    const/4 v5, 0
  .line 430
    iput-boolean p1, p0, Lcom/techno/technoui/l51/L51Shade;->qsExpanded:Z
  .line 431
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
    if-eqz v2, :L0
  .line 432
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 434
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    if-eqz v2, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-nez v2, :L5
  :L1
  .line 435
    if-eqz p1, :L4
  :L2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Shade;->setQsFraction(F)V
  :L3
  .line 453
    return-void
  :L4
    move v0, v1
  .line 435
    goto :L2
  :L5
  .line 438
    if-eqz p1, :L6
  .line 439
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v5 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 440
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getWidth()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4, v6 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    mul-int/lit8 v4, v4, 2
    sub-int/2addr v3, v4
    invoke-static { v7, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    const/high16 v4, 0x40000000
    invoke-static { v3, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v2, v3, v5 }, Lcom/techno/technoui/l51/L51Qs;->measure(II)V
  .line 441
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { v2 }, Lcom/techno/technoui/l51/L51Qs;->getMeasuredHeight()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v3, v6 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    mul-int/lit8 v3, v3, 2
    add-int/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsH:I
  :L6
  .line 443
    const/4 v2, 2
    new-array v2, v2, [F
    iget v3, p0, Lcom/techno/technoui/l51/L51Shade;->qsT:F
    aput v3, v2, v5
    if-eqz p1, :L8
  :L7
    aput v0, v2, v7
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 400
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const v2, 17563661
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/l51/L51Shade$6;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Shade$6;-><init>(Lcom/techno/technoui/l51/L51Shade;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 452
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L3
  :L8
    move v0, v1
  .line 443
    goto :L7
.end method

.method setQsFraction(F)V
  .registers 12
  .prologue
    const/high16 v9, 0x41000000
    const/high16 v8, 0x3f000000
    const/4 v1, 0
    const/4 v7, 0
    const/high16 v6, 0x3f800000
  .line 457
    iput p1, p0, Lcom/techno/technoui/l51/L51Shade;->qsT:F
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x42700000
    invoke-static { v0, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42600000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v2, p1
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    add-int v3, v0, v2
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    move v0, v1
  :L0
  .line 461
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v2 }, Landroid/widget/RelativeLayout;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L5
  .line 462
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v2, v0 }, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 463
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    if-eq v2, v4, :L1
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    if-ne v2, v4, :L3
  :L1
  .line 464
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    if-ne v2, v5, :L4
    move v2, v3
  :L2
    iput v2, v4, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L3
  .line 461
    add-int/lit8 v0, v0, 1
    goto :L0
  :L4
    move v2, v3
  .line 464
    goto :L2
  :L5
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->avatarBox:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42080000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v4, 0x41600000
    invoke-static { v3, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, p1
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    add-int/2addr v2, v3
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 468
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuper:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42700000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 469
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuperLp:Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v2, 16
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 470
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->sysSuperLp:Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v3, 16
    cmpl-float v0, p1, v8
    if-lez v0, :L14
    const/16 v0, 28930
  :L6
    invoke-virtual { v2, v3, v0 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 471
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    cmpl-float v0, p1, v7
    if-lez v0, :L15
    move v0, v1
  :L7
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 472
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setAlpha(F)V
  .line 473
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    const/high16 v2, 0x42b40000
    sub-float v3, v6, p1
    mul-float/2addr v2, v3
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setRotation(F)V
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->settingsBtn:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42400000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    sub-float v3, v6, p1
    mul-float/2addr v2, v3
    mul-float/2addr v2, v8
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setTranslationX(F)V
  .line 475
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    cmpl-float v0, p1, v7
    if-lez v0, :L16
    move v0, v1
  :L8
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 477
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    const/4 v2, 2
    const/high16 v3, 0x41a00000
    invoke-virtual { v0, v2, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 478
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 479
    invoke-virtual { v0, v7 }, Landroid/view/View;->setPivotX(F)V
  .line 480
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v2
    if-lez v2, :L17
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
  :L9
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotY(F)V
  .line 481
    const v2, 1060320051
    const v3, 1050253722
    mul-float/2addr v3, p1
    add-float/2addr v2, v3
  .line 482
    invoke-virtual { v0, v2 }, Landroid/view/View;->setScaleX(F)V
  .line 483
    invoke-virtual { v0, v2 }, Landroid/view/View;->setScaleY(F)V
  .line 484
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 485
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
    sub-float v2, v6, p1
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    if-eqz v0, :L13
  .line 487
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsH:I
    if-nez v0, :L10
    cmpl-float v0, p1, v6
    if-ltz v0, :L10
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    const/4 v2, 1
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->getWidth()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4, v9 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    mul-int/lit8 v4, v4, 2
    sub-int/2addr v3, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    const/high16 v3, 0x40000000
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    invoke-virtual { v0, v2, v1 }, Lcom/techno/technoui/l51/L51Qs;->measure(II)V
  .line 489
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Qs;->getMeasuredHeight()I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v9 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    mul-int/lit8 v2, v2, 2
    add-int/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsH:I
  :L10
  .line 491
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    cmpl-float v2, p1, v7
    if-lez v2, :L18
  :L11
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 492
    cmpl-float v0, p1, v6
    if-ltz v0, :L19
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    const/4 v1, -2
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 494
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/l51/L51Qs;->setTranslationY(F)V
  :L12
  .line 499
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  :L13
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->header:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->requestLayout()V
  .line 502
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->panel:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->requestLayout()V
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Shade;->measureAndPlace()V
  .line 504
    return-void
  :L14
  .line 470
    const/16 v0, 28929
    goto/16 :L6
  :L15
  .line 471
    const/4 v0, 4
    goto/16 :L7
  :L16
  .line 475
    const/16 v0, 8
    goto/16 :L8
  :L17
  .line 480
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x41c00000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    goto/16 :L9
  :L18
  .line 491
    const/16 v1, 8
    goto :L11
  :L19
  .line 495
    iget v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsH:I
    if-lez v0, :L12
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qsBox:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/l51/L51Shade;->qsH:I
    int-to-float v1, v1
    mul-float/2addr v1, p1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->qs:Lcom/techno/technoui/l51/L51Qs;
    sub-float v1, v6, p1
    neg-float v1, v1
    iget v2, p0, Lcom/techno/technoui/l51/L51Shade;->qsH:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Qs;->setTranslationY(F)V
    goto :L12
.end method

.method smallIcon(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 7
  :L0
  .prologue
  .line 397
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
  .line 398
    if-eqz v0, :L4
  .line 399
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 2
    invoke-virtual { v1, v2, v3 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 404
    return-object v0
  :L3
  .line 401
    move-exception v0
  :L4
  .line 404
    const/4 v0, 0
    goto :L2
.end method

.method updateHeader()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L6
  .registers 8
  .prologue
  .line 409
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v1
  .line 410
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
  .line 411
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->time:Landroid/widget/TextView;
    new-instance v4, Ljava/text/SimpleDateFormat;
    if-eqz v1, :L4
    const-string v0, "HH:mm"
  :L0
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v5
    invoke-direct { v4, v0, v5 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual { v4, v2 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 412
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Shade;->ampm:Landroid/widget/TextView;
    if-eqz v1, :L5
    const-string v0, ""
  :L1
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->date:Landroid/widget/TextView;
    new-instance v1, Ljava/text/SimpleDateFormat;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    const-string v4, "eeeeMMMMd"
    invoke-static { v3, v4 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v4
    invoke-direct { v1, v3, v4 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual { v1, v2 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->dateC:Landroid/widget/TextView;
    new-instance v1, Ljava/text/SimpleDateFormat;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    const-string v4, "EEEMMMd"
    invoke-static { v3, v4 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v4
    invoke-direct { v1, v3, v4 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual { v1, v2 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/4 v1, 0
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 417
    if-eqz v0, :L3
  .line 418
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade;->batLevel:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const/high16 v3, 0x42c80000
    const-string v4, "level"
    const/4 v5, 0
    invoke-virtual { v0, v4, v5 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v3, v4
    const/4 v4, 1
    const-string v5, "scale"
    const/16 v6, 100
    invoke-virtual { v0, v5, v6 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-float v0, v0
    div-float v0, v3, v0
    float-to-int v0, v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "%"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L3
  .line 423
    return-void
  :L4
  .line 411
    const-string v0, "h:mm"
    goto/16 :L0
  :L5
  .line 412
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string v1, " a"
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v4
    invoke-direct { v0, v1, v4 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-virtual { v0, v2 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L6
  .line 420
    move-exception v0
    goto :L3
.end method
