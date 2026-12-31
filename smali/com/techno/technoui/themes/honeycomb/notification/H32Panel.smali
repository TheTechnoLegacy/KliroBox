.class public final Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
.super Landroid/widget/FrameLayout;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
  }
.end annotation

.field final static DESIGN_W:I = 471

.field final static FRAME_OVERLAP:I = 113

.field final static FRAME_W:I = 447

.field final static MIN_H:I = 770

.field final static TITLE_H:I = 465

.field added:Z

.field barH:I

.field final clock:Lcom/techno/technoui/themes/honeycomb/H32R$Clock;

.field final container:Landroid/widget/FrameLayout;

.field final date:Landroid/widget/TextView;

.field final frame:Landroid/widget/FrameLayout;

.field last:[Landroid/service/notification/StatusBarNotification;

.field final list:Landroid/widget/LinearLayout;

.field final notificationButton:Landroid/widget/ImageView;

.field public onClosed:Ljava/lang/Runnable;

.field public onOpened:Ljava/lang/Runnable;

.field open:Z

.field final scale:F

.field final scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;

.field final settings:Landroid/widget/LinearLayout;

.field final settingsButton:Landroid/widget/ImageView;

.field settingsShown:Z

.field final status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;

.field final sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field final titleArea:Landroid/widget/FrameLayout;

.field final wm:Landroid/view/WindowManager;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/honeycomb/notification/H32Status;)V
  .registers 14
  .prologue
    const/high16 v10, 0x41800000
    const/high16 v9, 0x42000000
    const/4 v8, 0
    const/4 v7, -1
    const/4 v6, -2
  .line 63
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 36
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  .line 64
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 65
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->wm:Landroid/view/WindowManager;
  .line 66
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
  .line 67
    const-string v0, "notify_panel_bg_protect_tiled"
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 68
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 69
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v1, v1
    div-float/2addr v1, v0
  .line 70
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v2, v2
    div-float v0, v2, v0
  .line 71
    const/high16 v2, 0x3f800000
    const/high16 v3, 0x44000000
    div-float/2addr v1, v3
    const v3, 1145864192
    div-float/2addr v0, v3
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
  .line 72
    const/high16 v0, 0x42400000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->barH:I
  .line 74
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v8 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  .line 77
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->frame:Landroid/widget/FrameLayout;
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->frame:Landroid/widget/FrameLayout;
    const-string v1, "notify_panel_notify_bg"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 79
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    const/high16 v1, 0x43d10000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->cap:I
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    invoke-virtual { v0, v8 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->setVerticalScrollBarEnabled(Z)V
  .line 82
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
    const/16 v1, 81
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v2, v7, v6 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 86
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->buildSettings()Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settings:Landroid/widget/LinearLayout;
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settings:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->frame:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->frame:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settings:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 90
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const v1, 1138720768
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    const/16 v2, 85
    invoke-direct { v0, v1, v6, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 91
    const/high16 v1, 0x43b00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 92
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->frame:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 94
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    const-string v1, "notify_panel_clock_bg"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 97
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 98
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 99
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 100
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct { v2, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
  .line 101
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 102
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 103
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 104
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->signal:Landroid/widget/ImageView;
  .line 105
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->type:Landroid/widget/ImageView;
  .line 106
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->signal:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 107
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->type:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 108
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    const v3, -6710887
    invoke-virtual { p0, v10, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->text(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->netText:Landroid/widget/TextView;
  .line 109
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
  .line 110
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 111
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    const v3, -6710887
    invoke-virtual { p0, v10, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->text(FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->batText:Landroid/widget/TextView;
  .line 112
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 113
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 114
    const/high16 v3, 0x40800000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 115
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 116
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 117
    const/high16 v2, 0x41000000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 118
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->netText:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 119
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 120
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x42600000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-direct { v1, v2, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 121
    const/high16 v2, 0x41000000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 122
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->batText:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 123
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 83
    invoke-direct { v1, v6, v6, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 124
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 125
    invoke-static { p1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 126
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 128
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsButton:Landroid/widget/ImageView;
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsButton:Landroid/widget/ImageView;
    const-string v1, "ic_sysbar_quicksettings"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsButton:Landroid/widget/ImageView;
    invoke-static { p1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v8, v8, v1, v8 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 131
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
    const-string v1, "ic_notification_open"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
    invoke-static { p1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v8, v8, v1, v8 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 135
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v1, 85
    invoke-direct { v0, v6, v6, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 136
    invoke-static { p1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 137
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsButton:Landroid/widget/ImageView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 140
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 141
    const-string v1, "divider_horizontal_dark"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 142
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v2, 0x3f800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 80
    invoke-direct { v1, v7, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 143
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 144
    const/high16 v2, 0x42800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 145
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 147
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
    const/4 v1, 1
    const/high16 v2, 0x429c0000
    invoke-direct { v0, p1, v1, v2, v8 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;-><init>(Landroid/content/Context;ZFI)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->clock:Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
  .line 148
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v1, 80
    invoke-direct { v0, v7, v6, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 149
    const/high16 v1, 0x40c00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 150
    const/high16 v1, 0x42900000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 151
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->clock:Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 152
    const v0, -6710887
    invoke-virtual { p0, v10, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->text(FI)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->date:Landroid/widget/TextView;
  .line 153
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v1, 0x42f00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    const/16 v2, 83
    invoke-direct { v0, v1, v6, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 154
    invoke-static { p1, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 155
    const/high16 v1, 0x42900000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 156
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 158
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 159
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  .line 160
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$1;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 166
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->titleArea:Landroid/widget/FrameLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const v3, 1139507200
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    const v4, 1139310592
    invoke-static { p1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    const/16 v5, 85
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 169
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const v1, 1139507200
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    const v2, 1145077760
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 85
    invoke-direct { v0, v1, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 170
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->barH:I
    const/high16 v2, 0x41d80000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
    mul-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 171
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    const v1, 1139507200
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setPivotX(F)V
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    const v1, 1145077760
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setPivotY(F)V
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setScaleX(F)V
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setScaleY(F)V
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->bind(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  .line 177
    return-void
.end method

.method addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)V
  .registers 14
  .prologue
    const/4 v6, 0
    const/4 v5, 1
  .line 309
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->row()Landroid/widget/LinearLayout;
    move-result-object v0
  .line 310
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->icon(Ljava/lang/String;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 311
    const/high16 v1, 0x41900000
    const/4 v2, -1
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->text(FI)Landroid/widget/TextView;
    move-result-object v1
  .line 312
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    const/high16 v4, 0x3f800000
    invoke-direct { v2, v6, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 313
    invoke-virtual { v1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 314
    if-eqz p4, :L1
  .line 315
    new-instance v1, Landroid/widget/Switch;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v2 }, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V
  .line 316
    invoke-virtual { v1, p6 }, Landroid/widget/Switch;->setChecked(Z)V
  .line 317
    invoke-virtual { v1, v6 }, Landroid/widget/Switch;->setClickable(Z)V
  .line 318
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 322
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setClickable(Z)V
  .line 323
    invoke-virtual { v0, p5 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 324
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 325
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sep()Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 326
    return-void
  :L1
  .line 320
    new-instance v1, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v5, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L0
.end method

.method buildSettings()Landroid/widget/LinearLayout;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L7
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L8
  .registers 13
  .prologue
    const/4 v4, 1
    const/4 v9, 0
  .line 189
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 190
    invoke-virtual { v1, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 191
    const-string v2, "ic_sysbar_airplane_on"
    const-string v3, "Airplane mode"
    new-instance v5, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;
    invoke-direct { v5, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
  .line 205
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->isAirplane()Z
    move-result v6
    move-object v0, p0
  .line 191
    invoke-virtual/range { v0 .. v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)V
  .line 206
    const-string v7, "ic_sysbar_wifi_on"
    const-string v8, "Wi-Fi"
    new-instance v10, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$3;
    invoke-direct { v10, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$3;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    move-object v5, p0
    move-object v6, v1
    move v11, v9
    invoke-virtual/range { v5 .. v11 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)V
  :L0
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v2, "accelerometer_rotation"
    const/4 v3, 1
    invoke-static { v0, v2, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L1
    move-result v0
    if-eqz v0, :L6
    move v0, v4
  :L2
    move v6, v0
  :L3
  .line 218
    const-string v2, "ic_sysbar_rotate_on"
    const-string v3, "Auto-rotate screen"
    new-instance v5, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;
    invoke-direct { v5, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    move-object v0, p0
    invoke-virtual/range { v0 .. v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)V
  .line 231
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->row()Landroid/widget/LinearLayout;
    move-result-object v0
  .line 232
    const-string v2, "ic_sysbar_brightness"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->icon(Ljava/lang/String;)Landroid/widget/ImageView;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 233
    new-instance v2, Landroid/widget/SeekBar;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v3 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
  .line 234
    const/16 v3, 255
    invoke-virtual { v2, v3 }, Landroid/widget/SeekBar;->setMax(I)V
  :L4
  .line 236
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "screen_brightness"
    const/16 v5, 128
    invoke-static { v3, v4, v5 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/widget/SeekBar;->setProgress(I)V
  :L5
  .line 240
    new-instance v3, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$5;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$5;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    invoke-virtual { v2, v3 }, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 261
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -2
    const/high16 v5, 0x3f800000
    invoke-direct { v3, v9, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 262
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 263
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sep()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 264
    const-string v2, "ic_notification_open"
    const-string v3, "Clear all notifications"
    new-instance v5, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$6;
    invoke-direct { v5, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$6;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    move-object v0, p0
    move v4, v9
    move v6, v9
    invoke-virtual/range { v0 .. v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)V
  .line 275
    const-string v2, "ic_sysbar_quicksettings"
    const-string v3, "Settings"
    new-instance v5, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$7;
    invoke-direct { v5, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$7;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    move-object v0, p0
    move v4, v9
    move v6, v9
    invoke-virtual/range { v0 .. v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)V
  .line 281
    return-object v1
  :L6
    move v0, v9
  .line 214
    goto :L2
  :L7
  .line 215
    move-exception v0
    move v6, v9
    goto :L3
  :L8
  .line 237
    move-exception v3
    goto :L5
.end method

.method public collapse(Z)V
  .registers 8
  .prologue
    const-wide/16 v4, 250
  .line 533
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->open:Z
    if-nez v0, :L1
  :L0
  .line 560
    return-void
  :L1
  .line 536
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->open:Z
  .line 537
    if-nez p1, :L2
  .line 538
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->finish()V
    goto :L0
  :L2
  .line 541
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x42c80000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v2, 0x40000000
    invoke-direct { v1, v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$13;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$13;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
  .line 542
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 548
    const/4 v0, 2
    new-array v0, v0, [I
    fill-array-data v0, :L3
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 549
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 550
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$14;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$14;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 556
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onClosed:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 558
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onClosed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
  .line 548
  :L3
  .array-data 4
    0xff
    0x0
  .end array-data
.end method

.method defaultContent(Landroid/app/Notification;)Landroid/view/View;
  .registers 8
  .prologue
    const/4 v4, 0
    const/high16 v3, 0x41000000
    const/4 v5, -1
  .line 466
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 467
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 468
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 469
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v4, v2, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 470
    iget-object v1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v2, "android.title"
    invoke-virtual { v1, v2 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 471
    iget-object v2, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v3, "android.text"
    invoke-virtual { v2, v3 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v2
  .line 472
    const/high16 v3, 0x41800000
    invoke-virtual { p0, v3, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->text(FI)Landroid/widget/TextView;
    move-result-object v3
  .line 473
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 474
    const/high16 v1, 0x41600000
    const v4, -4276546
    invoke-virtual { p0, v1, v4 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->text(FI)Landroid/widget/TextView;
    move-result-object v1
  .line 475
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 476
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 477
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 478
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 479
    return-object v0
.end method

.method public destroy()V
  .registers 3
  .prologue
  .line 606
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->unbind(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)V
  .line 607
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  .line 608
    return-void
.end method

.method public expand()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 10
  .prologue
    const/4 v2, 1
    const/4 v1, -1
    const/high16 v8, 0x3f800000
    const/4 v7, 0
    const/4 v6, 0
  .line 484
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
    if-eqz v0, :L1
  :L0
  .line 523
    return-void
  :L1
  .line 487
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
  .line 488
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->open:Z
  .line 489
    iput-boolean v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
  .line 490
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settings:Landroid/widget/LinearLayout;
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 491
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->setVisibility(I)V
  .line 492
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    invoke-virtual { v0, v8 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->setAlpha(F)V
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsButton:Landroid/widget/ImageView;
    invoke-virtual { v0, v6 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 494
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->date:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2 }, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v2
    new-instance v3, Ljava/util/Date;
    invoke-direct { v3 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v2, v3 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 496
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->updateFrame()V
  .line 497
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    move v2, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 498
    const/16 v1, 51
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 499
    const-string v1, "H32NotificationPanel"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  :L2
  .line 501
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, p0, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 506
    const/high16 v0, 0x42c80000
  .line 507
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  .line 508
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v7 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 509
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->setBackgroundAlpha(I)V
  .line 510
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 136
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 0x40000000
    invoke-direct { v1, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 511
    const/4 v0, 2
    new-array v0, v0, [I
    fill-array-data v0, :L5
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 512
    const-wide/16 v2, 136
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 513
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$12;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$12;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 519
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 520
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onOpened:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 521
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onOpened:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto/16 :L0
  :L4
  .line 502
    move-exception v0
  .line 503
    iput-boolean v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
    goto/16 :L0
  .line 511
  :L5
  .array-data 4
    0x0
    0xff
  .end array-data
.end method

.method finish()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 2
  .prologue
  .line 563
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
    if-eqz v0, :L1
  .line 564
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
  :L0
  .line 566
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 571
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onClosed:Ljava/lang/Runnable;
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->open:Z
    if-eqz v0, :L2
  .line 572
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->onClosed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L2
  .line 574
    return-void
  :L3
  .line 567
    move-exception v0
    goto :L1
.end method

.method icon(Ljava/lang/String;)Landroid/widget/ImageView;
  .registers 6
  .prologue
  .line 294
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 295
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, p1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 296
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 297
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42800000
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, -1
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 298
    return-object v0
.end method

.method public isOpen()Z
  .registers 2
  .prologue
  .line 577
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->added:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->open:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method launch(Landroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 330
    const/high16 v0, 0x10000000
  :L0
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, p1 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 335
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  .line 336
    return-void
  :L2
  .line 332
    move-exception v0
    goto :L1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 591
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    if-nez v2, :L3
  .line 592
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
  .line 593
    const/4 v4, 2
    new-array v4, v4, [I
  .line 594
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->getLocationOnScreen([I)V
  .line 595
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v4 }, Landroid/widget/FrameLayout;->getX()F
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v4 }, Landroid/widget/FrameLayout;->getY()F
  .line 596
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->getWidth()I
    move-result v4
    int-to-float v4, v4
    iget-object v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const v6, 1139507200
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v5
    int-to-float v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
    mul-float/2addr v5, v6
    sub-float/2addr v4, v5
    cmpl-float v2, v2, v4
    if-ltz v2, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->getHeight()I
    move-result v2
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->barH:I
    sub-int/2addr v2, v4
    int-to-float v2, v2
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v5, 0x41d80000
    invoke-static { v4, v5 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    int-to-float v4, v4
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
    mul-float/2addr v4, v5
    add-float/2addr v2, v4
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const v5, 1145077760
    invoke-static { v4, v5 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    int-to-float v4, v4
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scale:F
    mul-float/2addr v4, v5
    sub-float/2addr v2, v4
    cmpl-float v2, v3, v2
    if-ltz v2, :L2
    move v2, v0
  :L0
  .line 597
    if-nez v2, :L3
  .line 598
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  :L1
  .line 602
    return v0
  :L2
    move v2, v1
  .line 596
    goto :L0
  :L3
    move v0, v1
  .line 602
    goto :L1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
    const/4 v1, 1
  .line 583
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 584
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
  :L0
  .line 586
    return v1
.end method

.method row()Landroid/widget/LinearLayout;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 285
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 286
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 287
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 288
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x42400000
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v3, v3, v1, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 289
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v4, 0x42800000
    invoke-static { v3, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 290
    return-object v0
.end method

.method rowFor(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L14
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L11
  .registers 13
  .prologue
    const/4 v1, 0
    const/4 v2, 0
    const/4 v10, -1
    const/high16 v9, 0x42800000
  .line 383
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
  .line 384
    new-instance v4, Landroid/widget/FrameLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 385
    new-instance v5, Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 386
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v5, v0 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  :L0
  .line 388
    invoke-virtual { v3 }, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
  .line 389
    if-eqz v0, :L10
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v7
    const/4 v8, 2
    invoke-virtual { v6, v7, v8 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v6
    invoke-virtual { v0, v6 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
  .line 390
    if-nez v0, :L2
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v6
    const/4 v7, 2
    invoke-virtual { v0, v6, v7 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget v6, v3, Landroid/app/Notification;->icon:I
    invoke-virtual { v0, v6 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 392
    const/4 v6, -1
    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v6, v7 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L2
  .line 395
    invoke-virtual { v5, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 399
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v6, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v6
    iget-object v7, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v7, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v7
    const/16 v8, 51
    invoke-direct { v0, v6, v7, v8 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v4, v5, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 401
    new-instance v5, Landroid/widget/FrameLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 402
    const/4 v0, 1
    invoke-virtual { v5, v0 }, Landroid/widget/FrameLayout;->setClickable(Z)V
  :L4
  .line 405
    iget-object v0, v3, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
  .line 406
    if-eqz v0, :L15
  .line 407
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v7
    const/4 v8, 2
    invoke-virtual { v6, v7, v8 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v6
    invoke-virtual { v0, v6, v5 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
  :L5
    move-result-object v0
  :L6
  .line 412
    if-nez v0, :L7
  .line 413
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->defaultContent(Landroid/app/Notification;)Landroid/view/View;
    move-result-object v0
  :L7
  .line 415
    invoke-virtual { v5, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 416
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v6, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-direct { v0, v10, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 417
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v6, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 418
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v7, 0x42400000
    invoke-static { v6, v7 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 419
    invoke-virtual { v4, v5, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 420
    iget-object v0, v3, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
  .line 421
    new-instance v6, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;
    invoke-direct { v6, p0, v0, v3, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$10;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;Landroid/app/PendingIntent;Landroid/app/Notification;Landroid/service/notification/StatusBarNotification;)V
    invoke-virtual { v5, v6 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 441
    new-instance v5, Landroid/widget/ImageButton;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V
  .line 442
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v6, "status_bar_veto"
    invoke-static { v0, v6 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 443
    invoke-virtual { v5, v1 }, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 444
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v5, v0 }, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v1, 0x41000000
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v6, 0x41000000
    invoke-static { v1, v6 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v5, v0, v2, v1, v2 }, Landroid/widget/ImageButton;->setPadding(IIII)V
  .line 446
    iget v0, v3, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 34
    if-nez v0, :L12
    const/4 v0, 1
  :L8
  .line 447
    if-eqz v0, :L13
    move v0, v2
  :L9
    invoke-virtual { v5, v0 }, Landroid/widget/ImageButton;->setVisibility(I)V
  .line 448
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$11;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$11;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;Landroid/service/notification/StatusBarNotification;)V
    invoke-virtual { v5, v0 }, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 458
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x42400000
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    const/4 v2, 5
    invoke-direct { v0, v1, v10, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v4, v5, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 459
    new-instance v0, Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 460
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "divider_horizontal_dark"
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 461
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x3f800000
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 80
    invoke-direct { v1, v10, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v4, v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 462
    return-object v4
  :L10
    move-object v0, v1
  .line 389
    goto/16 :L1
  :L11
  .line 409
    move-exception v0
    move-object v0, v1
  .line 410
    goto/16 :L6
  :L12
    move v0, v2
  .line 446
    goto :L8
  :L13
  .line 447
    const/16 v0, 8
    goto :L9
  :L14
  .line 396
    move-exception v0
    goto/16 :L3
  :L15
    move-object v0, v1
    goto/16 :L6
.end method

.method sep()Landroid/view/View;
  .registers 6
  .prologue
  .line 302
    new-instance v0, Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 303
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "divider_horizontal_dark"
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 304
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v4, 0x3f800000
    invoke-static { v3, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 305
    return-object v0
.end method

.method setBackgroundAlpha(I)V
  .registers 3
  .prologue
  .line 526
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 527
    if-eqz v0, :L0
  .line 528
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L0
  .line 530
    return-void
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 9
  .prologue
  .line 363
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->last:[Landroid/service/notification/StatusBarNotification;
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 365
    if-eqz p1, :L2
  .line 366
    array-length v0, p1
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
  .line 367
    aget-object v1, p1, v0
    if-eqz v1, :L1
  .line 368
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
    aget-object v2, p1, v0
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->rowFor(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
    move-result-object v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -1
    iget-object v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v6, 0x42820000
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 366
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 372
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->updateFrame()V
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$9;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$9;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;->post(Ljava/lang/Runnable;)Z
  .line 379
    return-void
.end method

.method swapPanels()V
  .registers 9
  .prologue
    const-wide/16 v6, 150
    const/4 v3, 4
    const/4 v5, 0
    const/4 v1, 0
  .line 340
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
    if-nez v0, :L5
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
  .line 341
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
    if-eqz v0, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settings:Landroid/widget/LinearLayout;
  :L1
  .line 342
    iget-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
    if-eqz v2, :L7
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
  :L2
  .line 343
    invoke-virtual { v0, v5 }, Landroid/view/View;->setAlpha(F)V
  .line 344
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 345
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v4, 0x3f800000
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 346
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v4, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$8;
    invoke-direct { v4, p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$8;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;Landroid/view/View;)V
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 352
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsButton:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
    if-eqz v0, :L8
    move v0, v3
  :L3
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->notificationButton:Landroid/widget/ImageView;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
    if-eqz v2, :L9
  :L4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 354
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->updateFrame()V
  .line 355
    return-void
  :L5
    move v0, v1
  .line 340
    goto :L0
  :L6
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->scroller:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$CapScroll;
    goto :L1
  :L7
  .line 342
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settings:Landroid/widget/LinearLayout;
    goto :L2
  :L8
    move v0, v1
  .line 352
    goto :L3
  :L9
    move v1, v3
  .line 353
    goto :L4
.end method

.method text(FI)Landroid/widget/TextView;
  .registers 5
  .prologue
  .line 180
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 181
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 182
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 183
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 184
    return-object v0
.end method

.method updateFrame()V
  .registers 3
  .prologue
  .line 358
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->frame:Landroid/widget/FrameLayout;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->settingsShown:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->last:[Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-lez v0, :L2
  :L0
    const/4 v0, 0
  :L1
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 359
    return-void
  :L2
  .line 358
    const/4 v0, 4
    goto :L1
.end method
