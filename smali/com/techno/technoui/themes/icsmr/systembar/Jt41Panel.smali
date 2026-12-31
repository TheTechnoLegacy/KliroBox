.class final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;
.implements Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
  }
.end annotation

.field private added:Z

.field private final clear:Landroid/widget/ImageView;

.field private clearable:Z

.field private final date:Landroid/widget/TextView;

.field private final frame:Landroid/widget/LinearLayout;

.field private final holo:Landroid/content/Context;

.field private final host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;

.field private final notificationButton:Landroid/widget/ImageView;

.field private open:Z

.field private final pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;

.field private final rows:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;",
      ">;"
    }
  .end annotation
.end field

.field private final scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;

.field private settings:Landroid/view/View;

.field private final settingsButton:Landroid/widget/ImageView;

.field private final status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;

.field private final sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private final wm:Landroid/view/WindowManager;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;)V
  .registers 15
  .prologue
    const/high16 v10, 0x3f800000
    const/4 v9, -1
    const/4 v8, 1
    const/4 v7, -2
    const/4 v6, 0
  .line 75
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 64
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
  .line 70
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->rows:Ljava/util/HashMap;
  .line 76
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 77
    new-instance v0, Landroid/view/ContextThemeWrapper;
    const v1, 16973931
    invoke-direct { v0, p1, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
  .line 78
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->wm:Landroid/view/WindowManager;
  .line 79
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
  .line 80
    iput-object p3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
  .line 81
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->setFocusableInTouchMode(Z)V
  .line 83
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    const-string v1, "notification_panel_bg"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getPaddingLeft()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getPaddingTop()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->getPaddingRight()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
  .line 87
    invoke-virtual { v4 }, Landroid/widget/LinearLayout;->getPaddingBottom()I
    move-result v4
    const/high16 v5, 0x41000000
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 86
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setClickable(Z)V
  .line 91
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 92
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 93
    const/high16 v1, 0x41d00000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    const/high16 v2, 0x41600000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v2
    const/high16 v3, 0x41d00000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-virtual { v0, v1, v2, v3, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 94
    invoke-static { }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pressable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 95
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 102
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 103
    const/16 v2, 16
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 104
    new-instance v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;
    invoke-direct { v2, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;-><init>(Landroid/content/Context;)V
  .line 105
    const/high16 v3, 0x42400000
    invoke-virtual { v2, v8, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setTextSize(IF)V
  .line 106
    invoke-virtual { v2, v9 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setTextColor(I)V
  .line 107
    const-string v3, "sans-serif-light"
    invoke-static { v3, v6 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->setTypeface(Landroid/graphics/Typeface;)V
  .line 108
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 109
    new-instance v2, Landroid/widget/TextView;
    invoke-direct { v2, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->date:Landroid/widget/TextView;
  .line 110
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->date:Landroid/widget/TextView;
    const/high16 v3, 0x41600000
    invoke-virtual { v2, v8, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 111
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->date:Landroid/widget/TextView;
    const v3, -10066330
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 112
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->date:Landroid/widget/TextView;
    invoke-virtual { v2, v8 }, Landroid/widget/TextView;->setAllCaps(Z)V
  .line 113
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 114
    const/high16 v3, 0x41000000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 115
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->date:Landroid/widget/TextView;
    invoke-virtual { v1, v3, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 116
    new-instance v2, Landroid/view/View;
    invoke-direct { v2, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x42400000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v4
    invoke-direct { v3, v6, v4, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 117
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct { v2, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
  .line 118
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 119
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    const-string v3, "ic_notify_clear"
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 120
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    invoke-virtual { v2, v8 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 121
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    new-instance v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$2;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$2;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 132
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 133
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 135
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v9, v6, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 136
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 137
    const/16 v2, 16
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 138
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->bluetooth:Landroid/widget/ImageView;
  .line 139
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->bluetooth:Landroid/widget/ImageView;
    const/high16 v3, 0x41800000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-virtual { v2, v6, v6, v3, v6 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 140
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->bluetooth:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 141
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 142
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct { v4, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v4, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobile:Landroid/widget/ImageView;
  .line 143
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct { v4, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v4, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->type:Landroid/widget/ImageView;
  .line 144
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobile:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 145
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->type:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 146
    const/high16 v3, 0x40c00000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-virtual { v2, v6, v6, v3, v6 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 147
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iput-object v2, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobileGroup:Landroid/view/View;
  .line 148
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 149
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->shrink(Landroid/widget/LinearLayout;)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->mobileText:Landroid/widget/TextView;
  .line 150
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
  .line 151
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
    const/high16 v3, 0x40c00000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-virtual { v2, v6, v6, v3, v6 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 152
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifiGroup:Landroid/view/View;
  .line 153
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifi:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 154
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->shrink(Landroid/widget/LinearLayout;)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->wifiText:Landroid/widget/TextView;
  .line 155
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->battery:Landroid/widget/ImageView;
  .line 156
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->battery:Landroid/widget/ImageView;
    const/high16 v3, 0x40c00000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-virtual { v2, v6, v6, v3, v6 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 157
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->battery:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 158
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    const/high16 v3, 0x41800000
    const v4, -6710887
    invoke-static { p1, v3, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->text(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v3
    iput-object v3, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->batText:Landroid/widget/TextView;
  .line 159
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->batText:Landroid/widget/TextView;
    const/high16 v3, 0x40000000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-virtual { v2, v6, v6, v3, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 160
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;->batText:Landroid/widget/TextView;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 161
    new-instance v2, Landroid/view/View;
    invoke-direct { v2, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v8, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 162
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 163
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settingsButton:Landroid/widget/ImageView;
  .line 164
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settingsButton:Landroid/widget/ImageView;
    const-string v4, "ic_sysbar_quicksettings"
    invoke-static { p1, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 165
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->notificationButton:Landroid/widget/ImageView;
  .line 166
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->notificationButton:Landroid/widget/ImageView;
    const-string v4, "ic_notification_open"
    invoke-static { p1, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 167
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->notificationButton:Landroid/widget/ImageView;
    const/4 v4, 4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 168
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settingsButton:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 169
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->notificationButton:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 170
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 171
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 172
    const/high16 v3, 0x41800000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 173
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 174
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x43020000
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v3
    invoke-direct { v2, v9, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 177
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->setVerticalScrollBarEnabled(Z)V
  .line 179
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    const/high16 v1, 0x428c0000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->setListener(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout$Listener;)V
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v2, v9, v7 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v9, v7, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 184
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v1, 0x43ef0000
  .line 185
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    const/16 v2, 85
    invoke-direct { v0, v1, v7, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 187
    const/high16 v1, 0x41000000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 188
    const/high16 v1, 0x42a00000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 189
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->bind(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
  .line 191
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 1
  .prologue
  .line 53
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->swapPanels()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 53
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->launch(Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;I)Z
  .registers 4
  .prologue
  .line 53
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->putSystem(Ljava/lang/String;I)Z
    move-result v0
    return v0
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Z
  .registers 2
  .prologue
  .line 53
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
    return v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 1
  .prologue
  .line 53
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->remove()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 1
  .prologue
  .line 53
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->removeSettings()V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/widget/ImageView;
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settingsButton:Landroid/widget/ImageView;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/widget/ImageView;
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->notificationButton:Landroid/widget/ImageView;
    return-object v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .registers 1
  .prologue
  .line 53
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->updateClear()V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/accessibilityservice/AccessibilityService;
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    return-object v0
.end method

.method private buildSettings()Landroid/view/View;
  .registers 10
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 470
    new-instance v3, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v3, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 471
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 474
    const-string v0, "ic_sysbar_airplane_on"
    const-string v4, "Airplane mode"
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    invoke-virtual { v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->isAirplane()Z
    move-result v5
    invoke-direct { p0, v3, v0, v4, v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->toggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;
    move-result-object v0
  .line 475
    new-instance v4, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;
    invoke-direct { v4, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v0, v4 }, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 496
    const-string v0, "ic_sysbar_wifi_on"
    const-string v4, "Wi-Fi"
    const-string v5, "android.settings.WIFI_SETTINGS"
    invoke-direct { p0, v3, v0, v4, v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->link(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .line 498
    const-string v4, "ic_sysbar_rotate_on"
    const-string v5, "Auto-rotate screen"
    const-string v0, "accelerometer_rotation"
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->system(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L4
    move v0, v1
  :L0
    invoke-direct { p0, v3, v4, v5, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->toggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;
    move-result-object v0
  .line 499
    new-instance v4, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$8;
    invoke-direct { v4, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$8;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v0, v4 }, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 509
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->row(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 510
    const-string v0, "ic_sysbar_brightness"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->icon(Ljava/lang/String;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 511
    new-instance v5, Landroid/widget/CheckBox;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v5, v0 }, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
  .line 512
    const-string v0, "AUTO"
    invoke-virtual { v5, v0 }, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
  .line 513
    const/high16 v0, 0x41400000
    invoke-virtual { v5, v1, v0 }, Landroid/widget/CheckBox;->setTextSize(IF)V
  .line 514
    const-string v0, "screen_brightness_mode"
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->system(Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v1, :L5
    move v0, v1
  :L1
    invoke-virtual { v5, v0 }, Landroid/widget/CheckBox;->setChecked(Z)V
  .line 515
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 516
    new-instance v6, Landroid/widget/SeekBar;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v6, v0 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
  .line 517
    const/16 v0, 255
    invoke-virtual { v6, v0 }, Landroid/widget/SeekBar;->setMax(I)V
  .line 518
    const-string v0, "screen_brightness"
    const/16 v7, 128
    invoke-direct { p0, v0, v7 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->system(Ljava/lang/String;I)I
    move-result v0
    invoke-virtual { v6, v0 }, Landroid/widget/SeekBar;->setProgress(I)V
  .line 519
    invoke-virtual { v5 }, Landroid/widget/CheckBox;->isChecked()Z
    move-result v0
    if-nez v0, :L6
    move v0, v1
  :L2
    invoke-virtual { v6, v0 }, Landroid/widget/SeekBar;->setEnabled(Z)V
  .line 520
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, -2
    const/high16 v8, 0x3f800000
    invoke-direct { v0, v2, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v4, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 521
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;
    invoke-direct { v0, p0, v6 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$9;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Landroid/widget/SeekBar;)V
    invoke-virtual { v5, v0 }, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 530
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$10;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$10;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v6, v0 }, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 548
    const-string v0, "ic_notification_open"
    const-string v4, "Notifications"
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 549
    invoke-static { v5 }, Lcom/techno/technoui/themes/common/recents/Rc;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v5
    const-string v6, "jt41_dnd"
    invoke-interface { v5, v6, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v5
    if-nez v5, :L7
  :L3
  .line 548
    invoke-direct { p0, v3, v0, v4, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->toggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;
    move-result-object v0
  .line 550
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$11;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$11;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v0, v1 }, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 558
    const-string v0, "ic_sysbar_quicksettings"
    const-string v1, "Settings"
    const-string v2, "android.settings.SETTINGS"
    invoke-direct { p0, v3, v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->link(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .line 560
    new-instance v0, Landroid/widget/ScrollView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 561
    invoke-virtual { v0, v3 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 562
    return-object v0
  :L4
    move v0, v2
  .line 498
    goto/16 :L0
  :L5
    move v0, v2
  .line 514
    goto :L1
  :L6
    move v0, v2
  .line 519
    goto :L2
  :L7
    move v1, v2
  .line 549
    goto :L3
.end method

.method private static cancel(Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .prologue
  .line 393
    invoke-virtual { p0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L1
  .line 397
    return-void
  :L2
  .line 394
    move-exception v0
    goto :L1
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private fade(Landroid/view/View;Landroid/view/View;)V
  .registers 7
  .prologue
  .line 424
    const-string v0, "alpha"
    const/4 v1, 2
    new-array v1, v1, [F
    fill-array-data v1, :L0
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 425
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;
    invoke-direct { v1, p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Landroid/view/View;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 440
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 441
    return-void
  .line 424
  :L0
  .array-data 4
    0x3f800000
    0x0
  .end array-data
.end method

.method private icon(Ljava/lang/String;)Landroid/widget/ImageView;
  .registers 6
  .prologue
  .line 577
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 578
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 579
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 580
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x42800000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v2
    const/4 v3, -1
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 581
    return-object v0
.end method

.method private label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .registers 8
  .prologue
  .line 585
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    const/high16 v1, 0x41900000
    const/4 v2, -1
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->text(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v0
  .line 586
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 587
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0
    const/4 v3, -2
    const/high16 v4, 0x3f800000
    invoke-direct { v1, v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 588
    return-object v0
.end method

.method private launch(Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L2 } :L5
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L5
  .registers 5
  :L0
  .prologue
  .line 461
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v0, "android.settings.SETTINGS"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->intent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v0
  :L1
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L2
  .line 466
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  .line 467
    return-void
  :L3
  .line 462
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0, p1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v2, 0x10000000
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  :L4
    move-result-object v0
    goto :L1
  :L5
  .line 463
    move-exception v0
    goto :L2
.end method

.method private link(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 7
  .prologue
  .line 602
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->row(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 603
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->icon(Ljava/lang/String;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 604
    invoke-direct { p0, v0, p3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 605
    invoke-static { }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pressable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 606
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;
    invoke-direct { v1, p0, p4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 612
    return-void
.end method

.method private static pressable()Landroid/graphics/drawable/Drawable;
  .registers 5
  .prologue
    const/4 v4, 0
  .line 207
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 208
    const/4 v1, 1
    new-array v1, v1, [I
    const v2, 16842919
    aput v2, v1, v4
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;
    const v3, 1714664933
    invoke-direct { v2, v3 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 209
    new-array v1, v4, [I
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v2, v4 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 210
    return-object v0
.end method

.method private putSystem(Ljava/lang/String;I)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 453
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-static { v0, p1, p2 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  :L1
    move-result v0
  :L2
  .line 455
    return v0
  :L3
  .line 454
    move-exception v0
  .line 455
    const/4 v0, 0
    goto :L2
.end method

.method private remove()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  .prologue
  .line 271
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->added:Z
    if-eqz v0, :L1
  .line 272
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->added:Z
  :L0
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 279
    return-void
  :L2
  .line 275
    move-exception v0
    goto :L1
.end method

.method private removeSettings()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    if-eqz v0, :L0
  .line 402
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  .line 403
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
  :L0
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->setVisibility(I)V
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->setAlpha(F)V
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settingsButton:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 408
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->notificationButton:Landroid/widget/ImageView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 409
    return-void
.end method

.method private row(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
  .registers 8
  .prologue
    const/4 v5, -1
    const/4 v2, 0
  .line 566
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 567
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 568
    const/high16 v1, 0x41800000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    invoke-virtual { v0, v2, v2, v1, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 569
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x42800000
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v2
    invoke-direct { v1, v5, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 570
    new-instance v1, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 571
    const v2, 654311423
    invoke-virtual { v1, v2 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 572
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 1
    const/high16 v4, 0x3f800000
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-direct { v2, v5, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p1, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 573
    return-object v0
.end method

.method static send(Landroid/app/PendingIntent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  .prologue
  .line 383
    if-eqz p0, :L1
  :L0
  .line 384
    invoke-virtual { p0 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 389
    return-void
  :L2
  .line 386
    move-exception v0
    goto :L1
.end method

.method private shrink(Landroid/widget/LinearLayout;)Landroid/widget/TextView;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v1, 0x41800000
    const v2, -6710887
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->text(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v0
  .line 199
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 200
    const/high16 v1, 0x42dc0000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setMaxWidth(I)V
  .line 201
    const/high16 v1, 0x41400000
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->dp(F)I
    move-result v1
    invoke-virtual { v0, v3, v3, v1, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 202
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 203
    return-object v0
.end method

.method private swapPanels()V
  .registers 7
  .prologue
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    if-nez v0, :L1
  .line 414
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->buildSettings()Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -1
    const/4 v4, -2
    const/high16 v5, 0x3f800000
    invoke-direct { v2, v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->fade(Landroid/view/View;Landroid/view/View;)V
  :L0
  .line 421
    return-void
  :L1
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->fade(Landroid/view/View;Landroid/view/View;)V
    goto :L0
.end method

.method private system(Ljava/lang/String;I)I
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-static { v0, p1, p2 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
  :L1
    move-result p2
  :L2
  .line 447
    return p2
  :L3
  .line 446
    move-exception v0
    goto :L2
.end method

.method private toggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;
  .registers 8
  .prologue
  .line 592
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->row(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 593
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->icon(Ljava/lang/String;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 594
    invoke-direct { p0, v0, p3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 595
    new-instance v1, Landroid/widget/Switch;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->holo:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V
  .line 596
    invoke-virtual { v1, p4 }, Landroid/widget/Switch;->setChecked(Z)V
  .line 597
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 598
    return-object v1
.end method

.method private updateClear()V
  .registers 3
  .prologue
  .line 312
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clearable:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->settings:Landroid/view/View;
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 313
    return-void
  :L1
  .line 312
    const/4 v0, 4
    goto :L0
.end method

.method collapse()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 252
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
    if-nez v0, :L1
  :L0
  .line 268
    return-void
  :L1
  .line 255
    iput-boolean v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clear:Landroid/widget/ImageView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x43480000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
  .line 259
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$4;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
    invoke-interface { v0, v4 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;->onPanelShown(Z)V
    goto :L0
.end method

.method destroy()V
  .registers 3
  .prologue
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->status:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->sv:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status;->unbind(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Status$Views;)V
  .line 287
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 289
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->remove()V
  .line 290
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 302
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, 4
    if-ne v1, v2, :L1
  .line 303
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v1
    if-ne v1, v0, :L0
  .line 304
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  :L0
  .line 308
    return v0
  :L1
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method expand()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 9
  .prologue
    const/4 v1, -1
    const/4 v7, 0
    const/4 v6, 1
  .line 215
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
    if-eqz v0, :L1
  :L0
  .line 249
    return-void
  :L1
  .line 218
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->removeSettings()V
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->date:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "EEEE"
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-static { v3, v4, v5 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\n"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 220
    invoke-static { v3 }, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v3
    new-instance v4, Ljava/util/Date;
    invoke-direct { v4 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v3, v4 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 219
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 221
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->added:Z
    if-nez v0, :L4
  .line 222
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const v4, 16777512
    const/4 v5, -3
    move v2, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 224
    const/16 v1, 85
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 225
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->height(Landroid/content/Context;)I
    move-result v1
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 226
    const-string v1, "NotificationPanel"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  :L2
  .line 228
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, p0, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 232
    iput-boolean v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->added:Z
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    const/high16 v1, 0x43480000
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setTranslationY(F)V
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->setAlpha(F)V
  :L4
  .line 236
    iput-boolean v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
  .line 237
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->updateClear()V
  .line 238
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->requestFocus()Z
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->frame:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  .line 241
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->scroller:Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    new-instance v1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$3;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->post(Ljava/lang/Runnable;)Z
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;
    invoke-interface { v0, v6 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$Host;->onPanelShown(Z)V
    goto/16 :L0
  :L5
  .line 229
    move-exception v0
    goto/16 :L0
.end method

.method isOpen()Z
  .registers 2
  .prologue
  .line 282
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->open:Z
    return v0
.end method

.method public onActionClicked(Landroid/service/notification/StatusBarNotification;Landroid/app/PendingIntent;)V
  .registers 3
  .prologue
  .line 370
    invoke-static { p2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->send(Landroid/app/PendingIntent;)V
  .line 371
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  .line 372
    return-void
.end method

.method public onRowClicked(Landroid/service/notification/StatusBarNotification;)V
  .registers 4
  .prologue
  .line 360
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
  .line 361
    iget-object v1, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->send(Landroid/app/PendingIntent;)V
  .line 362
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L0
  .line 363
    invoke-static { p1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->cancel(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 365
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  .line 366
    return-void
.end method

.method public onRowDismissed(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;)V
  .registers 3
  .prologue
  .line 376
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;
    move-result-object v0
    if-eqz v0, :L0
  .line 377
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->cancel(Landroid/service/notification/StatusBarNotification;)V
  :L0
  .line 379
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 294
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 295
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->collapse()V
  :L0
  .line 297
    const/4 v0, 1
    return v0
.end method

.method setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 12
  .prologue
    const/4 v3, 0
  .line 317
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 318
    if-eqz p1, :L0
  .line 319
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  :L0
  .line 322
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$5;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
    invoke-static { v1, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 329
    new-instance v2, Ljava/util/HashSet;
    invoke-direct { v2 }, Ljava/util/HashSet;-><init>()V
  .line 330
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L1
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/service/notification/StatusBarNotification;
  .line 331
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->rows:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L3
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
  .line 334
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 335
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v2, v5 }, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L3
  .line 336
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v5, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->removeView(Landroid/view/View;)V
  .line 337
    invoke-interface { v4 }, Ljava/util/Iterator;->remove()V
    goto :L3
  :L4
  .line 340
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clearable:Z
  .line 341
    const/4 v0, 0
  .line 342
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move-object v2, v0
  :L5
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L12
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/service/notification/StatusBarNotification;
  .line 343
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clearable:Z
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v5
    or-int/2addr v1, v5
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->clearable:Z
  .line 344
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->rows:Ljava/util/HashMap;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;
  .line 345
    if-nez v1, :L9
  .line 346
    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v5, p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow$Host;)V
  .line 347
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V
  .line 348
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->rows:Ljava/util/HashMap;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 349
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    if-nez v2, :L8
    move v0, v3
  :L6
    invoke-virtual { v5, v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->addView(Landroid/view/View;I)V
    move-object v0, v1
  :L7
    move-object v2, v0
  .line 354
    goto :L5
  :L8
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->pile:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRowLayout;->indexOfChild(Landroid/view/View;)I
    move-result v0
    add-int/lit8 v0, v0, 1
    goto :L6
  :L9
  .line 350
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;
    move-result-object v2
    if-eqz v2, :L10
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->getNotification()Landroid/service/notification/StatusBarNotification;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getPostTime()J
    move-result-wide v6
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getPostTime()J
    move-result-wide v8
    cmp-long v2, v6, v8
    if-eqz v2, :L11
  :L10
  .line 351
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationRow;->bind(Landroid/service/notification/StatusBarNotification;)V
  :L11
    move-object v0, v1
    goto :L7
  :L12
  .line 355
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->updateClear()V
  .line 356
    return-void
.end method
