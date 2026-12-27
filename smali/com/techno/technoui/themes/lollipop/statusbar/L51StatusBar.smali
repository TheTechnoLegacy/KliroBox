.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
.super Landroid/widget/FrameLayout;
.source "L51StatusBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
  }
.end annotation

.field final static ICON_ALPHA:F = 0.9F

.field final battery:Landroid/view/View;

.field final clock:Landroid/widget/TextView;

.field final contents:Landroid/widget/LinearLayout;

.field final drawSize:I

.field final iconArea:Landroid/widget/LinearLayout;

.field final iconSize:I

.field final merger:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;

.field final more:Landroid/widget/ImageView;

.field final notifArea:Landroid/view/View;

.field final signal:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field final systemIcons:Landroid/widget/LinearLayout;

.field final timeRx:Landroid/content/BroadcastReceiver;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 12
  .prologue
    const/16 v9, 16
    const v8, 1063675494
    const/4 v7, -2
    const/4 v6, 0
    const/4 v5, -1
  .line 79
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 140
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$1;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->timeRx:Landroid/content/BroadcastReceiver;
  .line 80
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 81
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 82
    const/high16 v1, 0x41c00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconSize:I
  .line 83
    const/high16 v1, 0x41880000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->drawSize:I
  .line 84
    const/high16 v1, 0xff000000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->setBackgroundColor(I)V
  .line 86
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->contents:Landroid/widget/LinearLayout;
  .line 87
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->contents:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 88
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->contents:Landroid/widget/LinearLayout;
    const/high16 v2, 0x40c00000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 0x41000000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v1, v2, v6, v3, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 91
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 92
    invoke-virtual { v1, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 93
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->notifArea:Landroid/view/View;
  .line 94
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct { v2, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
  .line 95
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    const-string v3, "stat_notify_more"
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/lollipop/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 96
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    const/16 v3, 8
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 97
    new-instance v2, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
    invoke-direct { v2, p0, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;-><init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->merger:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
  .line 98
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconSize:I
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 100
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  .line 101
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->merger:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 102
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->more:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconSize:I
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 103
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->contents:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f800000
    invoke-direct { v3, v6, v5, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v2, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 106
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconArea:Landroid/widget/LinearLayout;
  .line 107
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconArea:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 108
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->systemIcons:Landroid/widget/LinearLayout;
  .line 109
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->systemIcons:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v9 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 110
    new-instance v1, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-direct { v1, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->signal:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
  .line 111
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 112
    const/high16 v2, 0x40200000
    mul-float/2addr v2, v0
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V
  .line 113
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->systemIcons:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->signal:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { v2, v3, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 114
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x41180000
    mul-float/2addr v2, v0
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    const/high16 v3, 0x41680000
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-direct { v1, v2, v0 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 115
    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 116
    new-instance v0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->battery:Landroid/view/View;
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->systemIcons:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->battery:Landroid/view/View;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconArea:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->systemIcons:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 120
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    const/4 v1, 2
    const/high16 v2, 0x41600000
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    const-string v1, "sans-serif-medium"
    invoke-static { v1, v6 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    const/high16 v1, 0x40e00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    const v1, 8388627
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconArea:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->contents:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconArea:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->contents:Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->notifArea:Landroid/view/View;
    invoke-virtual { v0, v8 }, Landroid/view/View;->setAlpha(F)V
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->signal:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { v0, v8 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->setAlpha(F)V
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->battery:Landroid/view/View;
    invoke-virtual { v0, v8 }, Landroid/view/View;->setAlpha(F)V
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setAlpha(F)V
  .line 136
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->updateClock()V
  .line 137
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle;->install(Landroid/view/View;)V
  .line 138
    return-void
.end method

.method public static windowParams(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
  .registers 7
  .prologue
  .line 210
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -1
    const/high16 v2, 0x41c80000
    invoke-static { p0, v2 }, Lcom/techno/technoui/themes/lollipop/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 211
    const/16 v1, 48
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 212
    const-string v1, "L51StatusBar"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 213
    return-object v0
.end method

.method protected onAttachedToWindow()V
  .registers 4
  .prologue
  .line 149
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 150
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 151
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 152
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 153
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 154
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 155
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->timeRx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v1, v2, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 156
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->updateClock()V
  .line 157
    return-void
.end method

.method protected onDetachedFromWindow()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 161
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  :L0
  .line 163
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->timeRx:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 167
    return-void
  :L2
  .line 164
    move-exception v0
    goto :L1
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L7
  .registers 9
  .prologue
    const/4 v0, 0
  .line 178
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->merger:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->removeAllViews()V
  .line 179
    if-nez p1, :L1
  :L0
  .line 207
    return-void
  :L1
  .line 182
    array-length v1, p1
  :L2
    if-ge v0, v1, :L0
    aget-object v2, p1, v0
  .line 183
    if-nez v2, :L4
  :L3
  .line 182
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 186
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
  :L5
  .line 188
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v5, 2
    invoke-virtual { v4, v2, v5 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 189
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    iget v4, v3, Landroid/app/Notification;->icon:I
    invoke-virtual { v2, v4 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 190
    if-eqz v2, :L3
  .line 193
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 194
    iget v3, v3, Landroid/app/Notification;->iconLevel:I
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
  .line 195
    new-instance v3, Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v3, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 196
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 197
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconSize:I
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->drawSize:I
    sub-int/2addr v4, v5
    div-int/lit8 v4, v4, 2
  .line 198
    const/4 v5, 0
    const/4 v6, 0
    invoke-virtual { v3, v4, v5, v4, v6 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 199
    invoke-virtual { v3, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 200
    const/4 v2, -1
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v3, v2, v4 }, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 201
    const/4 v2, 0
    invoke-virtual { v3, v2 }, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V
  .line 202
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->merger:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->iconSize:I
    const/4 v6, -1
    invoke-direct { v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$Merger;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L6
    goto :L3
  :L7
  .line 203
    move-exception v2
    goto :L3
.end method

.method updateClock()V
  .registers 5
  .prologue
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
  .line 171
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    if-eqz v0, :L1
    const-string v0, "Hm"
  :L0
    invoke-static { v1, v0 }, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 172
    const-string v1, "a"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "\u202f"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "\u00a0"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 173
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->clock:Landroid/widget/TextView;
    new-instance v2, Ljava/text/SimpleDateFormat;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    invoke-direct { v2, v0, v3 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 174
    return-void
  :L1
  .line 171
    const-string v0, "hm"
    goto :L0
.end method
