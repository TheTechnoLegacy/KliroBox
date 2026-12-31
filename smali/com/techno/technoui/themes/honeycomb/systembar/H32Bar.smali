.class public final Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
.super Landroid/widget/FrameLayout;
.source "H32Bar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;,
    Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
  }
.end annotation

.field final back:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;

.field final clock:Lcom/techno/technoui/themes/honeycomb/H32R$Clock;

.field final cluster:Landroid/widget/LinearLayout;

.field downT:J

.field downX:F

.field downY:F

.field final home:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;

.field final host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;

.field final iconLayout:Landroid/widget/LinearLayout;

.field final iconSize:I

.field final maxIcons:I

.field final navOnly:Z

.field final notificationArea:Landroid/widget/LinearLayout;

.field final pad:I

.field final recent:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;

.field final status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;

.field final sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field vt:Landroid/view/VelocityTracker;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;Lcom/techno/technoui/themes/honeycomb/notification/H32Status;Z)V
  .registers 14
  .prologue
  .line 98
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 38
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  .line 99
    iput-boolean p4, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->navOnly:Z
  .line 100
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 101
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
  .line 102
    iput-object p3, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
  .line 103
    invoke-static { p1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->k(Landroid/content/Context;)F
    move-result v7
  .line 104
    if-eqz p4, :L2
    const/high16 v0, 0x42a00000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    move v6, v0
  :L0
  .line 105
    const/high16 v0, 0x42000000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
  .line 106
    const/high16 v0, 0x41000000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v0
    div-int/lit8 v0, v0, 2
    mul-int/lit8 v0, v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->pad:I
  .line 107
    const/4 v0, 1
    const/4 v1, 5
    const/high16 v2, 0x40a00000
    mul-float/2addr v2, v7
    const v3, 1053609165
    add-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->maxIcons:I
  .line 108
    const-string v0, "status_bar_background"
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 109
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->setClipChildren(Z)V
  .line 111
    new-instance v8, Landroid/widget/LinearLayout;
    invoke-direct { v8, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 112
    const/4 v0, 0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 113
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    const/4 v3, 1
    const-string v4, "ic_sysbar_back"
    const-string v5, "ic_sysbar_back_ime"
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;-><init>(Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->back:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
  .line 114
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    const/4 v3, 2
    const-string v4, "ic_sysbar_home"
    const/4 v5, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;-><init>(Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->home:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
  .line 115
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    const/4 v3, 3
    const-string v4, "ic_sysbar_recent"
    const/4 v5, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;-><init>(Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->recent:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->back:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { v1, v6, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v8, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->home:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { v1, v6, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v8, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->recent:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    invoke-direct { v1, v6, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v8, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 119
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    const/4 v2, -1
    const/4 v3, 3
    invoke-direct { v0, v1, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { p0, v8, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 122
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 125
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconLayout:Landroid/widget/LinearLayout;
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconLayout:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconLayout:Landroid/widget/LinearLayout;
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 128
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 129
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconLayout:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -2
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 130
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 131
    const/high16 v2, 0xaa000000
    invoke-virtual { v1, v2 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 132
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 134
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 135
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 136
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 137
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
    const/4 v2, 0
    const/high16 v3, 0x42200000
    mul-float/2addr v3, v7
    const v4, -11379079
    invoke-direct { v1, p1, v2, v3, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R$Clock;-><init>(Landroid/content/Context;ZFI)V
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->clock:Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
  .line 138
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -2
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 139
    const/high16 v2, 0x40800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 140
    const/high16 v2, 0x40800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 141
    const/high16 v2, 0x40400000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 142
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->clock:Lcom/techno/technoui/themes/honeycomb/H32R$Clock;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 144
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
  .line 145
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
    const/16 v2, 16
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 147
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    const/4 v2, 0
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->styled(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->netText:Landroid/widget/TextView;
  .line 148
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->netText:Landroid/widget/TextView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 149
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct { v2, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v2, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
  .line 150
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 151
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 152
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 153
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->signal:Landroid/widget/ImageView;
  .line 154
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->type:Landroid/widget/ImageView;
  .line 155
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->signal:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, -1
    invoke-direct { v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 156
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->type:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, -1
    invoke-direct { v3, v4, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 157
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v3, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
  .line 158
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 159
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v3, v3, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->bluetooth:Landroid/widget/ImageView;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    iget v6, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    invoke-direct { v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 160
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 161
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;->battery:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 162
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -2
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 163
    const/high16 v2, 0x41800000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 164
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->cluster:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 165
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 167
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    const/4 v2, -1
    const/4 v3, 5
    invoke-direct { v0, v1, v2, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 168
    const/high16 v1, 0x3f800000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 169
    if-nez p4, :L1
  .line 170
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->bind(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
  .line 173
    return-void
  :L2
  .line 104
    const/high16 v0, 0x42a00000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v0
    move v6, v0
    goto/16 :L0
.end method

.method public destroy()V
  .registers 3
  .prologue
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->sv:Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->unbind(Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;)V
  .line 284
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 235
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L1
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;->closePanels()V
  .line 237
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 238
    iget-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->navOnly:Z
    if-nez v1, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getLeft()I
    move-result v1
    if-lt v0, v1, :L1
  .line 239
    const/4 v0, 1
  :L0
  .line 242
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .prologue
    const/4 v3, 0
    const/4 v1, 1
  .line 247
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->navOnly:Z
    if-nez v0, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getLeft()I
    move-result v2
    int-to-float v2, v2
    cmpg-float v0, v0, v2
    if-gez v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 278
    return v1
  :L1
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    if-nez v0, :L2
  .line 251
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
  :L2
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 254
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L10
  :L3
    goto :L0
  :L4
  .line 256
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->downX:F
  .line 257
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->downY:F
  .line 258
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->downT:J
    goto :L0
  :L5
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    const/16 v2, 1000
    invoke-virtual { v0, v2 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v2
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 264
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    mul-int/lit8 v0, v0, 2
  .line 266
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->downX:F
    sub-float/2addr v3, v4
    float-to-double v4, v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    iget v6, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->downY:F
    sub-float/2addr v3, v6
    float-to-double v6, v3
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v4
    int-to-double v6, v0
    cmpg-double v0, v4, v6
    if-gtz v0, :L8
    move v0, v1
  :L6
  .line 267
    const/high16 v3, 0xc3960000
    cmpg-float v2, v2, v3
    if-ltz v2, :L7
    if-eqz v0, :L0
  :L7
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->host:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Host;->openPanel()V
    goto :L0
  :L8
  .line 266
    const/4 v0, 0
    goto :L6
  :L9
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 274
    iput-object v3, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->vt:Landroid/view/VelocityTracker;
    goto :L0
  .line 254
  :L10
  .packed-switch 0
    :L4
    :L5
    :L3
    :L9
  .end packed-switch
.end method

.method public setImeVisible(Z)V
  .registers 3
  .prologue
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->back:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar$Key;->setIme(Z)V
  .line 186
    return-void
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .catch Ljava/lang/Throwable; { :L5 .. :L7 } :L8
  .registers 9
  .prologue
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 191
    if-nez p1, :L1
  :L0
  .line 223
    return-void
  :L1
  .line 194
    const/4 v0, 0
  .line 195
    array-length v1, p1
    add-int/lit8 v1, v1, -1
  :L2
    if-ltz v1, :L0
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->maxIcons:I
    if-ge v0, v2, :L0
  .line 196
    aget-object v2, p1, v1
  .line 197
    if-nez v2, :L4
  :L3
  .line 195
    add-int/lit8 v1, v1, -1
    goto :L2
  :L4
  .line 200
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
  .line 201
    iget v4, v3, Landroid/app/Notification;->flags:I
    and-int/lit8 v4, v4, 2
    if-eqz v4, :L5
  :L5
  .line 205
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v5, 2
    invoke-virtual { v4, v2, v5 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 206
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    iget v4, v3, Landroid/app/Notification;->icon:I
    invoke-virtual { v2, v4 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 207
    iget v4, v3, Landroid/app/Notification;->iconLevel:I
    invoke-virtual { v2, v4 }, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
  .line 208
    new-instance v4, Landroid/widget/ImageView;
    iget-object v5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v5 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 209
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 210
    iget-object v5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v6, 0x40a00000
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/honeycomb/H32R;->kdp(Landroid/content/Context;F)I
    move-result v5
  .line 211
    invoke-virtual { v4, v5, v5, v5, v5 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 212
    invoke-virtual { v4, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 213
    const/4 v2, -1
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v4, v2, v5 }, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 214
    iget v2, v3, Landroid/app/Notification;->number:I
    if-lez v2, :L6
  :L6
  .line 217
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconLayout:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    iget v6, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->pad:I
    mul-int/lit8 v6, v6, 2
    add-int/2addr v5, v6
    iget v6, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->iconSize:I
    invoke-direct { v3, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L7
  .line 218
    add-int/lit8 v0, v0, 1
    goto :L3
  :L8
  .line 219
    move-exception v2
    goto :L3
.end method

.method public setTriggerVisible(Z)V
  .registers 4
  .prologue
  .line 227
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->notificationArea:Landroid/widget/LinearLayout;
    if-eqz p1, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 228
    return-void
  :L1
  .line 227
    const/4 v0, 4
    goto :L0
.end method

.method styled(Ljava/lang/String;)Landroid/widget/TextView;
  .registers 4
  .prologue
  .line 176
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 177
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 178
    const/high16 v1, 0x41600000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 179
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 180
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 181
    return-object v0
.end method
